import app from './src/app.js';
import { env } from './src/config/env.js';
import { connectDB } from './src/config/db.js';
import { startScheduledJobs } from './src/jobs/scheduler.js';
import { logger } from './src/utils/logger.js';

const start = async () => {
  await connectDB();
  startScheduledJobs();

  app.listen(env.port, () => {
    logger.info(`Serveur démarré sur le port ${env.port} (${env.nodeEnv})`);
  });
};

start().catch((err) => {
  logger.error(`Échec du démarrage : ${err.message}`);
  process.exit(1);
});
