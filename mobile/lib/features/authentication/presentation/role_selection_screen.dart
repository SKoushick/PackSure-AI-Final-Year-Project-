import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/security/local_access_controller.dart';
import '../../../core/theme/app_theme.dart';

class RoleSelectionScreen extends ConsumerWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(appDatabaseProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Select Your Role',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Chip(
              label: Text(
                'LOCAL SQLITE',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
              ),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: PackSureColors.navy50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: PackSureColors.navy100),
            ),
            child: const Text(
              'Local-First Mode: Selecting a role below uses LOCAL_DEMO access on this device. No cloud connection is required.',
              style: TextStyle(
                fontSize: 12,
                color: PackSureColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 14),
          _RoleCard(
            title: 'Legal Metrology Inspector',
            subtitle: 'Insp. R. Deshmukh • Local Demo Mode',
            description: '7-step package inspection, local SQLite registry, evidence review, complaints & offline queue.',
            icon: Icons.fact_check_rounded,
            accent: PackSureColors.navy800,
            highlighted: true,
            onTap: () {
              ref
                  .read(localAccessProvider.notifier)
                  .selectRole(AppRole.inspector);
              context.go('/inspector');
            },
          ),
          const SizedBox(height: 12),
          _RoleCard(
            title: 'Consumer / Citizen',
            subtitle: 'Local Verification & Complaints',
            description: 'Verify package labels, compare unit prices, and file local complaints (EN / हिं / த).',
            icon: Icons.shopping_bag_rounded,
            accent: PackSureColors.teal600,
            onTap: () {
              ref
                  .read(localAccessProvider.notifier)
                  .selectRole(AppRole.customer);
              context.go('/customer');
            },
          ),
          const SizedBox(height: 12),
          _RoleCard(
            title: 'Product Seller / Packer',
            subtitle: 'Preliminary Compliance Assistance',
            description: 'Pre-print label check, listing validation, and compliance history (non-certification).',
            icon: Icons.storefront_rounded,
            accent: PackSureColors.warning,
            onTap: () {
              ref.read(localAccessProvider.notifier).selectRole(AppRole.seller);
              context.go('/seller');
            },
          ),
          const SizedBox(height: 16),
          FutureBuilder<int>(
            future: db.countInspections(),
            builder: (context, snap) {
              final count = snap.data;
              return Text(
                count == null
                    ? 'Initializing local SQLite database...'
                    : 'Local SQLite ready • $count inspection record(s) stored offline',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 11.5,
                  color: PackSureColors.textMuted,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.accent,
    required this.onTap,
    this.highlighted = false,
  });

  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final Color accent;
  final VoidCallback onTap;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: highlighted ? PackSureColors.navy800 : PackSureColors.border,
          width: highlighted ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: accent, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: PackSureColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: PackSureColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: PackSureColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
