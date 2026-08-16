import { Router } from 'express';
import {
  listRetardsByTontine,
  listRetardsByMembre,
  getRetard,
} from '../controllers/retard.controller.js';
import { protect } from '../middlewares/auth.middleware.js';

const router = Router();

router.use(protect);

router.get('/tontine/:tontineId', listRetardsByTontine);
router.get('/membre/:membreId', listRetardsByMembre);
router.get('/:id', getRetard);

export default router;
