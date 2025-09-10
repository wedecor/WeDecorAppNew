# Financial Guardrails Documentation

## Overview
The financial guardrails system provides role-based access control for financial data in the We Decor Enquiries application. Admin users can see full financial details (subtotal, discount, GST, total), while staff users only see estimate badges. This ensures sensitive financial information is protected while still providing useful information to staff members.

## Architecture

### Domain Layer
- **FinancialData**: Core financial model with calculations and validation
- **FinancialSummary**: Aggregated financial data for reporting
- **FinancialSettings**: System-wide financial configuration
- **EstimateBadge**: Visual indicator for staff users

### Infrastructure Layer
- **FinancialRepo**: Firestore-based financial data storage
- **Security Rules**: Firestore security rules for role-based access
- **Real-time Streams**: Live financial data updates

### Application Layer
- **FinancialController**: Riverpod StateNotifier for financial management
- **Stream Providers**: Real-time financial data providers
- **State Management**: Loading, success, and error states

### Presentation Layer
- **FinancialForm**: Admin-only financial data input form
- **FinancialSummaryWidget**: Role-aware financial display
- **EstimateBadgeWidget**: Staff-only estimate indicator

## Role-Based Access Control

### Admin Access
- **Full Financial Details**: Subtotal, discount amount, GST amount, total
- **Financial Forms**: Create and edit financial data
- **Financial Reports**: View financial summaries and analytics
- **Settings Management**: Configure financial settings

### Staff Access
- **Estimate Badges Only**: Visual indicators (Low/Medium/High)
- **No Financial Forms**: Cannot create or edit financial data
- **No Financial Details**: Cannot see specific amounts
- **Read-Only Estimates**: Can view estimate categories

## Financial Data Model

### FinancialData Structure
```dart
class FinancialData {
  String id;                    // Unique financial data ID
  String enquiryId;             // Related enquiry ID
  double subtotal;              // Base amount before discounts
  double discountAmount;        // Discount amount
  double discountPercentage;    // Discount percentage
  double gstAmount;             // GST amount
  double gstPercentage;         // GST percentage
  double totalAmount;           // Final total amount
  String currency;              // Currency code (AUD)
  DateTime createdAt;           // Creation timestamp
  DateTime updatedAt;           // Last update timestamp
  String? notes;                // Additional notes
  String? createdBy;            // Creator user ID
  String? updatedBy;            // Last updater user ID
}
```

### Financial Calculations
- **Discount Amount**: `subtotal * (discountPercentage / 100)`
- **GST Amount**: `(subtotal - discountAmount) * (gstPercentage / 100)`
- **Total Amount**: `(subtotal - discountAmount) + gstAmount`

### Estimate Badge Categories
- **Low**: Amount < $1,000 (Green badge)
- **Medium**: Amount $1,000 - $5,000 (Orange badge)
- **High**: Amount > $5,000 (Red badge)

## Security Implementation

### Firestore Security Rules
```javascript
// Financial data access rules
match /financialData/{financialDataId} {
  // Admin users can read and write
  allow read, write: if request.auth != null && 
    get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
  
  // Staff users cannot access financial data
  allow read, write: if false;
}
```

### UI-Level Protection
- **Role Checks**: UI components check user role before rendering
- **Conditional Rendering**: Financial forms only show for admins
- **Estimate Fallback**: Staff see estimate badges instead of amounts

## User Interface Components

### Financial Form (Admin Only)
- **Subtotal Input**: Base amount entry
- **Discount Controls**: Percentage and amount display
- **GST Controls**: Percentage and amount display
- **Real-time Calculations**: Live total updates
- **Notes Field**: Additional financial notes
- **Validation**: Input validation and error handling

### Financial Summary Widget
- **Admin View**: Full financial breakdown with amounts
- **Staff View**: Estimate badge only
- **Real-time Updates**: Live data synchronization
- **Responsive Design**: Adaptive layout for different screens

### Estimate Badge Widget
- **Visual Indicators**: Color-coded badges by amount range
- **Icon Support**: Trend indicators (up/down/flat)
- **Responsive**: Adapts to different screen sizes
- **Accessibility**: Proper contrast and labels

## Integration Points

### Enquiry Forms
- **Admin Forms**: Include financial section for new enquiries
- **Staff Forms**: Hide financial section completely
- **Validation**: Financial data validation before submission

### Enquiry Detail Screens
- **Admin Details**: Show full financial summary
- **Staff Details**: Show estimate badge only
- **Role-based Rendering**: Conditional display based on user role

### Dashboard Integration
- **Admin Dashboard**: Financial KPIs and summaries
- **Staff Dashboard**: Estimate counts and trends
- **Role-based Metrics**: Different metrics for different roles

## Financial Settings

### Default Configuration
- **GST Percentage**: 10% (configurable)
- **Currency**: AUD (configurable)
- **Discount Enabled**: Yes (configurable)
- **GST Enabled**: Yes (configurable)

