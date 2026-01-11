import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:counsellor_anna/core/supabase_config.dart';
import 'package:counsellor_anna/core/constants.dart';
import 'package:counsellor_anna/features/auth/presentation/auth_state_provider.dart';

class ResourceUploadScreen extends ConsumerStatefulWidget {
  const ResourceUploadScreen({super.key});

  @override
  ConsumerState<ResourceUploadScreen> createState() =>
      _ResourceUploadScreenState();
}

class _ResourceUploadScreenState extends ConsumerState<ResourceUploadScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  PlatformFile? _selectedFile;
  bool _isUploading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'txt'],
    );

    if (result != null) {
      setState(() => _selectedFile = result.files.first);
    }
  }

  Future<void> _uploadResource() async {
    if (!_formKey.currentState!.validate() || _selectedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a file and fill all fields'),
        ),
      );
      return;
    }

    setState(() => _isUploading = true);

    try {
      final user = ref.read(authStateNotifierProvider).value;
      if (user == null) throw Exception('User not logged in');

      // Upload file to Supabase Storage
      final fileName =
          '${user.id}/${DateTime.now().millisecondsSinceEpoch}_${_selectedFile!.name}';

      await SupabaseConfig.client.storage
          .from(AppConstants.bucketResources)
          .uploadBinary(fileName, _selectedFile!.bytes!);

      // Get public URL
      final fileUrl = SupabaseConfig.client.storage
          .from(AppConstants.bucketResources)
          .getPublicUrl(fileName);

      // Save metadata to database
      await SupabaseConfig.client.from('resources').insert({
        'counsellor_id': user.id,
        'title': _titleController.text.trim(),
        'description': _descriptionController.text.trim(),
        'file_url': fileUrl,
        'file_type': _selectedFile!.extension,
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Resource uploaded successfully')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Upload failed: $e')));
      }
    } finally {
      setState(() => _isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Resource')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Resource Title',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? 'Please enter a title' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v!.isEmpty ? 'Please enter a description' : null,
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: _pickFile,
                icon: const Icon(Icons.attach_file),
                label: Text(
                  _selectedFile == null ? 'Select File' : _selectedFile!.name,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isUploading ? null : _uploadResource,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isUploading
                    ? const CircularProgressIndicator()
                    : const Text('Upload Resource'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
