import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../content/providers/content_provider.dart';
import '../../../core/widgets/feedback/empty_state.dart';
import '../../../core/widgets/buttons/primary_button.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final contentProvider = context.watch<ContentProvider>();
    final bookmarkedContent = contentProvider.getBookmarkedContent();

    return Scaffold(
      appBar: AppBar(title: const Text('Bookmarks')),
      body: bookmarkedContent.isEmpty
          ? EmptyState(
              icon: Icons.bookmark_outline,
              title: 'No Bookmarks',
              message: 'Save content to view it here',
              action: PrimaryButton(
                text: 'Explore Content',
                onPressed: () => context.go('/explore'),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: bookmarkedContent.length,
              itemBuilder: (context, index) {
                final content = bookmarkedContent[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(child: Text(content.authorName[0])),
                    title: Text(content.title),
                    subtitle: Text(
                      content.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.bookmark),
                      onPressed: () =>
                          contentProvider.toggleBookmark(content.id),
                    ),
                    onTap: () => context.push('/content/${content.id}'),
                  ),
                );
              },
            ),
    );
  }
}
