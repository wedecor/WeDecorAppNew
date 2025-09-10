# Enquiry Detail & Activity Management Documentation

## Overview
The enquiry detail system provides comprehensive management capabilities including status updates, assignment tracking, and activity logging. This system ensures full audit trails and enables efficient enquiry lifecycle management.

## Architecture

### Domain Layer
- **ActivityLog**: Comprehensive activity tracking with timestamps and metadata
- **ActivityLogAction**: Structured action types with descriptive messages
- **Enquiry**: Enhanced with activity logging integration

### Infrastructure Layer
- **ActivityLogRepo**: Firestore-based activity logging with real-time streams
- **Error Handling**: Graceful degradation for activity logging failures
- **Performance**: Optimized queries with proper indexing

### Application Layer
- **Enhanced EnquiryController**: Integrated activity logging for all operations
- **Status Management**: Automated activity logging for status changes
- **Assignment Tracking**: Complete assignment/unassignment audit trail

### Presentation Layer
- **EnquiryDetailScreen**: Comprehensive detail view with all management features
- **ActivityLogItem**: Reusable component for activity display
- **StatusUpdateDialog**: User-friendly status change interface
- **AssignmentDialog**: Assignment management with validation

## Activity Logging System

### Activity Types
- **Created**: Enquiry creation with creator information
- **Updated**: General enquiry updates with change tracking
- **Status Changed**: Status transitions with old/new status tracking
- **Assigned**: Assignment actions with assignee information
- **Unassigned**: Unassignment actions with previous assignee tracking
- **Commented**: Comment additions (future enhancement)
- **Deleted**: Enquiry deletion tracking

### Activity Log Structure
```dart
class ActivityLog {
  String id;
  String enquiryId;
  String action;
  String description;
  String actorId;
  String actorName;
  DateTime timestamp;
  Map<String, dynamic>? metadata;
}
```

### Metadata Tracking
- **Status Changes**: Old and new status values
- **Assignments**: Assignee names and user IDs
- **Comments**: Comment content and context
- **Custom Fields**: Extensible metadata for future features

## User Interface

### Enquiry Detail Screen
- **Information Card**: Complete enquiry details with formatted display
- **Status Card**: Current status with update functionality
- **Assignment Card**: Assignment status with management controls
- **Activity Log**: Chronological activity timeline with real-time updates

### Status Management
- **Visual Indicators**: Color-coded status badges
- **Update Dialog**: Dropdown selection with validation
- **Confirmation**: Clear feedback for status changes
- **Activity Logging**: Automatic activity log entries

### Assignment Management
- **Current Assignment**: Display current assignee information
- **Assignment Dialog**: User-friendly assignment interface
- **Validation**: Required field validation and error handling
- **Activity Tracking**: Complete assignment history

### Activity Timeline
- **Chronological Order**: Most recent activities first
- **Action Icons**: Visual indicators for different activity types
- **Actor Information**: Who performed each action
- **Timestamps**: Human-readable time ago display
- **Real-time Updates**: Live activity feed

## State Management

### Enhanced Controllers
- **Activity Integration**: All CRUD operations log activities
- **Error Handling**: Graceful activity logging failures
- **Performance**: Non-blocking activity logging
- **Consistency**: Reliable activity tracking

### Stream Providers
- **enquiryByIdProvider**: Single enquiry retrieval
- **activityLogsProvider**: Real-time activity stream
- **State Synchronization**: Automatic UI updates

## Data Flow

### Status Update Flow
1. User selects new status from dropdown
2. Validation ensures valid status transition
3. EnquiryController.updateStatus() called
4. Old status retrieved for activity logging
5. Status updated in Firestore
6. Activity logged with old/new status
7. UI updated with success feedback
8. Activity timeline refreshed

### Assignment Flow
1. User opens assignment dialog
2. Assignee name entered and validated
3. EnquiryController.assignEnquiry() called
4. Assignment updated in Firestore
5. Activity logged with assignee information
6. UI updated with new assignment
7. Activity timeline shows assignment action

