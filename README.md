# Employee Management App

A Flutter application for managing employee data with local storage and PDF export capabilities.

## Features

- **Employee Data Management**: Add, view, edit, and delete employee records
- **Local SQLite Database**: Offline storage using sqflite package
- **Search Functionality**: Search employees by any field (name, address, contact, landmark, etc.)
- **PDF Export**: Export search results to PDF format
- **Clean UI**: Material Design 3 interface with intuitive navigation

## Employee Data Fields

- **Name** (Required)
- **Address** (Required)
- **Contact Number** (Required)
- **Landmark/Locality** (Required)
- **Other Details** (Optional)

## Setup Instructions

### Prerequisites

- Flutter SDK (latest stable version)
- FVM (Flutter Version Management) - recommended
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd manage_people
   ```

2. **Install FVM and Flutter (if not already installed)**
   ```bash
   # Install FVM
   dart pub global activate fvm
   
   # Install Flutter using FVM
   fvm install 3.24.5
   fvm use 3.24.5
   ```

3. **Install dependencies**
   ```bash
   fvm flutter pub get
   ```

4. **Run the application**
   ```bash
   fvm flutter run
   ```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── employee_model.dart   # Employee data model
├── database/
│   └── db_helper.dart        # SQLite database operations
├── screens/
│   ├── employee_list_screen.dart    # Main list with search
│   ├── add_employee_screen.dart     # Add new employee form
│   └── employee_details_screen.dart # View/edit employee details
├── widgets/
│   └── employee_list_item.dart      # Employee list item widget
└── utils/
    └── pdf_export.dart       # PDF generation utility
```

## Usage

### Adding Employees
1. Tap the floating action button (+) on the main screen
2. Fill in the required fields (Name, Address, Contact Number, Landmark)
3. Optionally add other details
4. Tap "Save Employee"

### Searching Employees
1. Use the search bar at the top of the main screen
2. Search by any field: name, address, contact number, landmark, or other details
3. Results are displayed in real-time

### Viewing Employee Details
1. Tap on any employee in the list
2. View all employee information
3. Use the edit button to modify details
4. Use the delete button to remove employees

### Exporting to PDF
1. Perform a search to filter employees
2. Tap the PDF icon in the app bar
3. The PDF will be generated and opened for printing/saving

## Dependencies

- **sqflite**: SQLite database for local storage
- **path**: Path manipulation utilities
- **pdf**: PDF generation library
- **printing**: PDF printing and sharing

## Building for Production

## FVM Version

fvm 3.35.2

### Android APK
```bash
fvm flutter build apk --release
```

### Android App Bundle
```bash
fvm flutter build appbundle --release
```

## Offline Capabilities

This app works completely offline:
- All data is stored locally using SQLite
- No internet connection required
- Data persists between app sessions
- Perfect for field work or areas with limited connectivity

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License.
