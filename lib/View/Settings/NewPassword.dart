import 'package:flutter/material.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/viewmodels/settingsviewmodel.dart';
import 'package:provider/provider.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _oldPassword = TextEditingController();
  final _newPassword = TextEditingController();
  final _confirmPassword = TextEditingController();

  bool _showOld = false;
  bool _showNew = false;
  bool _showConfirm = false;
  bool _loading = false;


  @override
  Widget build(BuildContext context) {
    final svm = Provider.of<SifreYenile>(context);
    return Scaffold(
      appBar: CustomAppBar(title: 'Şifre Değiştir'),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                elevation: 5,
                shadowColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.lock_reset_rounded, color: AppColors.mor2),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Güçlü bir şifre belirleyin: en az 8 karakter, büyük/küçük harf, sayı ve sembol önerilir.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Mevcut Şifre
              TextFormField(
                obscureText: !_showOld,
                controller: _oldPassword,
                decoration: _decoration(
                  'Mevcut Şifre',
                  shown: !_showOld,
                  onToggle: () => setState(() => _showOld = !_showOld),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Mevcut şifre gerekli';
                  if (v.length < 6) return 'Mevcut şifre çok kısa';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Yeni Şifre
              TextFormField(
                obscureText: !_showNew,
                controller: _newPassword,
                decoration: _decoration(
                  'Yeni Şifreniz',
                  shown: !_showNew,
                  onToggle: () => setState(() => _showNew = !_showNew),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Yeni şifre gerekli';
                  if (v.length < 8) return 'En az 8 karakter olmalı';
                  if (!RegExp(r'[A-Z]').hasMatch(v))
                    return 'En az bir büyük harf içermeli';
                  if (!RegExp(r'[a-z]').hasMatch(v))
                    return 'En az bir küçük harf içermeli';
                  if (!RegExp(r'\d').hasMatch(v))
                    return 'En az bir rakam içermeli';
                  return null;
                },
                onChanged: (_) => setState(() {}),
              ),

              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: svm.strengthOf(_newPassword.text),
                  minHeight: 8,
                ),
              ),
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  svm.strengthLabel(svm.strengthOf(_newPassword.text)),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
              const SizedBox(height: 14),

              // Şifre Tekrar
              TextFormField(
                obscureText: !_showConfirm,
                controller: _confirmPassword,
                decoration: _decoration(
                  'Yeni Şifreniz (Tekrar)',
                  shown: !_showConfirm,
                  onToggle: () => setState(() => _showConfirm = !_showConfirm),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty)
                    return 'Lütfen yeni şifreyi tekrar girin';
                  if (v != _newPassword.text) return 'Şifreler eşleşmiyor';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Kaydet Butonu
              SizedBox(
                height: 48,
                child: FilledButton.icon(
                  onPressed: _loading ? null : ()=> svm.handleSave(context,_formKey,currentPassword: _oldPassword.text,newPassword: _newPassword.text),
                  icon: _loading
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                      : const Icon(Icons.save_rounded),
                  label: const Text('KAYDET', style: TextStyle(fontSize: 18)),
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    backgroundColor: AppColors.mor1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _decoration(String label,
      {bool obscure = true, VoidCallback? onToggle, bool shown = false}) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Theme.of(context).dividerColor),
      ),
      suffixIcon: obscure
          ? IconButton(
        icon: Icon(shown ? Icons.visibility_off : Icons.visibility),
        onPressed: onToggle,
        tooltip: shown ? 'Gizle' : 'Göster',
      )
          : null,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }
}
