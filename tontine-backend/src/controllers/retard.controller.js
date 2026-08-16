import { retardService } from '../services/retard.service.js';
import { asyncHandler } from '../utils/asyncHandler.js';
import { ApiResponse } from '../utils/ApiResponse.js';

export const listRetardsByTontine = asyncHandler(async (req, res) => {
  const retards = await retardService.listByTontine(req.params.tontineId, { populate: ['membre'] });
  new ApiResponse(200, retards).send(res);
});

export const listRetardsByMembre = asyncHandler(async (req, res) => {
  const retards = await retardService.listByMembre(req.params.membreId);
  new ApiResponse(200, retards).send(res);
});

export const getRetard = asyncHandler(async (req, res) => {
  const retard = await retardService.getById(req.params.id);
  new ApiResponse(200, retard).send(res);
});
