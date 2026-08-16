import { Router } from 'express';
import authRoutes from './auth.routes.js';
import tontineRoutes from './tontine.routes.js';
import memberRoutes from './member.routes.js';
import calendrierRoutes from './calendrier.routes.js';
import cotisationRoutes from './cotisation.routes.js';
import contributionRoutes from './contribution.routes.js';
import retardRoutes from './retard.routes.js';
import historiqueRoutes from './historique.routes.js';

const router = Router();

router.use('/auth', authRoutes);
router.use('/tontines', tontineRoutes);
router.use('/membres', memberRoutes);
router.use('/calendrier', calendrierRoutes);
router.use('/cotisations', cotisationRoutes);
router.use('/contributions', contributionRoutes);
router.use('/retards', retardRoutes);
router.use('/historique', historiqueRoutes);

export default router;
