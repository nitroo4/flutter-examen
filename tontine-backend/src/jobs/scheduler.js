import cron from 'node-cron';
import { checkRetards } from './retardChecker.job.js';
import { logger } from '../utils/logger.js';

/**
 * Démarre les tâches planifiées de l'application.
 * Ici : vérification quotidienne des retards de cotisation, à 01h00.
 */
export const startScheduledJobs = () => {
  cron.schedule('0 1 * * *', async () => {
    try {
      await checkRetards();
    } catch (err) {
      logger.error(`[job:retardChecker] Échec : ${err.message}`);
    }
  });

  logger.info('Jobs planifiés démarrés (retardChecker : tous les jours à 01h00)');
};
