import { tontineService } from '../services/tontine.service.js';
import { asyncHandler } from '../utils/asyncHandler.js';
import { ApiResponse } from '../utils/ApiResponse.js';

export const createTontine = asyncHandler(async (req, res) => {
  const tontine = await tontineService.create({ ...req.body, responsable: req.user._id });
  new ApiResponse(201, tontine, 'Tontine créée').send(res);
});

export const getTontine = asyncHandler(async (req, res) => {
  const tontine = await tontineService.getById(req.params.id);
  new ApiResponse(200, tontine).send(res);
});

export const listTontines = asyncHandler(async (req, res) => {
  const tontines = await tontineService.listByResponsable(req.user._id);
  new ApiResponse(200, tontines).send(res);
});

export const updateTontine = asyncHandler(async (req, res) => {
  const tontine = await tontineService.update(req.params.id, req.body);
  new ApiResponse(200, tontine, 'Tontine mise à jour').send(res);
});

export const deleteTontine = asyncHandler(async (req, res) => {
  await tontineService.remove(req.params.id);
  new ApiResponse(200, null, 'Tontine supprimée').send(res);
});
