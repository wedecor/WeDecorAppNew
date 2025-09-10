import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_log.freezed.dart';
part 'activity_log.g.dart';

@freezed
class ActivityLog with _$ActivityLog {
  const factory ActivityLog({
    required String id,
    required String enquiryId,
    required String action,
    required String description,
    required String actorId,
    required String actorName,
    required DateTime timestamp,
    Map<String, dynamic>? metadata,
  }) = _ActivityLog;

  factory ActivityLog.fromJson(Map<String, dynamic> json) => _$ActivityLogFromJson(json);

  const ActivityLog._();

  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago';
    } else {
      return 'Just now';
    }
  }

  String get actionDisplayName {
    switch (action) {
      case 'created':
        return 'Created enquiry';
      case 'updated':
        return 'Updated enquiry';
      case 'status_changed':
        return 'Changed status';
      case 'assigned':
        return 'Assigned enquiry';
      case 'unassigned':
        return 'Unassigned enquiry';
      case 'commented':
        return 'Added comment';
      case 'deleted':
        return 'Deleted enquiry';
      default:
        return action.replaceAll('_', ' ').split(' ').map((word) => 
          word.isEmpty ? word : word[0].toUpperCase() + word.substring(1)
        ).join(' ');
    }
  }
}

@freezed
class ActivityLogAction with _$ActivityLogAction {
  const factory ActivityLogAction.created() = Created;
  const factory ActivityLogAction.updated() = Updated;
  const factory ActivityLogAction.statusChanged(String oldStatus, String newStatus) = StatusChanged;
  const factory ActivityLogAction.assigned(String assigneeName) = Assigned;
  const factory ActivityLogAction.unassigned(String previousAssigneeName) = Unassigned;
  const factory ActivityLogAction.commented(String comment) = Commented;
  const factory ActivityLogAction.deleted() = Deleted;

  const ActivityLogAction._();

  String get action => when(
    created: () => 'created',
    updated: () => 'updated',
    statusChanged: (oldStatus, newStatus) => 'status_changed',
    assigned: (assigneeName) => 'assigned',
    unassigned: (previousAssigneeName) => 'unassigned',
    commented: (comment) => 'commented',
    deleted: () => 'deleted',
  );

  String get description => when(
    created: () => 'Enquiry was created',
    updated: () => 'Enquiry details were updated',
    statusChanged: (oldStatus, newStatus) => 'Status changed from ${_formatStatus(oldStatus)} to ${_formatStatus(newStatus)}',
    assigned: (assigneeName) => 'Assigned to $assigneeName',
    unassigned: (previousAssigneeName) => 'Unassigned from $previousAssigneeName',
    commented: (comment) => 'Added comment: $comment',
    deleted: () => 'Enquiry was deleted',
  );

  Map<String, dynamic>? get metadata => when(
    created: () => null,
    updated: () => null,
    statusChanged: (oldStatus, newStatus) => {
      'old_status': oldStatus,
      'new_status': newStatus,
    },
    assigned: (assigneeName) => {
      'assignee_name': assigneeName,
    },
    unassigned: (previousAssigneeName) => {
      'previous_assignee_name': previousAssigneeName,
    },
    commented: (comment) => {
      'comment': comment,
    },
    deleted: () => null,
  );

  String _formatStatus(String status) {
    switch (status) {
      case 'pending':
        return 'Pending';
      case 'in_progress':
        return 'In Progress';
      case 'completed':
        return 'Completed';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status;
    }
  }
}
