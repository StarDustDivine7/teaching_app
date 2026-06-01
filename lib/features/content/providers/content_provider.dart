import 'package:flutter/material.dart';
import '../models/content_model.dart';
import '../data/explore_data.dart';

class ContentProvider extends ChangeNotifier {
  final List<String> _bookmarkedIds = [];

  List<String> get bookmarkedIds => _bookmarkedIds;

  bool isBookmarked(String contentId) {
    return _bookmarkedIds.contains(contentId);
  }

  void toggleBookmark(String contentId) {
    if (_bookmarkedIds.contains(contentId)) {
      _bookmarkedIds.remove(contentId);
    } else {
      _bookmarkedIds.add(contentId);
    }
    notifyListeners();
  }

  List<ContentModel> getBookmarkedContent() {
    final allContent = ExploreData.getContent();
    return allContent.where((c) => _bookmarkedIds.contains(c.id)).toList();
  }

  ContentModel? getContentById(String id) {
    try {
      return ExploreData.getContent().firstWhere((c) => c.id == id);
    } catch (e) {
      return null;
    }
  }
}
