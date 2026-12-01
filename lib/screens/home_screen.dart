import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/kost_provider.dart';
import '../widgets/filter_chips.dart';
import '../widgets/kost_card.dart';
import '../widgets/search_field.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final kosts = context.watch<KostProvider>().filteredKosts;
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [primary, const Color(0xFF1B5E50)],
              ),
              borderRadius:
                  const BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -30,
                  top: -10,
                  child: Container(
                    width: 130,
                    height: 130,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0x1AFFFFFF),
                    ),
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      const Text(
                        'Cari kost impianmu',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Nyaman, dekat kampus, harga bersahabat',
                        style: TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 20),
                      const SearchField(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const FilterChips(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${kosts.length} kost ditemukan',
                style: TextStyle(color: Colors.grey.shade700),
              ),
            ),
          ),
          Expanded(
            child: kosts.isEmpty
                ? const Center(child: Text('Tidak ada kost yang cocok'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: kosts.length,
                    itemBuilder: (_, i) => KostCard(kost: kosts[i]),
                  ),
          ),
        ],
      ),
    );
  }
}