import { BaseRepository } from './BaseRepository.js';
import { Member } from '../models/Member.model.js';

class MemberRepository extends BaseRepository {
  constructor() {
    super(Member);
  }

  findByTontine(tontineId, options = {}) {
    return this.find({ tontine: tontineId }, options);
  }

  findByTelephoneInTontine(tontineId, telephone) {
    return this.findOne({ tontine: tontineId, telephone });
  }
}

export const memberRepository = new MemberRepository();
