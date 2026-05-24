import 'package:flutter/material.dart';
import 'package:calc_bro/data/models/syllabus_content.dart';
import 'package:calc_bro/theme/app_theme.dart';
import 'package:calc_bro/presentation/widgets/exam/syllabus_topic_tile.dart';

// Syllabus section that lists all topics with studied/priority
// toggles, drag-to-delete, and a text-field row to add new topics.
class SyllabusEditor extends StatefulWidget {
  final SyllabusContent syllabus;
  final VoidCallback? onRefresh;
  final Future<void> Function(String topicId)? onToggleStudied;
  final Future<void> Function(String topicId)? onTogglePriority;
  final Future<void> Function(SyllabusTopic topic)? onAddTopic;
  final Future<void> Function(String topicId)? onRemoveTopic;

  const SyllabusEditor({
    super.key,
    required this.syllabus,
    this.onRefresh,
    this.onToggleStudied,
    this.onTogglePriority,
    this.onAddTopic,
    this.onRemoveTopic,
  });

  @override
  State<SyllabusEditor> createState() => _SyllabusEditorState();
}

class _SyllabusEditorState extends State<SyllabusEditor> {
  final _topicController = TextEditingController();

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Syllabus',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const Spacer(),
            if (widget.syllabus.topics.isNotEmpty)
              Text(
                '${widget.syllabus.studiedTopics}/${widget.syllabus.totalTopics}',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (widget.syllabus.topics.isEmpty)
          _buildEmptyState()
        else
          ...widget.syllabus.topics.map(
            (topic) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SyllabusTopicTile(
                topicId: topic.id,
                title: topic.title,
                isStudied: topic.isStudied,
                isPriority: topic.isPriority,
                onToggleStudied: () async {
                  await widget.onToggleStudied?.call(topic.id);
                },
                onTogglePriority: () async {
                  await widget.onTogglePriority?.call(topic.id);
                },
                onDelete: () async {
                  await widget.onRemoveTopic?.call(topic.id);
                },
              ),
            ),
          ),
        const SizedBox(height: 12),
        _buildAddTopicRow(),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Text(
        'No topics added yet. Add topics to track your study progress.',
        style: TextStyle(
          fontSize: 13,
          color: AppColors.textTertiary,
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildAddTopicRow() {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            controller: _topicController,
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: InputDecoration(
              hintText: 'Add a topic...',
              hintStyle: const TextStyle(color: AppColors.textTertiary, fontSize: 14),
              filled: true,
              fillColor: AppColors.surface,
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
            textCapitalization: TextCapitalization.sentences,
            onFieldSubmitted: (_) => _addTopic(),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: _addTopic,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.glassMedium,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.glassBorder, width: 0.5),
            ),
            child: const Icon(Icons.add, color: Colors.white54, size: 20),
          ),
        ),
      ],
    );
  }

  void _addTopic() {
    final text = _topicController.text.trim();
    if (text.isEmpty) return;
    final topic = SyllabusTopic(title: text);
    widget.onAddTopic?.call(topic);
    _topicController.clear();
  }
}
