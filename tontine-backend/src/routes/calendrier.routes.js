import { Router } from 'express';
import {
  genererCalendrier,
  listCalendrier,
  getProchaineSeance,
} from '../controllers/calendrier.controller.js';
import { protect } from '../middlewares/auth.middleware.js';

const router = Router();

router.use(protect);

router.post('/:tontineId/generer', genererCalendrier);
router.get('/:tontineId', listCalendrier);
router.get('/:tontineId/prochaine', getProchaineSeance);

export default router;
