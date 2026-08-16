import { BaseRepository } from './BaseRepository.js';
import { User } from '../models/User.model.js';

class UserRepository extends BaseRepository {
  constructor() {
    super(User);
  }

  findByEmailWithPassword(email) {
    return this.model.findOne({ email }).select('+password');
  }
}

export const userRepository = new UserRepository();