### Settings Management
- **Admin Only**: Only admins can modify settings
- **Real-time Updates**: Changes apply immediately
- **Validation**: Settings validation and error handling
- **Audit Trail**: Track who changed what and when

## Data Validation

### Input Validation
- **Subtotal**: Must be positive number
- **Discount Percentage**: Must be 0-100%
- **GST Percentage**: Must be 0-100%
- **Currency**: Must be valid currency code
- **Notes**: Optional text field

### Business Rules
- **Discount Amount**: Cannot exceed subtotal
- **GST Calculation**: Applied after discount
- **Total Validation**: Must match calculated total
- **Currency Consistency**: All amounts in same currency

## Error Handling

### Validation Errors
- **Field Validation**: Real-time input validation
- **Business Rule Errors**: Cross-field validation
- **User Feedback**: Clear error messages
- **Recovery**: Easy error correction

### System Errors
- **Network Issues**: Graceful offline handling
- **Permission Errors**: Clear access denied messages
- **Data Corruption**: Validation and recovery
- **Fallback UI**: Safe error states

## Performance Considerations

### Data Loading
- **Lazy Loading**: Load financial data on demand
- **Caching**: Riverpod provider caching
- **Streams**: Real-time updates without polling
- **Optimization**: Efficient Firestore queries

### UI Performance
- **Conditional Rendering**: Only render what's needed
- **Memoization**: Cache expensive calculations
- **Debouncing**: Limit real-time updates
- **Responsive**: Smooth animations and transitions

## Testing Strategy

### Unit Tests
- **Domain Models**: Test financial calculations
- **Controllers**: Test financial management logic
- **Repository**: Test Firestore operations (mocked)
- **Widgets**: Test UI components

### Integration Tests
- **Role-based Access**: Test admin vs staff access
- **Financial Calculations**: Test calculation accuracy
- **UI Integration**: Test form and display components
- **Error Scenarios**: Test error handling

### Widget Tests
- **Financial Form**: Test form validation and submission
- **Estimate Badge**: Test badge display and colors
- **Financial Summary**: Test role-based rendering
- **Access Control**: Test UI-level protection

## Future Enhancements

### Planned Features
- **Multi-currency Support**: Support for different currencies
- **Tax Calculations**: More complex tax calculations
- **Financial Reports**: Detailed financial reporting
- **Audit Trail**: Complete financial change history

### Technical Improvements
- **Offline Support**: Local financial data storage
- **Advanced Validation**: More sophisticated business rules
- **Performance**: Optimize for large datasets
- **Security**: Enhanced security measures

### UI Enhancements
- **Financial Charts**: Visual financial data representation
- **Export Features**: Export financial data to various formats
- **Print Support**: Print-friendly financial summaries
- **Mobile Optimization**: Better mobile experience

## API Reference

### FinancialController
```dart
// Create financial data
await controller.createFinancialData(
  enquiryId: enquiryId,
  subtotal: subtotal,
  discountPercentage: discountPercentage,
  gstPercentage: gstPercentage,
  currency: currency,
  notes: notes,
);

// Update financial data
await controller.updateFinancialData(
  financialDataId: financialDataId,
  subtotal: subtotal,
  discountPercentage: discountPercentage,
  gstPercentage: gstPercentage,
  currency: currency,
  notes: notes,
);

// Delete financial data
await controller.deleteFinancialData(financialDataId);
```

### Stream Providers
```dart
// Watch financial data by enquiry
final financialData = ref.watch(financialDataByEnquiryIdProvider(enquiryId));

// Watch financial settings
final settings = ref.watch(financialSettingsProvider);

// Watch financial summary
final summary = ref.watch(financialSummaryProvider(
  startDate: startDate,
  endDate: endDate,
  userId: userId,
));
```

### FinancialRepo
```dart
// Calculate financial data
final financialData = repo.calculateFinancialData(
  enquiryId: enquiryId,
  subtotal: subtotal,
  discountPercentage: discountPercentage,
  gstPercentage: gstPercentage,
  currency: currency,
  notes: notes,
  createdBy: createdBy,
);

// Get financial summary
final summary = await repo.getFinancialSummary(
  startDate: startDate,
  endDate: endDate,
  userId: userId,
);
```

## Security Best Practices

### Data Protection
- **Role-based Access**: Strict role-based permissions
- **Input Validation**: Validate all financial inputs
- **Audit Logging**: Log all financial changes
- **Encryption**: Encrypt sensitive financial data

### Access Control
- **UI Protection**: Hide financial forms from staff
- **API Protection**: Server-side role validation
- **Data Filtering**: Filter financial data by role
- **Permission Checks**: Verify permissions before operations

### Error Handling
- **Graceful Degradation**: Handle permission errors gracefully
- **User Feedback**: Clear error messages
- **Logging**: Log security violations
- **Recovery**: Provide recovery options
