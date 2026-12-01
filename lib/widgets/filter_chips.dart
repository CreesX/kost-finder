import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/kost_provider.dart';

class FilterChips extends StatelessWidget {
  const FilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<KostProvider>();
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: p.types.length,
        // ignore: unnecessary_underscores
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final t = p.types[i];
          return ChoiceChip(
            label: Text(t),
            selected: p.selectedType == t,
            onSelected: (_) => p.setType(t),
          );
        },
      ),
    );
  }
}