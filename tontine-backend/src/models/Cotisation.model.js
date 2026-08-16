import mongoose from 'mongoose';

const { Schema, model } = mongoose;

/**
 * Définition d'une cotisation attendue pour une séance donnée d'une tontine
 * (le montant "dû" par chaque membre, généré à partir du calendrier).
 */
const cotisationSchema = new Schema(
  {
    tontine: { type: Schema.Types.ObjectId, ref: 'Tontine', required: true, index: true },
    seance: { type: Schema.Types.ObjectId, ref: 'Calendrier', required: true },
    membre: { type: Schema.Types.ObjectId, ref: 'Member', required: true },
    montantDu: { type: Number, required: true, min: 0 },
    dateEcheance: { type: Date, required: true },
    statut: {
      type: String,
      enum: ['en_attente', 'payee', 'partielle', 'en_retard'],
      default: 'en_attente',
    },
  },
  { timestamps: true }
);

cotisationSchema.index({ seance: 1, membre: 1 }, { unique: true });

export const Cotisation = model('Cotisation', cotisationSchema);
