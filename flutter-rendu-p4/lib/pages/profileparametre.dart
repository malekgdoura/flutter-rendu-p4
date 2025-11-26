import 'package:flutter/material.dart';

class ProfileParametrePage extends StatefulWidget {
  const ProfileParametrePage({super.key});

  @override
  State<ProfileParametrePage> createState() => _ProfileParametrePageState();
}

class _ProfileParametrePageState extends State<ProfileParametrePage> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _billingAddressController = TextEditingController();
  bool _submitted = false;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _billingAddressController.dispose();
    super.dispose();
  }

  String? _requiredValidator(String? value, String message) {
    if (!_submitted) {
      return null;
    }
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }

  void _onSubmit() {
    setState(() {
      _submitted = true;
    });
    if (_formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profil mis à jour')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: const Text('Paramètres du profil'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/images/minecraft.jpg',
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 45),
                _buildField(
                  controller: _currentPasswordController,
                  label: 'Mot de passe actuel',
                  obscureText: true,
                  validatorMessage: 'Le mot de passe ne doit pas être vide',
                ),
                const SizedBox(height: 30),
                _buildField(
                  controller: _newPasswordController,
                  label: 'Nouveau mot de passe',
                  obscureText: true,
                  validatorMessage: 'Le mot de passe ne doit pas être vide',
                ),
                const SizedBox(height: 30),
                _buildField(
                  controller: _billingAddressController,
                  label: 'Adresse de facturation',
                  keyboardType: TextInputType.streetAddress,
                  validatorMessage: "L'adresse email ne doit pas être vide",
                  minLines: 3,
                  maxLines: 3,
                ),
                const SizedBox(height: 45),
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _onSubmit,
                    child: const Text('Enregistrer'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String validatorMessage,
    bool obscureText = false,
    TextInputType? keyboardType,
    int minLines = 1,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      minLines: minLines,
      maxLines: maxLines,
      autovalidateMode:
          _submitted ? AutovalidateMode.always : AutovalidateMode.disabled,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      validator: (value) => _requiredValidator(value, validatorMessage),
    );
  }
}

