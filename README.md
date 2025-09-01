# Searchyyyy - Employee Management App

A Flutter application for managing employee data with local storage and PDF export capabilities.

## 🚀 Features

- **Employee Management**: Add, view, edit, and delete employee records
- **Local Storage**: SQLite database for offline functionality
- **Search Functionality**: Search employees by name, contact, address, or landmark
- **PDF Export**: Export search results to PDF files
- **Clean UI**: Professional and modern interface
- **Cross-Platform**: Works on Android, iOS, Web, and Desktop

## 📱 App Screens

1. **Splash Screen**: App logo and branding
2. **Employee List**: View all employees with search functionality
3. **Add Employee**: Form to add new employee records
4. **Employee Details**: View and edit employee information

## 🛠️ Technical Stack

- **Framework**: Flutter
- **Database**: SQLite (sqflite package)
- **PDF Generation**: pdf and printing packages
- **State Management**: StatefulWidget
- **UI**: Material Design 3

## 📋 Employee Data Model

- Name (String)
- Address (String)
- Contact Number (String)
- Landmark/Locality (String)
- Other Details (String, optional)
- ID (int, auto-generated)

## 🎨 UI Features

- Professional blue theme
- Clean form inputs with proper validation
- Responsive design
- Smooth animations
- Glassmorphism effects
- Professional branding

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  sqflite: ^2.3.0
  path: ^1.8.3
  pdf: ^3.10.7
  printing: ^5.11.1
```

## 🚀 Getting Started

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd searchyyyy
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Platform Support

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 🎯 Key Features

### Employee Management
- Add new employees with complete details
- View employee list with search functionality
- Edit existing employee information
- Delete employee records

### Search & Filter
- Real-time search across all fields
- Filter results by any employee attribute
- Display result count

### PDF Export
- Export search results to PDF
- Professional table format
- Clean, readable layout

### Local Storage
- SQLite database for offline use
- No internet connection required
- Fast local data access

## 👨‍💻 Developer

**Developed by Shahim Np**

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

**Searchyyyy** - Professional Employee Management Made Simple
