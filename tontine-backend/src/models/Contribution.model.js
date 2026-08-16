import mongoose from 'mongoose';

const { Schema, model } = mongoose;

/**
 * Un paiement réel effectué par un membre pour une cotisation donnée.
 * Une cotisation peut avoir plusieurs contributions (paiements partiels).
 */
const contributionSchema = new Schema(
  {
    cotisation: { type: Schema.Types.ObjectId, ref: 'Cotisation', required: true, index: true },
    membre: { type: Schema.Types.ObjectId, ref: 'Member', required: true },
    tontine: { type: Schema.Types.ObjectId, ref: 'Tontine', required: true },
    montant: { type: Number, required: true, min: 0 },
    datePaiement: { type: Date, default: Date.now },
    modePaiement: {
      type: String,
      enum: ['especes', 'mobile_money', 'virement', 'autre'],
      default: 'especes',
    },
    reference: { type: String, trim: true },
    enregistrePar: { type: Schema.Types.ObjectId, ref: 'User' },
  },
  { timestamps: true }
);

export const Contribution = model('Contribution', contributionSchema);
