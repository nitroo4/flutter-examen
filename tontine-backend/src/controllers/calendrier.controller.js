import { calendrierService } from '../services/calendrier.service.js';
import { tontineService } from '../services/tontine.service.js';
import { asyncHandler } from '../utils/asyncHandler.js';
import { ApiResponse } from '../utils/ApiResponse.js';

export const genererCalendrier = asyncHandler(async (req, res) => {
  const tontine = await tontineService.getById(req.params.tontineId);
  const seances = await calendrierService.genererCalendrier(tontine, req.user._id);
  new ApiResponse(201, seances, 'Calendrier généré').send(res);
});

export const listCalendrier = asyncHandler(async (req, res) => {
  const seances = await calendrierService.listByTontine(req.params.tontineId);
  new ApiResponse(200, seances).send(res);
});

export const getProchaineSeance = asyncHandler(async (req, res) => {
  const seance = await calendrierService.prochaineSeance(req.params.tontineId);
  new ApiResponse(200, seance).send(res);
});
