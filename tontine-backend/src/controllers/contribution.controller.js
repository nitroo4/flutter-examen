import { contributionService } from '../services/contribution.service.js';
import { asyncHandler } from '../utils/asyncHandler.js';
import { ApiResponse } from '../utils/ApiResponse.js';

export const createContribution = asyncHandler(async (req, res) => {
  const contribution = await contributionService.enregistrer(req.body, req.user._id);
  new ApiResponse(201, contribution, 'Contribution enregistrée').send(res);
});

export const listContributionsByCotisation = asyncHandler(async (req, res) => {
  const contributions = await contributionService.listByCotisation(req.params.cotisationId);
  new ApiResponse(200, contributions).send(res);
});
