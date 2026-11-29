import 'package:flutter/material.dart';

/// Real GPU-accelerated color filters using [ColorFiltered] with color matrices.
/// Each filter is a 4x5 color matrix that genuinely transforms pixels.
class NovaFilter {
  final String name;
  final List<double> matrix;

  const NovaFilter(this.name, this.matrix);

  static const identity = <double>[
    1, 0, 0, 0, 0,
    0, 1, 0, 0, 0,
    0, 0, 1, 0, 0,
    0, 0, 0, 1, 0,
  ];

  static const List<NovaFilter> all = [
    NovaFilter('Normal', identity),
    NovaFilter('Clarendon', <double>[
      1.2, -0.1, -0.1, 0, 10,
      -0.1, 1.1, -0.1, 0, 15,
      -0.1, -0.1, 1.0, 0, 5,
      0, 0, 0, 1, 0,
    ]),
    NovaFilter('Gingham', <double>[
      1.05, 0.05, 0.0, 0, 8,
      0.05, 1.0, 0.05, 0, 8,
      0.0, 0.05, 0.95, 0, 12,
      0, 0, 0, 1, 0,
    ]),
    NovaFilter('Moon', <double>[
      0.3, 0.6, 0.1, 0, 0,
      0.3, 0.6, 0.1, 0, 0,
      0.3, 0.6, 0.1, 0, 0,
      0, 0, 0, 1, 0,
    ]),
    NovaFilter('Lark', <double>[
      1.1, 0.0, 0.0, 0, 12,
      0.0, 1.05, 0.0, 0, 10,
      0.0, 0.0, 1.15, 0, 5,
      0, 0, 0, 1, 0,
    ]),
    NovaFilter('Juno', <double>[
      1.15, 0.05, -0.05, 0, 8,
      0.0, 1.1, 0.0, 0, 5,
      -0.05, 0.0, 1.05, 0, -5,
      0, 0, 0, 1, 0,
    ]),
    NovaFilter('Valencia', <double>[
      1.1, 0.1, 0.0, 0, 15,
      0.05, 1.05, 0.05, 0, 10,
      0.0, 0.05, 0.9, 0, 5,
      0, 0, 0, 1, 0,
    ]),
    NovaFilter('X-Pro II', <double>[
      1.3, -0.15, -0.15, 0, -10,
      -0.1, 1.2, -0.1, 0, -5,
      -0.1, -0.1, 1.1, 0, 0,
      0, 0, 0, 1, 0,
    ]),
    NovaFilter('Lo-Fi', <double>[
      1.25, -0.1, -0.1, 0, 5,
      -0.05, 1.2, -0.05, 0, 5,
      -0.05, -0.05, 1.15, 0, 0,
      0, 0, 0, 1, 0,
    ]),
    NovaFilter('Sierra', <double>[
      1.08, 0.03, 0.0, 0, 10,
      0.02, 1.05, 0.02, 0, 8,
      0.0, 0.02, 1.0, 0, 5,
      0, 0, 0, 1, 0,
    ]),
  ];
}

/// Applies a [NovaFilter] to a child widget using GPU-accelerated ColorFiltered.
class NovaFiltered extends StatelessWidget {
  final NovaFilter filter;
  final Widget child;
  const NovaFiltered({super.key, required this.filter, required this.child});

  @override
  Widget build(BuildContext context) {
    if (filter.name == 'Normal') return child;
    return ColorFiltered(
      colorFilter: ColorFilter.matrix(filter.matrix),
      child: child,
    );
  }
}

/// Horizontal scrollable filter selector with live preview thumbnails.
/// Each thumbnail shows the filter applied to a sample gradient.
class FilterSelector extends StatelessWidget {
  final NovaFilter selected;
  final ValueChanged<NovaFilter> onSelect;
  const FilterSelector({super.key, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 92,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: NovaFilter.all.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final f = NovaFilter.all[i];
          final isSel = f.name == selected.name;
          return GestureDetector(
            onTap: () => onSelect(f),
            child: Column(
              children: [
                Container(
                  width: 56, height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isSel ? Theme.of(context).colorScheme.primary : Colors.white24,
                      width: isSel ? 2.5 : 1,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: NovaFiltered(
                      filter: f,
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF4A90D9), Color(0xFF9B59B6), Color(0xFFE74C3C)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 4),
                Text(f.name,
                    style: TextStyle(
                      color: isSel ? Theme.of(context).colorScheme.primary : Colors.white70,
                      fontSize: 10,
                      fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                    )),
              ],
            ),
          );
        },
      ),
    );
  }
}
