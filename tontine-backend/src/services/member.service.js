import { memberRepository } from '../repositories/MemberRepository.js';
import { historiqueRepository } from '../repositories/HistoriqueRepository.js';
import { ApiError } from '../utils/ApiError.js';

export const memberService = {
  async create(data, actorId) {
    const existing = await memberRepository.findByTelephoneInTontine(data.tontine, data.telephone);
    if (existing) throw ApiError.conflict('Un membre avec ce téléphone existe déjà dans cette tontine');

    const member = await memberRepository.create(data);

    await historiqueRepository.create({
      tontine: data.tontine,
      type: 'membre_ajoute',
      description: `Membre ${member.nom} ${member.prenom || ''} ajouté`.trim(),
      acteur: actorId,
      metadata: { membreId: member._id },
    });

    return member;
  },

  async getById(id) {
    const member = await memberRepository.findById(id, ['tontine']);
    if (!member) throw ApiError.notFound('Membre introuvable');
    return member;
  },

  listByTontine(tontineId, options) {
    return memberRepository.findByTontine(tontineId, options);
  },

  async update(id, data, actorId) {
    const member = await memberRepository.updateById(id, data);
    if (!member) throw ApiError.notFound('Membre introuvable');

    await historiqueRepository.create({
      tontine: member.tontine,
      type: 'membre_modifie',
      description: `Membre ${member.nom} modifié`,
      acteur: actorId,
      metadata: { membreId: member._id, changes: data },
    });

    return member;
  },

  async remove(id) {
    const member = await memberRepository.deleteById(id);
    if (!member) throw ApiError.notFound('Membre introuvable');
    return member;
  },
};
