import { retardRepository } from '../repositories/RetardRepository.js';
import { ApiError } from '../utils/ApiError.js';

export const retardService = {
  listByTontine(tontineId, options) {
    return retardRepository.findByTontine(tontineId, options);
  },

  listByMembre(membreId) {
    return retardRepository.findOuvertsByMembre(membreId);
  },

  async getById(id) {
    const retard = await retardRepository.findById(id, ['membre', 'cotisation']);
    if (!retard) throw ApiError.notFound('Retard introuvable');
    return retard;
  },
};
