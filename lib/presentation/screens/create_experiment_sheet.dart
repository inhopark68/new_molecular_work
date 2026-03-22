import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors/error_message_mapper.dart';
import '../providers/workflow_providers.dart';

class CreateExperimentSheet extends ConsumerStatefulWidget {
  const CreateExperimentSheet({super.key});

  @override
  ConsumerState<CreateExperimentSheet> createState() =>
      _CreateExperimentSheetState();
}

class _CreateExperimentSheetState extends ConsumerState<CreateExperimentSheet> {
  final _formKey = GlobalKey<FormState>();

  String _mode = 'cloning';

  final _experimentNameController = TextEditingController();
  final _insertNameController = TextEditingController();
  final _plasmidNameController = TextEditingController();

  final _plasmidIdController = TextEditingController();
  final _colonyNameController = TextEditingController();

  final _colonySampleIdController = TextEditingController();
  final _prepNameController = TextEditingController();

  @override
  void dispose() {
    _experimentNameController.dispose();
    _insertNameController.dispose();
    _plasmidNameController.dispose();
    _plasmidIdController.dispose();
    _colonyNameController.dispose();
    _colonySampleIdController.dispose();
    _prepNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final actionState = ref.watch(quickActionControllerProvider);
    final isLoading = actionState.isLoading;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Create workflow action',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _mode,
                  items: const [
                    DropdownMenuItem(
                      value: 'cloning',
                      child: Text('Cloning'),
                    ),
                    DropdownMenuItem(
                      value: 'transformation',
                      child: Text('Transformation'),
                    ),
                    DropdownMenuItem(
                      value: 'prep',
                      child: Text('Prep'),
                    ),
                  ],
                  onChanged: isLoading
                      ? null
                      : (value) {
                          if (value != null) {
                            setState(() {
                              _mode = value;
                            });
                          }
                        },
                  decoration: const InputDecoration(
                    labelText: 'Action type',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),

                // 현재 service/provider에서는 experimentName을 직접 받지 않지만
                // UI 입력은 남겨둘 수 있습니다.
                TextFormField(
                  controller: _experimentNameController,
                  enabled: !isLoading,
                  decoration: const InputDecoration(
                    labelText: 'Experiment name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),

                if (_mode == 'cloning') ...[
                  TextFormField(
                    controller: _insertNameController,
                    enabled: !isLoading,
                    decoration: const InputDecoration(
                      labelText: 'Insert name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if ((value ?? '').trim().isEmpty) {
                        return 'Insert name is required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _plasmidNameController,
                    enabled: !isLoading,
                    decoration: const InputDecoration(
                      labelText: 'Plasmid name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if ((value ?? '').trim().isEmpty) {
                        return 'Plasmid name is required';
                      }
                      return null;
                    },
                  ),
                ],

                if (_mode == 'transformation') ...[
                  TextFormField(
                    controller: _plasmidIdController,
                    enabled: !isLoading,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Plasmid ID',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if ((value ?? '').trim().isEmpty) {
                        return 'Plasmid ID is required';
                      }
                      if (int.tryParse(value!.trim()) == null) {
                        return 'Enter a valid integer';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _colonyNameController,
                    enabled: !isLoading,
                    decoration: const InputDecoration(
                      labelText: 'Sample name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if ((value ?? '').trim().isEmpty) {
                        return 'Sample name is required';
                      }
                      return null;
                    },
                  ),
                ],

                if (_mode == 'prep') ...[
                  TextFormField(
                    controller: _colonySampleIdController,
                    enabled: !isLoading,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Parent sample ID',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if ((value ?? '').trim().isEmpty) {
                        return 'Parent sample ID is required';
                      }
                      if (int.tryParse(value!.trim()) == null) {
                        return 'Enter a valid integer';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _prepNameController,
                    enabled: !isLoading,
                    decoration: const InputDecoration(
                      labelText: 'Sample name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if ((value ?? '').trim().isEmpty) {
                        return 'Sample name is required';
                      }
                      return null;
                    },
                  ),
                ],

                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: isLoading ? null : _submit,
                    child: isLoading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Create'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final notifier = ref.read(quickActionControllerProvider.notifier);

      if (_mode == 'cloning') {
        await notifier.createCloning(
          plasmidName: _plasmidNameController.text.trim(),
          insertName: _insertNameController.text.trim(),
        );
      } else if (_mode == 'transformation') {
        await notifier.createTransformation(
          plasmidId: int.parse(_plasmidIdController.text.trim()),
          sampleName: _colonyNameController.text.trim(),
        );
      } else {
        await notifier.createPrep(
          parentSampleId: int.parse(_colonySampleIdController.text.trim()),
          sampleName: _prepNameController.text.trim(),
        );
      }

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Created successfully')),
        );
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mapErrorMessage(error))),
      );
    }
  }
}