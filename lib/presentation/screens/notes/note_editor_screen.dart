import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/data/models/subject_note.dart';
import 'package:calc_bro/presentation/providers/note_provider.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Note editor with title, content, course code, and tags fields.
// Auto-saves on pop if content exists. Tracks unsaved changes.
class NoteEditorScreen extends StatefulWidget {
  final String? noteId;

  const NoteEditorScreen({super.key, this.noteId});

  @override
  State<NoteEditorScreen> createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late TextEditingController _courseCodeController;
  late TextEditingController _tagsController;
  bool _isEditing = false;
  bool _hasUnsavedChanges = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _contentController = TextEditingController();
    _courseCodeController = TextEditingController();
    _tagsController = TextEditingController();

    _isEditing = widget.noteId != null;

    if (_isEditing) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _loadExistingNote();
      });
    }

    _titleController.addListener(_markUnsaved);
    _contentController.addListener(_markUnsaved);
    _courseCodeController.addListener(_markUnsaved);
    _tagsController.addListener(_markUnsaved);
  }

  void _loadExistingNote() {
    final provider = context.read<NoteProvider>();
    final note = provider.getNoteById(widget.noteId!);
    if (note != null) {
      _titleController.text = note.title;
      _contentController.text = note.content;
      _courseCodeController.text = note.courseCode ?? '';
      _tagsController.text = note.tags.join(', ');
      _hasUnsavedChanges = false;
    }
  }

  void _markUnsaved() {
    if (!_hasUnsavedChanges) {
      setState(() => _hasUnsavedChanges = true);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _courseCodeController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          _saveNote();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text(_isEditing ? 'Edit Note' : 'New Note'),
          actions: [
            if (_isEditing)
              IconButton(
                icon: const Icon(Icons.delete_outline,
                    color: AppColors.destructive),
                onPressed: () => _deleteNote(),
              ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () {
                  _saveNote();
                  if (mounted) Navigator.of(context).pop();
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Save',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _titleController,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
                decoration: const InputDecoration(
                  hintText: 'Note title',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                  hintStyle: TextStyle(
                    color: AppColors.textTertiary,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _buildMetaFields(),
              const SizedBox(height: 16),
              const Divider(height: 1),
              const SizedBox(height: 12),
              TextField(
                controller: _contentController,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.white,
                  height: 1.6,
                ),
                maxLines: null,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                decoration: const InputDecoration(
                  hintText: 'Start writing...',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                  hintStyle: TextStyle(
                    color: AppColors.textTertiary,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetaFields() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _courseCodeController,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.info,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: 'Course code',
              prefixIcon: Icon(Icons.book_outlined,
                  size: 16, color: AppColors.textTertiary),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              filled: true,
              fillColor: AppColors.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide:
                    BorderSide(color: AppColors.info.withValues(alpha: 0.3), width: 1),
              ),
              hintStyle: const TextStyle(
                color: AppColors.textTertiary,
                fontSize: 13,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: TextField(
            controller: _tagsController,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: 'Tags (comma separated)',
              prefixIcon: Icon(Icons.label_outline,
                  size: 16, color: AppColors.textTertiary),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              filled: true,
              fillColor: AppColors.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                    color: AppColors.glassBorder, width: 1),
              ),
              hintStyle: const TextStyle(
                color: AppColors.textTertiary,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ],
    );
  }

  List<String> _parseTags(String input) {
    return input
        .split(',')
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .toList();
  }

  void _saveNote() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    final provider = context.read<NoteProvider>();
    final courseCode = _courseCodeController.text.trim();
    final content = _contentController.text;
    final tags = _parseTags(_tagsController.text);

    if (_isEditing) {
      final existing = provider.getNoteById(widget.noteId!);
      if (existing != null) {
        provider.updateNote(existing.copyWith(
          title: title,
          courseCode: courseCode.isEmpty ? null : courseCode,
          content: content,
          tags: tags,
        ));
      }
    } else {
      provider.addNote(SubjectNote(
        title: title,
        courseCode: courseCode.isEmpty ? null : courseCode,
        content: content,
        tags: tags,
      ));
    }
  }

  void _deleteNote() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
        ),
        title: const Text('Delete Note',
            style: TextStyle(color: Colors.white)),
        content: const Text(
          'Delete this note? This cannot be undone.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
                foregroundColor: AppColors.destructive),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      final provider = context.read<NoteProvider>();
      await provider.deleteNote(widget.noteId!);
      if (mounted) Navigator.of(context).pop();
    }
  }
}
