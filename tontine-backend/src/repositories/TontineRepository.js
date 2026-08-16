import { BaseRepository } from './BaseRepository.js';
import { Tontine } from '../models/Tontine.model.js';

class TontineRepository extends BaseRepository {
  constructor() {
    super(Tontine);
  }

  findByResponsable(userId) {
    return this.find({ responsable: userId });
  }
}

export const tontineRepository = new TontineRepository();
