import 'package:flutter/material.dart';

// Bottom-sheet form to create or edit a single flashcard (front/back).
class FlashcardCardEditor extends StatefulWidget {
  final String deckId;
  final String? initialFront;
  final String? initialBack;
  final void Function(String front, String back) onSave;

  const FlashcardCardEditor({
    super.key,
    required this.deckId,
    this.initialFront,
    this.initialBack,
    required this.onSave,
  });

  @override
  State<FlashcardCardEditor> createState() => _FlashcardCardEditorState();
}

class _FlashcardCardEditorState extends State<FlashcardCardEditor> {
  late final TextEditingController _frontController;
  late final TextEditingController _backController;

  @override
  void initState() {
    super.initState();
    _frontController = TextEditingController(text: widget.initialFront ?? '');
    _backController = TextEditingController(text: widget.initialBack ?? '');
  }

  @override
  void dispose() {
    _frontController.dispose();
    _backController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialFront != null;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(24, 24, 24, 24 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isEditing ? 'Edit Card' : 'New Card',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _frontController,
            style: const TextStyle(color: Colors.white),
            maxLines: 3,
            minLines: 2,
            decoration: const InputDecoration(
              labelText: 'Front (Question)',
              hintText: 'Enter the question or prompt',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _backController,
            style: const TextStyle(color: Colors.white),
            maxLines: 3,
            minLines: 2,
            decoration: const InputDecoration(
              labelText: 'Back (Answer)',
              hintText: 'Enter the answer or explanation',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    final front = _frontController.text.trim();
                    final back = _backController.text.trim();
                    if (front.isNotEmpty && back.isNotEmpty) {
                      widget.onSave(front, back);
                      Navigator.pop(context);
                    }
                  },
                  child: Text(isEditing ? 'Save' : 'Add'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
