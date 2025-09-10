# Enquiry Management Documentation

## Overview
The enquiry management system provides comprehensive CRUD operations for managing customer enquiries with role-based access control. Staff can create and manage their own enquiries, while admins have full access to all enquiries.

## Architecture

### Domain Layer
- **Enquiry**: Core entity with customer info, event details, status, and assignment
- **EnquiryFailure**: Error handling for enquiry operations
- **Status Management**: Pending, In Progress, Completed, Cancelled

### Infrastructure Layer
- **FirestoreEnquiryRepo**: Firestore implementation for data persistence
- **Real-time Updates**: Stream-based data synchronization
- **Query Optimization**: Indexed queries for performance

### Application Layer
- **EnquiryController**: Riverpod StateNotifier for CRUD operations
- **Stream Providers**: Real-time data providers for different views
- **State Management**: Loading, success, and error states

### Presentation Layer
- **EnquiryForm**: Comprehensive form for creating/editing enquiries
- **EnquiryListScreen**: Role-aware list with filtering and search
- **EnquiryListItem**: Reusable list item component

## Data Model

### Enquiry Entity
```dart
class Enquiry {
  String id;
  String customerName;
  String customerEmail;
  String customerPhone;
  String eventType;
  String status;
  DateTime eventDate;
  String eventLocation;
  String? description;
  String? assignedTo;
  String? assignedToName;
  int estimatedBudget;
  int actualCost;
  bool isQuoteGenerated;
  bool isInvoiceGenerated;
  DateTime createdAt;
  DateTime updatedAt;
  String? createdBy;
  String? createdByName;
}
```

### Event Types
- Wedding
- Corporate Event
- Birthday Party
- Anniversary
- Other

### Status Types
- Pending
- In Progress
- Completed
- Cancelled

## Role-Based Access Control

### Staff Access
- **Create**: Can create new enquiries
- **Read**: Can view own enquiries only
- **Update**: Can edit own enquiries
- **Delete**: Can delete own enquiries
- **Assignment**: Cannot assign enquiries to others

### Admin Access
- **Create**: Can create new enquiries
- **Read**: Can view all enquiries
- **Update**: Can edit any enquiry
- **Delete**: Can delete any enquiry
- **Assignment**: Can assign/unassign enquiries
- **Filtering**: Can filter by status, user, date range

## User Interface

### Enquiry Creation Form
- **Customer Information**: Name, email, phone (required)
- **Event Details**: Type, date, location (required)
- **Additional Info**: Description, estimated budget (optional)
- **Validation**: Real-time form validation
- **Error Handling**: User-friendly error messages

### Enquiry List Screen
- **Role-based Views**: Different lists for admin vs staff
- **Status Filtering**: Filter by enquiry status
- **Search**: Search by customer name or event details
- **Pagination**: Efficient data loading
- **Refresh**: Pull-to-refresh functionality

### List Item Display
- **Customer Info**: Name and contact details
- **Event Details**: Type, date, location
- **Status Badge**: Color-coded status indicator
- **Assignment Info**: Assigned user (if applicable)
- **Quick Actions**: Edit, delete, assign

## State Management

### EnquiryController States
- **Idle**: Initial state
- **Submitting**: Operation in progress
- **Success**: Operation completed successfully
- **Failure**: Operation failed with error details

### Stream Providers
- **allEnquiriesProvider**: All enquiries (admin only)
- **userEnquiriesProvider**: User's own enquiries
- **assignedEnquiriesProvider**: Assigned enquiries
- **enquiriesByStatusProvider**: Filtered by status

## Data Flow

### Creating an Enquiry
1. User fills out enquiry form
2. Form validation ensures data integrity
3. EnquiryController.createEnquiry() called
4. FirestoreEnquiryRepo persists to database
5. UI updates with success/error feedback
6. List automatically refreshes

### Viewing Enquiries
1. Appropriate provider selected based on role
2. Stream provides real-time data updates
3. UI renders list with loading/error states
4. User can filter, search, and refresh

### Updating Enquiry
1. User selects enquiry to edit
2. Form pre-populated with existing data
3. Changes validated and submitted
4. Database updated with new information
5. UI reflects changes immediately

## Error Handling

### Validation Errors
- **Required Fields**: Customer name, email, phone, event type, date, location
- **Format Validation**: Email format, phone length, date range
- **Business Rules**: Event date cannot be in the past

### Network Errors
- **Connection Issues**: Graceful degradation with retry options
- **Timeout Handling**: Clear error messages with retry buttons
- **Offline Support**: Queue operations for when connection restored

### Permission Errors
- **Unauthorized Access**: Redirect to appropriate screen
- **Role Restrictions**: Clear messaging about access limitations

## Performance Considerations

### Data Loading
- **Pagination**: Load enquiries in batches
- **Caching**: Riverpod providers cache data
- **Real-time Updates**: Efficient stream subscriptions

### UI Optimization
- **Lazy Loading**: Load list items as needed
- **Image Optimization**: Efficient image handling
- **State Management**: Minimal rebuilds with Riverpod

## Testing Strategy

### Unit Tests
- **Domain Models**: Enquiry and EnquiryFailure
- **Controllers**: EnquiryController state management
- **Repository**: Firestore operations (mocked)

### Widget Tests
- **Form Validation**: Input validation behavior
- **List Rendering**: Display and interaction
- **Error States**: Error handling UI

### Integration Tests
- **End-to-End Flow**: Create, view, edit, delete
- **Role-based Access**: Admin vs staff functionality
- **Real-time Updates**: Stream synchronization

## Future Enhancements

### Planned Features
- **Bulk Operations**: Select multiple enquiries
- **Advanced Filtering**: Date ranges, custom fields
- **Export Functionality**: CSV/PDF export
- **Notification System**: Real-time updates
- **Mobile Optimization**: Touch-friendly interface

### Technical Improvements
- **Offline Support**: Local data persistence
- **Performance**: Virtual scrolling for large lists
- **Accessibility**: Screen reader support
- **Internationalization**: Multi-language support
