import { calendrierRepository } from '../repositories/CalendrierRepository.js';
import { cotisationRepository } from '../repositories/CotisationRepository.js';
import { memberRepository } from '../repositories/MemberRepository.js';
import { historiqueRepository } from '../repositories/HistoriqueRepository.js';
import { ApiError } from '../utils/ApiError.js';

const FREQ_JOURS = { hebdomadaire: 7, quinzomadaire: 15, mensuelle: 30 };

export const calendrierService = {
  /**
   * Génère automatiquement les séances (une par membre actif, ordre de passage)
   * et les cotisations associées pour chaque membre.
   */
  async genererCalendrier(tontine, actorId) {
    const membres = await memberRepository.findByTontine(tontine._id, {
      sort: { ordrePassage: 1 },
    });
    if (!membres.length) throw ApiError.badRequest('Aucun membre dans cette tontine');

    const intervalle = FREQ_JOURS[tontine.frequence] || 30;
    const seances = [];

    for (let i = 0; i < membres.length; i += 1) {
      const dateSeance = new Date(tontine.dateDebut);
      dateSeance.setDate(dateSeance.getDate() + i * intervalle);

      const seance = await calendrierRepository.create({
        tontine: tontine._id,
        numeroSeance: i + 1,
        dateSeance,
        beneficiaire: membres[i]._id,
      });

      // Une cotisation attendue par membre pour cette séance
      await Promise.all(
        membres.map((m) =>
          cotisationRepository.create({
            tontine: tontine._id,
            seance: seance._id,
            membre: m._id,
            montantDu: tontine.montantCotisation,
            dateEcheance: dateSeance,
          })
        )
      );

      seances.push(seance);
    }

    await historiqueRepository.create({
      tontine: tontine._id,
      type: 'seance_creee',
      description: `Calendrier généré (${seances.length} séances)`,
      acteur: actorId,
    });

    return seances;
  },

  listByTontine(tontineId) {
    return calendrierRepository.findByTontine(tontineId);
  },

  prochaineSeance(tontineId) {
    return calendrierRepository.findProchaine(tontineId);
  },
};
