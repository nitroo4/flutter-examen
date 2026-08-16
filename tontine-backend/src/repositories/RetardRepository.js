import { BaseRepository } from './BaseRepository.js';
import { Retard } from '../models/Retard.model.js';

class RetardRepository extends BaseRepository {
  constructor() {
    super(Retard);
  }

  findByTontine(tontineId, options = {}) {
    return this.find({ tontine: tontineId }, options);
  }

  findOuvertsByMembre(membreId) {
    return this.find({ membre: membreId, statut: 'ouvert' });
  }

  findByCotisation(cotisationId) {
    return this.findOne({ cotisation: cotisationId });
  }
}

export const retardRepository = new RetardRepository();
