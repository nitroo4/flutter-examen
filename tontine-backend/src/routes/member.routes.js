import { Router } from 'express';
import {
  createMember,
  getMember,
  listMembers,
  updateMember,
  deleteMember,
} from '../controllers/member.controller.js';
import { protect } from '../middlewares/auth.middleware.js';

const router = Router();

router.use(protect);

router.post('/', createMember);
router.get('/tontine/:tontineId', listMembers);
router.route('/:id').get(getMember).put(updateMember).delete(deleteMember);

export default router;
