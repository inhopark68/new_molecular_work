import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors/error_message_mapper.dart';
import '../providers/app_providers.dart';
import '../providers/workflow_providers.dart';
import 'create_experiment_sheet.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardAsync = ref.watch(dashboardProvider);
    final actionState = ref.watch(quickActionControllerProvider);

    ref.listen<AsyncValue<void>>(quickActionControllerProvider, (previous, next) {
      next.whenOrNull(
        error: (error, stack) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(mapErrorMessage(error))),
            );
          }
        },
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab Workflow Dashboard'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: actionState.isLoading
            ? null
            : () async {
                await showModalBottomSheet<void>(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) => const CreateExperimentSheet(),
                );
              },
        icon: actionState.isLoading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.add),
        label: const Text('Create'),
      ),
      body: dashboardAsync.when(
        data: (bundle) {
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(dashboardProvider);
              await Future<void>.delayed(const Duration(milliseconds: 300));
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _SectionTitle(
                  title: 'Recent Plasmids',
                  count: bundle.recentPlasmids.length,
                ),
                const SizedBox(height: 8),
                if (bundle.recentPlasmids.isEmpty)
                  const _EmptyTile(label: 'No plasmids yet')
                else
                  ...bundle.recentPlasmids.map(
                    (p) => Card(
                      child: ListTile(
                        leading: const Icon(Icons.biotech_outlined),
                        title: Text(p.name),
                        subtitle: Text('Insert: ${p.insertName}'),
                      ),
                    ),
                  ),
                const SizedBox(height: 20),
                _SectionTitle(
                  title: 'Pending Experiments',
                  count: bundle.pendingExperiments.length,
                ),
                const SizedBox(height: 8),
                if (bundle.pendingExperiments.isEmpty)
                  const _EmptyTile(label: 'No pending experiments')
                else
                  ...bundle.pendingExperiments.map(
                    (e) => Card(
                      child: ListTile(
                        leading: const Icon(Icons.science_outlined),
                        title: Text(e.name),
                        subtitle: Text('${e.type} · ${e.status}'),
                      ),
                    ),
                  ),
                const SizedBox(height: 20),
                _SectionTitle(
                  title: 'Recent Experiments',
                  count: bundle.recentExperiments.length,
                ),
                const SizedBox(height: 8),
                if (bundle.recentExperiments.isEmpty)
                  const _EmptyTile(label: 'No experiments yet')
                else
                  ...bundle.recentExperiments.map(
                    (e) => Card(
                      child: ListTile(
                        leading: const Icon(Icons.history),
                        title: Text(e.name),
                        subtitle: Text('${e.type} · ${e.status}'),
                      ),
                    ),
                  ),
                const SizedBox(height: 100),
              ],
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(mapErrorMessage(error)),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final int count;

  const _SectionTitle({
    required this.title,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        Text(
          '$count',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _EmptyTile extends StatelessWidget {
  final String label;

  const _EmptyTile({required this.label});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(label),
      ),
    );
  }
}