import mongoose from 'mongoose';

const { Schema, model } = mongoose;

/**
 * Un Membre appartient à une Tontine.
 * Lié optionnellement à un compte User (pour la connexion mobile).
 */
const memberSchema = new Schema(
  {
    tontine: { type: Schema.Types.ObjectId, ref: 'Tontine', required: true, index: true },
    user: { type: Schema.Types.ObjectId, ref: 'User', default: null },
    nom: { type: String, required: true, trim: true },
    prenom: { type: String, trim: true },
    telephone: { type: String, required: true, trim: true },
    email: { type: String, trim: true, lowercase: true },
    dateAdhesion: { type: Date, default: Date.now },
    statut: { type: String, enum: ['actif', 'suspendu', 'retire'], default: 'actif' },
    ordrePassage: { type: Number, default: null }, // ordre de tour dans le calendrier
  },
  { timestamps: true }
);

memberSchema.index({ tontine: 1, telephone: 1 }, { unique: true });

export const Member = model('Member', memberSchema);
