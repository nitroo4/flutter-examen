import mongoose from 'mongoose';

const { Schema, model } = mongoose;

/**
 * Retard = trace explicite d'une cotisation non honorée à l'échéance.
 * Généré/mis à jour par le job planifié (retardChecker.job.js).
 */
const retardSchema = new Schema(
  {
    tontine: { type: Schema.Types.ObjectId, ref: 'Tontine', required: true, index: true },
    membre: { type: Schema.Types.ObjectId, ref: 'Member', required: true },
    cotisation: { type: Schema.Types.ObjectId, ref: 'Cotisation', required: true },
    montantRestant: { type: Number, required: true, min: 0 },
    joursRetard: { type: Number, required: true, min: 0, default: 0 },
    statut: { type: String, enum: ['ouvert', 'regularise'], default: 'ouvert' },
    dateRegularisation: { type: Date, default: null },
  },
  { timestamps: true }
);

retardSchema.index({ cotisation: 1 }, { unique: true });

export const Retard = model('Retard', retardSchema);
