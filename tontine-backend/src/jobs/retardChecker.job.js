import { cotisationRepository } from '../repositories/CotisationRepository.js';
import { retardRepository } from '../repositories/RetardRepository.js';
import { contributionRepository } from '../repositories/ContributionRepository.js';
import { historiqueRepository } from '../repositories/HistoriqueRepository.js';
import { logger } from '../utils/logger.js';

/**
 * Parcourt les cotisations dont l'échéance est dépassée et non payées,
 * crée ou met à jour un enregistrement Retard correspondant.
 */
export const checkRetards = async () => {
  const now = new Date();
  const cotisationsEnRetard = await cotisationRepository.findEnRetard(now);

  for (const cotisation of cotisationsEnRetard) {
    const [{ total } = { total: 0 }] = await contributionRepository.sumByCotisation(cotisation._id);
    const montantRestant = Math.max(cotisation.montantDu - total, 0);
    const joursRetard = Math.floor((now - cotisation.dateEcheance) / (1000 * 60 * 60 * 24));

    if (cotisation.statut !== 'en_retard') {
      await cotisationRepository.updateById(cotisation._id, { statut: 'en_retard' });
    }

    const retardExistant = await retardRepository.findByCotisation(cotisation._id);

    if (retardExistant) {
      await retardRepository.updateById(retardExistant._id, { montantRestant, joursRetard });
    } else {
      await retardRepository.create({
        tontine: cotisation.tontine,
        membre: cotisation.membre,
        cotisation: cotisation._id,
        montantRestant,
        joursRetard,
      });

      await historiqueRepository.create({
        tontine: cotisation.tontine,
        type: 'retard_detecte',
        description: `Retard détecté sur une cotisation (${joursRetard} j)`,
        metadata: { cotisationId: cotisation._id },
      });
    }
  }

  logger.info(`[job:retardChecker] ${cotisationsEnRetard.length} cotisation(s) en retard vérifiée(s)`);
};
