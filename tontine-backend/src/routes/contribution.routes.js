import { Router } from 'express';
import {
  createContribution,
  listContributionsByCotisation,
} from '../controllers/contribution.controller.js';
import { protect } from '../middlewares/auth.middleware.js';

const router = Router();

router.use(protect);

router.post('/', createContribution);
router.get('/cotisation/:cotisationId', listContributionsByCotisation);

export default router;
