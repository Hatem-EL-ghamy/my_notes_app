import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nooot_app/features/notes/models/note.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nooot_app/features/notes/bloc/notes_bloc.dart';
import 'package:nooot_app/features/notes/bloc/notes_event.dart';
import 'package:nooot_app/core/localizations/app_localizations.dart';
import 'package:nooot_app/features/notes/ui/add_edit_note_screen.dart';

class NoteCard extends StatelessWidget {
  final Note note;

  const NoteCard({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddEditNoteScreen(note: note),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      note.title,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : Colors.grey[800],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'edit') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AddEditNoteScreen(note: note),
                          ),
                        );
                      } else if (value == 'delete') {
                        _showDeleteDialog(context, note.id);
                      }
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit, size: 18.sp),
                            SizedBox(width: 8.w),
                            Text(localizations.get('edit')),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(Icons.delete, size: 18.sp, color: Colors.red),
                            SizedBox(width: 8.w),
                            Text(
                              localizations.get('delete'),
                              style: const TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Text(
                note.content,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 12.h),
              Text(
                _formatDate(note.updatedAt, localizations),
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, String noteId) {
    final localizations = AppLocalizations.of(context);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(localizations.get('deleteNote')),
          content: Text(localizations.get('deleteConfirm')),
          actions: [
            TextButton(
              child: Text(localizations.get('cancel')),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: Text(
                localizations.get('delete'),
                style: const TextStyle(color: Colors.red),
              ),
              onPressed: () {
                context.read<NotesBloc>().add(DeleteNote(noteId: noteId));
                Navigator.of(context).pop();

                // Show delete confirmation
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(localizations.get('noteDeleted')),
                    backgroundColor: Colors.orange,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  String _formatDate(DateTime date, AppLocalizations localizations) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 0) {
      return localizations
          .get('daysAgo')
          .replaceAll('{0}', '${difference.inDays}');
    } else if (difference.inHours > 0) {
      return localizations
          .get('hoursAgo')
          .replaceAll('{0}', '${difference.inHours}');
    } else if (difference.inMinutes > 0) {
      return localizations
          .get('minutesAgo')
          .replaceAll('{0}', '${difference.inMinutes}');
    } else {
      return localizations.get('now');
    }
  }
}
