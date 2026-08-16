import { BaseRepository } from './BaseRepository.js';
import { Historique } from '../models/Historique.model.js';

class HistoriqueRepository extends BaseRepository {
  constructor() {
    super(Historique);
  }

  findByTontine(tontineId, options = {}) {
    return this.find({ tontine: tontineId }, { sort: { createdAt: -1 }, ...options });
  }
}

export const historiqueRepository = new HistoriqueRepository();
