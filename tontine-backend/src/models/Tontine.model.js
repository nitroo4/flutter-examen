import mongoose from 'mongoose';

const { Schema, model } = mongoose;

/**
 * La Tontine = le groupe / l'association d'épargne.
 */
const tontineSchema = new Schema(
  {
    nom: { type: String, required: true, trim: true },
    description: { type: String, trim: true },
    devise: { type: String, default: 'MGA' },
    montantCotisation: { type: Number, required: true, min: 0 },
    frequence: {
      type: String,
      enum: ['hebdomadaire', 'mensuelle', 'quinzomadaire'],
      default: 'mensuelle',
    },
    dateDebut: { type: Date, required: true },
    dateFin: { type: Date },
    responsable: { type: Schema.Types.ObjectId, ref: 'User', required: true },
    statut: { type: String, enum: ['active', 'cloturee', 'suspendue'], default: 'active' },
  },
  { timestamps: true }
);

export const Tontine = model('Tontine', tontineSchema);
