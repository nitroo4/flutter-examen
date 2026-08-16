import mongoose from 'mongoose';

const { Schema, model } = mongoose;

/**
 * Journal d'audit : trace toutes les actions importantes (création membre,
 * paiement, retard détecté, clôture de séance, etc.) pour l'écran "Historique".
 */
const historiqueSchema = new Schema(
  {
    tontine: { type: Schema.Types.ObjectId, ref: 'Tontine', required: true, index: true },
    type: {
      type: String,
      enum: [
        'membre_ajoute',
        'membre_modifie',
        'contribution_enregistree',
        'retard_detecte',
        'retard_regularise',
        'seance_creee',
        'seance_cloturee',
        'autre',
      ],
      required: true,
    },
    description: { type: String, required: true },
    acteur: { type: Schema.Types.ObjectId, ref: 'User', default: null },
    metadata: { type: Schema.Types.Mixed, default: {} },
  },
  { timestamps: true }
);

export const Historique = model('Historique', historiqueSchema);
