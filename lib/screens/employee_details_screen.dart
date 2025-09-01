import 'package:flutter/material.dart';
import '../models/employee_model.dart';
import '../database/db_helper.dart';

class EmployeeDetailsScreen extends StatefulWidget {
  final Employee employee;

  EmployeeDetailsScreen({required this.employee});

  @override
  _EmployeeDetailsScreenState createState() => _EmployeeDetailsScreenState();
}

class _EmployeeDetailsScreenState extends State<EmployeeDetailsScreen> {
  final DatabaseHelper _dbHelper = DatabaseHelper();
  bool _isEditing = false;
  late TextEditingController _nameController;
  late TextEditingController _addressController;
  late TextEditingController _contactController;
  late TextEditingController _landmarkController;
  late TextEditingController _otherDetailsController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.employee.name);
    _addressController = TextEditingController(text: widget.employee.address);
    _contactController = TextEditingController(text: widget.employee.contactNumber);
    _landmarkController = TextEditingController(text: widget.employee.landmark);
    _otherDetailsController = TextEditingController(text: widget.employee.otherDetails ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Employee Details'),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.save : Icons.edit),
            onPressed: _isEditing ? _saveChanges : () => setState(() => _isEditing = true),
          ),
          if (_isEditing)
            IconButton(
              icon: Icon(Icons.cancel),
              onPressed: () {
                setState(() => _isEditing = false);
                _resetControllers();
              },
            ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: _isEditing ? _buildEditForm() : _buildDetailsView(),
      ),
    );
  }

  Widget _buildDetailsView() {
    return ListView(
      children: [
        _buildDetailCard('Name', widget.employee.name, Icons.person),
        _buildDetailCard('Address', widget.employee.address, Icons.location_on),
        _buildDetailCard('Contact Number', widget.employee.contactNumber, Icons.phone),
        _buildDetailCard('Landmark/Locality', widget.employee.landmark, Icons.place),
        if (widget.employee.otherDetails != null)
          _buildDetailCard('Other Details', widget.employee.otherDetails!, Icons.info),
        SizedBox(height: 32),
        ElevatedButton(
          onPressed: _deleteEmployee,
          child: Text('Delete Employee'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            minimumSize: Size(double.infinity, 50),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailCard(String title, String value, IconData icon) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value, style: TextStyle(fontSize: 16)),
      ),
    );
  }

  Widget _buildEditForm() {
    return Form(
      key: _formKey,
      child: ListView(
        children: [
          TextFormField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: 'Name *',
              hintText: 'Enter employee name',
              hintStyle: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter a name';
              }
              return null;
            },
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: _addressController,
            decoration: InputDecoration(
              labelText: 'Address *',
              hintText: 'Enter complete address',
              hintStyle: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter an address';
              }
              return null;
            },
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: _contactController,
            decoration: InputDecoration(
              labelText: 'Contact Number *',
              hintText: 'Enter phone number',
              hintStyle: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.phone,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter a contact number';
              }
              return null;
            },
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: _landmarkController,
            decoration: InputDecoration(
              labelText: 'Landmark/Locality *',
              hintText: 'Enter landmark or locality',
              hintStyle: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter a landmark';
              }
              return null;
            },
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: _otherDetailsController,
            decoration: InputDecoration(
              labelText: 'Other Details (Optional)',
              hintText: 'Enter any additional details',
              hintStyle: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              border: OutlineInputBorder(),
            ),
            maxLines: 2,
          ),
        ],
      ),
    );
  }

  Future<void> _saveChanges() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final updatedEmployee = Employee(
        id: widget.employee.id,
        name: _nameController.text.trim(),
        address: _addressController.text.trim(),
        contactNumber: _contactController.text.trim(),
        landmark: _landmarkController.text.trim(),
        otherDetails: _otherDetailsController.text.trim().isEmpty
            ? null
            : _otherDetailsController.text.trim(),
      );

      await _dbHelper.updateEmployee(updatedEmployee);
      
      setState(() => _isEditing = false);
      Navigator.pop(context, true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Employee updated successfully!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating employee: $e')),
      );
    }
  }

  Future<void> _deleteEmployee() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Employee'),
        content: Text('Are you sure you want to delete ${widget.employee.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete'),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await _dbHelper.deleteEmployee(widget.employee.id!);
        Navigator.pop(context, true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Employee deleted successfully!')),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error deleting employee: $e')),
        );
      }
    }
  }

  void _resetControllers() {
    _nameController.text = widget.employee.name;
    _addressController.text = widget.employee.address;
    _contactController.text = widget.employee.contactNumber;
    _landmarkController.text = widget.employee.landmark;
    _otherDetailsController.text = widget.employee.otherDetails ?? '';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _contactController.dispose();
    _landmarkController.dispose();
    _otherDetailsController.dispose();
    super.dispose();
  }
}
