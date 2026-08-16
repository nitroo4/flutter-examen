/**
 * Repository générique : encapsule tous les accès Mongoose bruts.
 * Les services ne doivent JAMAIS appeler un modèle Mongoose directement,
 * uniquement passer par un repository.
 */
export class BaseRepository {
  constructor(model) {
    this.model = model;
  }

  async create(data) {
    return this.model.create(data);
  }

  async findById(id, populate = []) {
    let query = this.model.findById(id);
    populate.forEach((p) => (query = query.populate(p)));
    return query.exec();
  }

  async findOne(filter, populate = []) {
    let query = this.model.findOne(filter);
    populate.forEach((p) => (query = query.populate(p)));
    return query.exec();
  }

  async find(filter = {}, { populate = [], sort = { createdAt: -1 }, skip, limit } = {}) {
    let query = this.model.find(filter).sort(sort);
    if (typeof skip === 'number') query = query.skip(skip);
    if (typeof limit === 'number') query = query.limit(limit);
    populate.forEach((p) => (query = query.populate(p)));
    return query.exec();
  }

  async count(filter = {}) {
    return this.model.countDocuments(filter);
  }

  async updateById(id, data) {
    return this.model.findByIdAndUpdate(id, data, { new: true, runValidators: true });
  }

  async deleteById(id) {
    return this.model.findByIdAndDelete(id);
  }
}
