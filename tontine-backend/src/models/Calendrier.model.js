import mongoose from 'mongoose';

const { Schema, model } = mongoose;

/**
 * Une séance planifiée pour une tontine : date de cotisation + membre bénéficiaire du tour.
 */
const calendrierSchema = new Schema(
  {
    tontine: { type: Schema.Types.ObjectId, ref: 'Tontine', required: true, index: true },
    numeroSeance: { type: Number, required: true },
    dateSeance: { type: Date, required: true },
    beneficiaire: { type: Schema.Types.ObjectId, ref: 'Member', default: null },
    statut: { type: String, enum: ['a_venir', 'en_cours', 'terminee'], default: 'a_venir' },
  },
  { timestamps: true }
);

calendrierSchema.index({ tontine: 1, numeroSeance: 1 }, { unique: true });

export const Calendrier = model('Calendrier', calendrierSchema);
