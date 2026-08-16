import { logger } from '../utils/logger.js';
import { ApiError } from '../utils/ApiError.js';

export const notFoundHandler = (req, res, next) => {
  next(ApiError.notFound(`Route non trouvée : ${req.originalUrl}`));
};

// eslint-disable-next-line no-unused-vars
export const errorHandler = (err, req, res, next) => {
  let { statusCode, message } = err;

  if (err.name === 'ValidationError') {
    statusCode = 400;
    message = Object.values(err.errors).map((e) => e.message).join(', ');
  }
  if (err.name === 'CastError') {
    statusCode = 400;
    message = `Identifiant invalide : ${err.value}`;
  }
  if (err.code === 11000) {
    statusCode = 409;
    message = 'Doublon détecté sur un champ unique';
  }

  statusCode = statusCode || 500;
  message = message || 'Erreur interne du serveur';

  if (statusCode >= 500) logger.error(err.stack || err.message);

  res.status(statusCode).json({
    success: false,
    statusCode,
    message,
    ...(err.details ? { details: err.details } : {}),
  });
};
