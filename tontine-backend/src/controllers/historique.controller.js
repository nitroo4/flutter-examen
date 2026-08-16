import { historiqueService } from '../services/historique.service.js';
import { asyncHandler } from '../utils/asyncHandler.js';
import { ApiResponse } from '../utils/ApiResponse.js';

export const listHistorique = asyncHandler(async (req, res) => {
  const result = await historiqueService.listByTontine(req.params.tontineId, req.query);
  new ApiResponse(200, result).send(res);
});
