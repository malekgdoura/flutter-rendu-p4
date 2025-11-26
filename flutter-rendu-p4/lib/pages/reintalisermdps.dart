import 'package:flutter/material.dart';

class ReinitialiserMotDePassePage extends StatefulWidget {
  const ReinitialiserMotDePassePage({super.key});

  @override
  State<ReinitialiserMotDePassePage> createState() => _ReinitialiserMotDePassePageState();
}

class _ReinitialiserMotDePassePageState extends State<ReinitialiserMotDePassePage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Demande envoyée')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Réinitialiser le mot de passe'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(20, 0, 20, 70),
              child: Image.asset(
                'assets/images/minecraft.jpg',
                width: 460,
                height: 215,
                fit: BoxFit.cover,
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              child: TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Username',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Le username ne doit pas etre vide';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 24),
            Container(
              margin: const EdgeInsets.fromLTRB(12, 0, 12, 30),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: _submit,
                child: const Text('Réinitialiser le mot de passe'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

