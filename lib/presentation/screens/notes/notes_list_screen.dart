import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:calc_bro/presentation/providers/note_provider.dart';
import 'package:calc_bro/presentation/widgets/notes/note_tile.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Notes list with search bar, course-code filter chips, and
// pinned/unpinned sections. Swipe to delete.
class NotesListScreen extends StatefulWidget {
  const NotesListScreen({super.key});

  @override
  State<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  final _searchController = TextEditingController();
  String? _selectedCourseCode;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Notes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _showSearch(context),
          ),
        ],
      ),
      body: Consumer<NoteProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.info),
            );
          }

          final allNotes = provider.allNotes;
          final courseCodes = provider.uniqueCourseCodes;
          final displayNotes = provider.isSearching
              ? provider.searchResults
              : (_selectedCourseCode != null
                  ? provider.getNotesByCourse(_selectedCourseCode!)
                  : allNotes);

          return Column(
            children: [
              if (provider.isSearching)
                _buildActiveSearchBar(provider),
              if (courseCodes.isNotEmpty)
                _buildFilterChips(courseCodes),
              Expanded(
                child: displayNotes.isEmpty
                    ? _buildEmptyState(provider.isSearching || _selectedCourseCode != null)
                    : _buildNotesList(displayNotes, provider),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/notes/new'),
        elevation: 8,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }

  Widget _buildActiveSearchBar(NoteProvider provider) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.glassBorder, width: 0.5),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, size: 18, color: AppColors.textTertiary),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _searchController,
              autofocus: true,
              style: const TextStyle(color: Colors.white, fontSize: 15),
              decoration: const InputDecoration(
                hintText: 'Search notes...',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 10),
              ),
              onChanged: (query) => provider.searchNotes(query),
            ),
          ),
          GestureDetector(
            onTap: () {
              _searchController.clear();
              provider.clearSearch();
            },
            child: const Icon(Icons.close, size: 18, color: AppColors.textTertiary),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips(List<String> courseCodes) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: FilterChip(
              label: const Text('All'),
              selected: _selectedCourseCode == null,
              onSelected: (_) {
                setState(() => _selectedCourseCode = null);
              },
              backgroundColor: AppColors.surface,
              selectedColor: AppColors.info.withValues(alpha: 0.2),
              checkmarkColor: AppColors.info,
              labelStyle: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: _selectedCourseCode == null
                    ? AppColors.info
                    : AppColors.textSecondary,
              ),
              side: BorderSide(
                color: _selectedCourseCode == null
                    ? AppColors.info.withValues(alpha: 0.3)
                    : AppColors.glassBorder,
                width: 0.5,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          ...courseCodes.map(
            (code) => Padding(
              padding: const EdgeInsets.only(right: 6),
              child: FilterChip(
                label: Text(code),
                selected: _selectedCourseCode == code,
                onSelected: (_) {
                  setState(() {
                    _selectedCourseCode =
                        _selectedCourseCode == code ? null : code;
                  });
                },
                backgroundColor: AppColors.surface,
                selectedColor: AppColors.info.withValues(alpha: 0.2),
                checkmarkColor: AppColors.info,
                labelStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: _selectedCourseCode == code
                      ? AppColors.info
                      : AppColors.textSecondary,
                ),
                side: BorderSide(
                  color: _selectedCourseCode == code
                      ? AppColors.info.withValues(alpha: 0.3)
                      : AppColors.glassBorder,
                  width: 0.5,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesList(List<dynamic> notes, NoteProvider provider) {
    final pinnedNotes = notes.where((n) => n.isPinned).toList();
    final unpinnedNotes = notes.where((n) => !n.isPinned).toList();

    return ListView(
      padding: const EdgeInsets.only(top: 4, bottom: 100),
      children: [
        if (pinnedNotes.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Row(
              children: [
                Icon(Icons.push_pin,
                    size: 14, color: AppColors.info.withValues(alpha: 0.7)),
                const SizedBox(width: 6),
                const Text(
                  'Pinned',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.info,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
          ...pinnedNotes.map(
            (note) => NoteTile(
              note: note,
              onTap: () => context.push('/notes/${note.id}'),
              onDismissed: () => provider.deleteNote(note.id),
            ),
          ),
          if (unpinnedNotes.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: const Text(
                'Others',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textTertiary,
                  letterSpacing: 0.3,
                ),
              ),
            ),
        ],
        ...unpinnedNotes.map(
          (note) => NoteTile(
            note: note,
            onTap: () => context.push('/notes/${note.id}'),
            onDismissed: () => provider.deleteNote(note.id),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(bool hasFilters) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              hasFilters ? Icons.search_off : Icons.note_outlined,
              size: 48,
              color: AppColors.textTertiary,
            ),
            const SizedBox(height: 16),
            Text(
              hasFilters ? 'No matching notes' : 'No notes yet',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              hasFilters
                  ? 'Try a different search or filter'
                  : 'Tap + to create your first note',
              style: const TextStyle(color: AppColors.textTertiary),
            ),
          ],
        ),
      ),
    );
  }

  void _showSearch(BuildContext context) {
    final provider = context.read<NoteProvider>();
    provider.searchNotes('');
    setState(() {});
  }
}
