import { Router } from 'express';
import { listHistorique } from '../controllers/historique.controller.js';
import { protect } from '../middlewares/auth.middleware.js';

const router = Router();

router.use(protect);

router.get('/:tontineId', listHistorique);

export default router;
