import { contributionRepository } from '../repositories/ContributionRepository.js';
import { cotisationRepository } from '../repositories/CotisationRepository.js';
import { retardRepository } from '../repositories/RetardRepository.js';
import { historiqueRepository } from '../repositories/HistoriqueRepository.js';
import { ApiError } from '../utils/ApiError.js';

export const contributionService = {
  /**
   * Enregistre un paiement, met à jour le statut de la cotisation
   * (payee / partielle) et régularise un éventuel retard ouvert.
   */
  async enregistrer(data, actorId) {
    const cotisation = await cotisationRepository.findById(data.cotisation);
    if (!cotisation) throw ApiError.notFound('Cotisation introuvable');
    if (cotisation.statut === 'payee') throw ApiError.conflict('Cette cotisation est déjà soldée');

    const contribution = await contributionRepository.create({
      ...data,
      tontine: cotisation.tontine,
      membre: cotisation.membre,
      enregistrePar: actorId,
    });

    const [{ total } = { total: 0 }] = await contributionRepository.sumByCotisation(cotisation._id);
    const nouveauStatut = total >= cotisation.montantDu ? 'payee' : 'partielle';
    await cotisationRepository.updateById(cotisation._id, { statut: nouveauStatut });

    if (nouveauStatut === 'payee') {
      const retard = await retardRepository.findByCotisation(cotisation._id);
      if (retard && retard.statut === 'ouvert') {
        await retardRepository.updateById(retard._id, {
          statut: 'regularise',
          dateRegularisation: new Date(),
          montantRestant: 0,
        });
        await historiqueRepository.create({
          tontine: cotisation.tontine,
          type: 'retard_regularise',
          description: 'Retard régularisé suite à un paiement',
          acteur: actorId,
          metadata: { cotisationId: cotisation._id },
        });
      }
    }

    await historiqueRepository.create({
      tontine: cotisation.tontine,
      type: 'contribution_enregistree',
      description: `Paiement de ${data.montant} enregistré`,
      acteur: actorId,
      metadata: { cotisationId: cotisation._id, contributionId: contribution._id },
    });

    return contribution;
  },

  listByCotisation(cotisationId) {
    return contributionRepository.findByCotisation(cotisationId);
  },
};
