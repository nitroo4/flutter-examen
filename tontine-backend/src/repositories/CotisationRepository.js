import { BaseRepository } from './BaseRepository.js';
import { Cotisation } from '../models/Cotisation.model.js';

class CotisationRepository extends BaseRepository {
  constructor() {
    super(Cotisation);
  }

  findByMembre(membreId, options = {}) {
    return this.find({ membre: membreId }, options);
  }

  findEnRetard(refDate = new Date()) {
    return this.find({
      statut: { $in: ['en_attente', 'partielle'] },
      dateEcheance: { $lt: refDate },
    });
  }
}

export const cotisationRepository = new CotisationRepository();
