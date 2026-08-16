import { BaseRepository } from './BaseRepository.js';
import { Contribution } from '../models/Contribution.model.js';

class ContributionRepository extends BaseRepository {
  constructor() {
    super(Contribution);
  }

  findByCotisation(cotisationId) {
    return this.find({ cotisation: cotisationId }, { sort: { datePaiement: 1 } });
  }

  sumByCotisation(cotisationId) {
    return this.model.aggregate([
      { $match: { cotisation: cotisationId } },
      { $group: { _id: '$cotisation', total: { $sum: '$montant' } } },
    ]);
  }
}

export const contributionRepository = new ContributionRepository();
