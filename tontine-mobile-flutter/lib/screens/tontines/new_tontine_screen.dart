import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/tontine_provider.dart';
import '../../models/tontine.dart';

class NewTontineScreen extends StatefulWidget {
  const NewTontineScreen({super.key});

  @override
  State<NewTontineScreen> createState() => _NewTontineScreenState();
}

class _NewTontineScreenState extends State<NewTontineScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomCtrl = TextEditingController();
  final _montantCtrl = TextEditingController();
  String _frequence = 'mensuelle';
  DateTime _dateDebut = DateTime.now();
  bool _loading = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    final ok = await context.read<TontineProvider>().createTontine(Tontine(
          id: '',
          nom: _nomCtrl.text.trim(),
          devise: 'MGA',
          montantCotisation: double.parse(_montantCtrl.text),
          frequence: _frequence,
          dateDebut: _dateDebut,
          statut: 'active',
        ));
    setState(() => _loading = false);
    if (ok && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nouvelle tontine')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nomCtrl,
                decoration: const InputDecoration(labelText: 'Nom de la tontine'),
                validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _montantCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Montant de cotisation'),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Requis';
                  if (double.tryParse(v) == null) return 'Montant invalide';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _frequence,
                decoration: const InputDecoration(labelText: 'Fréquence'),
                items: const [
                  DropdownMenuItem(value: 'hebdomadaire', child: Text('Hebdomadaire')),
                  DropdownMenuItem(value: 'quinzomadaire', child: Text('Quinzomadaire')),
                  DropdownMenuItem(value: 'mensuelle', child: Text('Mensuelle')),
                ],
                onChanged: (v) => setState(() => _frequence = v ?? 'mensuelle'),
              ),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Date de début'),
                subtitle: Text('${_dateDebut.day}/${_dateDebut.month}/${_dateDebut.year}'),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _dateDebut,
                    firstDate: DateTime.now().subtract(const Duration(days: 365)),
                    lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
                  );
                  if (picked != null) setState(() => _dateDebut = picked);
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _loading ? null : _submit,
                child: _loading
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : const Text('Créer la tontine'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
