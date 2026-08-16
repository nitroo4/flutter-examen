import { Router } from 'express';
import {
  createTontine,
  getTontine,
  listTontines,
  updateTontine,
  deleteTontine,
} from '../controllers/tontine.controller.js';
import { protect, authorize } from '../middlewares/auth.middleware.js';

const router = Router();

router.use(protect);

router.route('/')
  .post(authorize('admin', 'gestionnaire'), createTontine)
  .get(listTontines);

router.route('/:id')
  .get(getTontine)
  .put(authorize('admin', 'gestionnaire'), updateTontine)
  .delete(authorize('admin', 'gestionnaire'), deleteTontine);

export default router;
