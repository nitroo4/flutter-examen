import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/contribution_provider.dart';
import '../../providers/cotisation_provider.dart';
import '../../models/cotisation.dart';

class EnregistrerContributionSheet extends StatefulWidget {
  final Cotisation cotisation;
  const EnregistrerContributionSheet({super.key, required this.cotisation});

  @override
  State<EnregistrerContributionSheet> createState() => _EnregistrerContributionSheetState();
}

class _EnregistrerContributionSheetState extends State<EnregistrerContributionSheet> {
  final _formKey = GlobalKey<FormState>();
  final _montantCtrl = TextEditingController();
  String _mode = 'especes';

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final provider = context.read<ContributionProvider>();
    final ok = await provider.enregistrer(
      cotisationId: widget.cotisation.id,
      montant: double.parse(_montantCtrl.text),
      modePaiement: _mode,
    );
    if (ok && mounted) {
      // rafraîchit la liste des cotisations de la tontine courante
      context.read<CotisationProvider>().loadByTontine(widget.cotisation.tontineId);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ContributionProvider>();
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
            Text('Enregistrer un paiement', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            TextFormField(
              controller: _montantCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: 'Montant (dû : ${widget.cotisation.montantDu})'),
              validator: (v) {
                if (v == null || v.isEmpty) return 'Requis';
                if (double.tryParse(v) == null) return 'Montant invalide';
                return null;
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _mode,
              decoration: const InputDecoration(labelText: 'Mode de paiement'),
              items: const [
                DropdownMenuItem(value: 'especes', child: Text('Espèces')),
                DropdownMenuItem(value: 'mobile_money', child: Text('Mobile Money')),
                DropdownMenuItem(value: 'virement', child: Text('Virement')),
                DropdownMenuItem(value: 'autre', child: Text('Autre')),
              ],
              onChanged: (v) => setState(() => _mode = v ?? 'especes'),
            ),
            if (provider.errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(provider.errorMessage!, style: const TextStyle(color: Colors.red)),
            ],
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: provider.isLoading ? null : _submit,
              child: provider.isLoading
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Text('Valider le paiement'),
            ),
          ],
        ),
      ),
    );
  }
}
