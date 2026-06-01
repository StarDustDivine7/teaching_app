import '../models/notification_model.dart';

class NotificationsData {
  static List<NotificationModel> getNotifications() {
    return [
      NotificationModel(
        id: '1',
        title: 'New Follower',
        message: 'Sarah Johnson started following you',
        type: NotificationType.follow,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        actionRoute: '/profile',
      ),
      NotificationModel(
        id: '2',
        title: 'Content Liked',
        message: 'Mike Chen liked your content "Getting Started with Flutter"',
        type: NotificationType.like,
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        actionRoute: '/content/1',
      ),
      NotificationModel(
        id: '3',
        title: 'New Comment',
        message: 'Emma Davis commented on your post',
        type: NotificationType.comment,
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        actionRoute: '/content/1',
      ),
      NotificationModel(
        id: '4',
        title: 'System Update',
        message: 'New features are now available!',
        type: NotificationType.system,
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
      ),
      NotificationModel(
        id: '5',
        title: 'Content Liked',
        message: 'Alex Kumar liked your content',
        type: NotificationType.like,
        timestamp: DateTime.now().subtract(const Duration(days: 3)),
        actionRoute: '/content/2',
      ),
    ];
  }
}