### Activity Logging Flow
1. Any enquiry operation performed
2. ActivityLogRepo.logActivity() called
3. Activity stored in Firestore
4. Real-time stream updates UI
5. Activity timeline displays new entry

## Error Handling

### Activity Logging Failures
- **Non-blocking**: Main operations continue if logging fails
- **Error Logging**: Console logging for debugging
- **Graceful Degradation**: UI remains functional
- **Retry Logic**: Future enhancement for failed logs

### Validation Errors
- **Status Validation**: Ensure valid status transitions
- **Assignment Validation**: Required assignee information
- **User Feedback**: Clear error messages
- **Form Validation**: Real-time validation feedback

### Network Errors
- **Offline Handling**: Queue activities for later sync
- **Retry Mechanisms**: Automatic retry on connection restore
- **User Notification**: Clear offline indicators
- **Data Consistency**: Ensure data integrity

## Performance Considerations

### Activity Logging
- **Asynchronous**: Non-blocking activity logging
- **Batch Operations**: Efficient Firestore writes
- **Indexing**: Optimized queries for activity retrieval
- **Caching**: Riverpod provider caching

### UI Optimization
- **Lazy Loading**: Load activities as needed
- **Stream Management**: Efficient real-time updates
- **Memory Management**: Proper disposal of resources
- **State Optimization**: Minimal rebuilds

## Security Considerations

### Activity Logging
- **Actor Tracking**: Always log who performed actions
- **Immutable Logs**: Activity logs cannot be modified
- **Audit Trail**: Complete history of all changes
- **Permission Checks**: Role-based activity access

### Data Protection
- **Sensitive Data**: Careful handling of personal information
- **Access Control**: Role-based access to activities
- **Data Retention**: Configurable log retention policies
- **Privacy**: Respect user privacy in activity logs

## Testing Strategy

### Unit Tests
- **Activity Logging**: Test activity creation and retrieval
- **Status Updates**: Test status change functionality
- **Assignment Logic**: Test assignment/unassignment
- **Error Handling**: Test failure scenarios

### Widget Tests
- **Detail Screen**: Test UI components and interactions
- **Dialogs**: Test status and assignment dialogs
- **Activity Display**: Test activity log rendering
- **Navigation**: Test screen transitions

### Integration Tests
- **End-to-End Flow**: Complete enquiry management
- **Activity Tracking**: Verify activity logging
- **Real-time Updates**: Test live data synchronization
- **Error Scenarios**: Test failure handling

## Future Enhancements

### Planned Features
- **Comment System**: Add comments to enquiries
- **File Attachments**: Attach files to activities
- **Email Notifications**: Notify on status changes
- **Bulk Operations**: Manage multiple enquiries

### Technical Improvements
- **Offline Support**: Local activity storage
- **Advanced Filtering**: Filter activities by type/actor
- **Export Functionality**: Export activity logs
- **Analytics**: Activity analytics and reporting

### UI Enhancements
- **Rich Text**: Support for formatted comments
- **Image Support**: Display images in activities
- **Search**: Search through activity logs
- **Pagination**: Handle large activity logs

## API Reference

### ActivityLogRepo
```dart
// Log an activity
await activityRepo.logActivity(
  enquiryId: 'enquiry-id',
  action: ActivityLogAction.statusChanged('pending', 'in_progress'),
  actorId: 'user-id',
  actorName: 'User Name',
);

// Get activity logs
Stream<List<ActivityLog>> logs = activityRepo.getActivityLogs('enquiry-id');
```

### EnquiryController
```dart
// Update status with activity logging
await controller.updateStatus('enquiry-id', 'completed');

// Assign enquiry with activity logging
await controller.assignEnquiry('enquiry-id', 'user-id', 'User Name');

// Unassign enquiry with activity logging
await controller.unassignEnquiry('enquiry-id');
```

### Providers
```dart
// Get single enquiry
final enquiry = await ref.watch(enquiryByIdProvider('enquiry-id').future);

// Watch activity logs
final activities = ref.watch(activityLogsProvider('enquiry-id'));
```
