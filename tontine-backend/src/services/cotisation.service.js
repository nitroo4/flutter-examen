import { cotisationRepository } from '../repositories/CotisationRepository.js';
import { ApiError } from '../utils/ApiError.js';

export const cotisationService = {
  async getById(id) {
    const cotisation = await cotisationRepository.findById(id, ['membre', 'seance', 'tontine']);
    if (!cotisation) throw ApiError.notFound('Cotisation introuvable');
    return cotisation;
  },

  listByMembre(membreId, options) {
    return cotisationRepository.findByMembre(membreId, options);
  },

  listByTontine(tontineId, options) {
    return cotisationRepository.find({ tontine: tontineId }, options);
  },

  listEnRetard() {
    return cotisationRepository.findEnRetard();
  },

  updateStatut(id, statut) {
    return cotisationRepository.updateById(id, { statut });
  },
};
