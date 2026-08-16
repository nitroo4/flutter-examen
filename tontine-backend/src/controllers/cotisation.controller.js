import { cotisationService } from '../services/cotisation.service.js';
import { asyncHandler } from '../utils/asyncHandler.js';
import { ApiResponse } from '../utils/ApiResponse.js';

export const getCotisation = asyncHandler(async (req, res) => {
  const cotisation = await cotisationService.getById(req.params.id);
  new ApiResponse(200, cotisation).send(res);
});

export const listCotisationsByTontine = asyncHandler(async (req, res) => {
  const cotisations = await cotisationService.listByTontine(req.params.tontineId, {
    populate: ['membre'],
  });
  new ApiResponse(200, cotisations).send(res);
});

export const listCotisationsByMembre = asyncHandler(async (req, res) => {
  const cotisations = await cotisationService.listByMembre(req.params.membreId);
  new ApiResponse(200, cotisations).send(res);
});
