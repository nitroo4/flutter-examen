import { authService } from '../services/auth.service.js';
import { asyncHandler } from '../utils/asyncHandler.js';
import { ApiResponse } from '../utils/ApiResponse.js';

export const register = asyncHandler(async (req, res) => {
  const result = await authService.register(req.body);
  new ApiResponse(201, result, 'Compte créé avec succès').send(res);
});

export const login = asyncHandler(async (req, res) => {
  const result = await authService.login(req.body);
  new ApiResponse(200, result, 'Connexion réussie').send(res);
});

export const me = asyncHandler(async (req, res) => {
  new ApiResponse(200, req.user.toSafeObject()).send(res);
});
