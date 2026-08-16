import { Router } from 'express';
import {
  getCotisation,
  listCotisationsByTontine,
  listCotisationsByMembre,
} from '../controllers/cotisation.controller.js';
import { protect } from '../middlewares/auth.middleware.js';

const router = Router();

router.use(protect);

router.get('/tontine/:tontineId', listCotisationsByTontine);
router.get('/membre/:membreId', listCotisationsByMembre);
router.get('/:id', getCotisation);

export default router;
