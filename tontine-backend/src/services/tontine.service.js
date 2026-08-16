import { tontineRepository } from '../repositories/TontineRepository.js';
import { ApiError } from '../utils/ApiError.js';

export const tontineService = {
  create(data) {
    return tontineRepository.create(data);
  },

  async getById(id) {
    const tontine = await tontineRepository.findById(id, ['responsable']);
    if (!tontine) throw ApiError.notFound('Tontine introuvable');
    return tontine;
  },

  listByResponsable(userId) {
    return tontineRepository.findByResponsable(userId);
  },

  async update(id, data) {
    const tontine = await tontineRepository.updateById(id, data);
    if (!tontine) throw ApiError.notFound('Tontine introuvable');
    return tontine;
  },

  async remove(id) {
    const tontine = await tontineRepository.deleteById(id);
    if (!tontine) throw ApiError.notFound('Tontine introuvable');
    return tontine;
  },
};
