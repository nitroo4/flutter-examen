import { BaseRepository } from './BaseRepository.js';
import { Calendrier } from '../models/Calendrier.model.js';

class CalendrierRepository extends BaseRepository {
  constructor() {
    super(Calendrier);
  }

  findByTontine(tontineId) {
    return this.find({ tontine: tontineId }, { sort: { numeroSeance: 1 } });
  }

  findProchaine(tontineId) {
    return this.model
      .findOne({ tontine: tontineId, statut: { $ne: 'terminee' } })
      .sort({ dateSeance: 1 });
  }
}

export const calendrierRepository = new CalendrierRepository();
