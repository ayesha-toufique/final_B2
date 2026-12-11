import 'package:flutter/material.dart';

void main() => runApp(const RegistrationApp());

class RegistrationApp extends StatelessWidget {
  const RegistrationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'B2 Q1',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const RegistrationScreen(),
    );
  }
}

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {

  void submitRegistration() {
    FocusScope.of(context).unfocus();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registration submitted'),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Workshop Registration')),
      // adding single cild scrool view
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const InfoCard(),
              const SizedBox(height: 20),
               LabeledField(label: 'Full name', hint: 'e.g. Areeba Khan', action: TextInputAction.next,
  onSubmitted: () {
    FocusScope.of(context).nextFocus();
  },),
              // textinput.next is added for moving to the next input field
              
               LabeledField(label: 'Email', hint: 'name@example.com', action: TextInputAction.next,
  onSubmitted: () {
    FocusScope.of(context).nextFocus();
  },),
              
               LabeledField(label: 'Phone', hint: '03XX XXXXXXX', action: TextInputAction.next,
  onSubmitted: () {
    FocusScope.of(context).nextFocus();
  },),
              
              LabeledField(label: 'City', hint: 'e.g. Lahore', action: TextInputAction.next,
  onSubmitted: () {
    FocusScope.of(context).nextFocus();
  },),
              
               LabeledField(label: 'Organisation', hint: 'School or company', action: TextInputAction.next,
  onSubmitted: () {
    FocusScope.of(context).nextFocus();
  },),
              
               LabeledField(label: 'Why are you joining?', hint: 'One line', action: TextInputAction.done,
  onSubmitted: () {
    submitRegistration();
  },),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Registration submitted')),
                  );
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text('Register'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  const InfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Flutter Weekend Workshop',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Saturday and Sunday · 10:00 to 16:00'),
          SizedBox(height: 4),
          Text('Fill in every field, then tap Register.'),
        ],
      ),
    );
  }
}

class LabeledField extends StatelessWidget {
  final String label;
  final String hint;
  final TextInputAction action;
  final VoidCallback onSubmitted;

   LabeledField({super.key, required this.label, required this.hint, required this.action, required this.onSubmitted});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          TextField(
            textInputAction: action,
onSubmitted: (_) => onSubmitted(),
            decoration: InputDecoration(
              hintText: hint,
              border: const OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }
}
