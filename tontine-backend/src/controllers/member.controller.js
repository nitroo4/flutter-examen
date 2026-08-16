import { memberService } from '../services/member.service.js';
import { asyncHandler } from '../utils/asyncHandler.js';
import { ApiResponse } from '../utils/ApiResponse.js';

export const createMember = asyncHandler(async (req, res) => {
  const member = await memberService.create(req.body, req.user._id);
  new ApiResponse(201, member, 'Membre ajouté').send(res);
});

export const getMember = asyncHandler(async (req, res) => {
  const member = await memberService.getById(req.params.id);
  new ApiResponse(200, member).send(res);
});

export const listMembers = asyncHandler(async (req, res) => {
  const members = await memberService.listByTontine(req.params.tontineId);
  new ApiResponse(200, members).send(res);
});

export const updateMember = asyncHandler(async (req, res) => {
  const member = await memberService.update(req.params.id, req.body, req.user._id);
  new ApiResponse(200, member, 'Membre mis à jour').send(res);
});

export const deleteMember = asyncHandler(async (req, res) => {
  await memberService.remove(req.params.id);
  new ApiResponse(200, null, 'Membre supprimé').send(res);
});
