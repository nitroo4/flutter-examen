import { historiqueRepository } from '../repositories/HistoriqueRepository.js';
import { getPagination, buildPaginatedResult } from '../utils/pagination.js';

export const historiqueService = {
  async listByTontine(tontineId, query) {
    const { page, limit, skip } = getPagination(query);
    const [items, total] = await Promise.all([
      historiqueRepository.findByTontine(tontineId, { skip, limit }),
      historiqueRepository.count({ tontine: tontineId }),
    ]);
    return buildPaginatedResult(items, total, page, limit);
  },
};
