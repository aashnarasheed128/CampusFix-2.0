import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AnonymousReportScreen extends StatefulWidget {
  const AnonymousReportScreen({super.key});

  @override
  State<AnonymousReportScreen> createState() => _AnonymousReportScreenState();
}

class _AnonymousReportScreenState extends State<AnonymousReportScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _messageController = TextEditingController();

  bool _isAnonymous = false;
  String _name = '';
  String _email = '';
  String _mobile = '';

  final CollectionReference _reports =
      FirebaseFirestore.instance.collection('anonymous_reports');

  Future<void> _submitReport() async {
    if (_formKey.currentState!.validate()) {
      try {
        await _reports.add({
          'name': _isAnonymous ? 'Anonymous' : _name,
          'email': _isAnonymous ? 'Anonymous' : _email,
          'mobile': _isAnonymous ? 'Anonymous' : _mobile,
          'message': _messageController.text.trim(),
          'anonymous': _isAnonymous,
          'timestamp': FieldValue.serverTimestamp(),
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Report submitted successfully!")),
        );

        _formKey.currentState!.reset();
        setState(() {
          _isAnonymous = false;
        });
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to submit report: $e")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Anonymous Reporting"),
        backgroundColor: Colors.red.shade700,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Submit issues anonymously if needed",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            CheckboxListTile(
              title: const Text("🕶️ Submit anonymously"),
              value: _isAnonymous,
              onChanged: (bool? value) {
                setState(() {
                  _isAnonymous = value ?? false;
                });
              },
            ),
            const SizedBox(height: 15),

            Form(
              key: _formKey,
              child: Column(
                children: [
                  // Only show personal info fields if NOT anonymous
                  if (!_isAnonymous) ...[
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: "Name *",
                        hintText: "Eg: John Doe",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value == null || value.isEmpty ? 'Enter your name' : null,
                      onChanged: (val) => _name = val,
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: "Email *",
                        hintText: "Eg: john@example.com",
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Enter email';
                        if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                          return 'Enter valid email';
                        }
                        return null;
                      },
                      onChanged: (val) => _email = val,
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: "Mobile Number *",
                        hintText: "Eg: +91 9876543210",
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Enter mobile number';
                        if (!RegExp(r'^[0-9]{10,13}$').hasMatch(value)) {
                          return 'Enter valid number';
                        }
                        return null;
                      },
                      onChanged: (val) => _mobile = val,
                    ),
                    const SizedBox(height: 15),
                  ],

                  // Message Field
                  TextFormField(
                    controller: _messageController,
                    decoration: const InputDecoration(
                      labelText: "Message *",
                      hintText: "Describe the issue",
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 5,
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Enter a message' : null,
                  ),
                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.send),
                      label: const Text("Submit Report"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade700,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: _submitReport,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
