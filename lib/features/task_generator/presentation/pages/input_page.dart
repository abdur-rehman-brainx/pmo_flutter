import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';

import '../../../../core/utils/document_text_extractor.dart';
import '../bloc/task_generator_bloc.dart';
import '../bloc/task_generator_event.dart';
import '../bloc/task_generator_state.dart';
import '../widgets/info_banner.dart';
import 'result_page.dart';

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  late final TextEditingController _controller;
  bool _isPickingDocument = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TaskGeneratorBloc, TaskGeneratorState>(
      listenWhen: (previous, current) =>
          previous.status != TaskGeneratorStatus.success &&
          current.status == TaskGeneratorStatus.success &&
          current.generatedPlan != null,
      listener: (context, state) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ResultPage(plan: state.generatedPlan!),
          ),
        );
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Client Brief Input')),
        body: BlocBuilder<TaskGeneratorBloc, TaskGeneratorState>(
          builder: (context, state) {
            final isLoading = state.status == TaskGeneratorStatus.loading;

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Paste the client brief below and generate structured developer tickets.',
                ),
                const SizedBox(height: 16),
                if (state.inputWarning != null) ...[
                  InfoBanner(message: state.inputWarning!),
                  const SizedBox(height: 12),
                ],
                if (state.status == TaskGeneratorStatus.error &&
                    state.errorMessage != null) ...[
                  InfoBanner(
                    message: state.errorMessage!,
                    backgroundColor: Colors.red.shade100,
                  ),
                  const SizedBox(height: 12),
                ],
                TextField(
                  controller: _controller,
                  maxLines: 12,
                  onChanged: (value) {
                    context.read<TaskGeneratorBloc>().add(BriefChanged(value));
                  },
                  decoration: const InputDecoration(
                    hintText: 'Enter client brief text...',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: isLoading || _isPickingDocument
                      ? null
                      : () => _pickDocument(context),
                  icon: const Icon(Icons.upload_file),
                  label: Text(
                    _isPickingDocument
                        ? 'Extracting document...'
                        : 'Upload PDF/DOCX',
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () {
                          context.read<TaskGeneratorBloc>().add(
                            const GenerateRequested(),
                          );
                        },
                  child: isLoading
                      ? const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Generate Tickets'),
                ),
                if (state.status == TaskGeneratorStatus.error) ...[
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: isLoading
                        ? null
                        : () {
                            context.read<TaskGeneratorBloc>().add(
                              const RetryRequested(),
                            );
                          },
                    child: const Text('Retry'),
                  ),
                ],
                const SizedBox(height: 24),
                const InfoBanner(
                  message:
                      'Security note: Direct API calls from mobile apps expose keys. '
                      'Use a backend proxy in production.',
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _pickDocument(BuildContext context) async {
    setState(() {
      _isPickingDocument = true;
    });

    try {
      final result = await FilePicker.pickFiles(
        allowMultiple: false,
        type: FileType.custom,
        allowedExtensions: const ['pdf', 'docx'],
      );

      if (!mounted) {
        return;
      }

      final pickedPath = result?.files.single.path;
      if (pickedPath == null) {
        return;
      }

      final extractedText = await DocumentTextExtractor.extractFromFilePath(
        pickedPath,
      );
      if (!mounted) {
        return;
      }

      _controller.text = extractedText;
      context.read<TaskGeneratorBloc>().add(BriefChanged(extractedText));

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Document text extracted successfully.')),
      );
    } on DocumentExtractionException catch (error) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error.message)));
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to process document. Please try another file.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isPickingDocument = false;
        });
      }
    }
  }
}
