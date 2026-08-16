import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/membre_provider.dart';
import '../../models/membre.dart';

class AddMembreSheet extends StatefulWidget {
  final String tontineId;
  const AddMembreSheet({super.key, required this.tontineId});

  @override
  State<AddMembreSheet> createState() => _AddMembreSheetState();
}

class _AddMembreSheetState extends State<AddMembreSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nomCtrl = TextEditingController();
  final _prenomCtrl = TextEditingController();
  final _telCtrl = TextEditingController();
  bool _loading = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    final ok = await context.read<MembreProvider>().add(Membre(
          id: '',
          tontineId: widget.tontineId,
          nom: _nomCtrl.text.trim(),
          prenom: _prenomCtrl.text.trim(),
          telephone: _telCtrl.text.trim(),
          dateAdhesion: DateTime.now(),
          statut: 'actif',
        ));
    setState(() => _loading = false);
    if (ok && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Ajouter un membre', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nomCtrl,
              decoration: const InputDecoration(labelText: 'Nom'),
              validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(controller: _prenomCtrl, decoration: const InputDecoration(labelText: 'Prénom')),
            const SizedBox(height: 12),
            TextFormField(
              controller: _telCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Téléphone'),
              validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loading ? null : _submit,
              child: _loading
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Text('Ajouter'),
            ),
          ],
        ),
      ),
    );
  }
}
