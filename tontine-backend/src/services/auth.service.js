import jwt from 'jsonwebtoken';
import { userRepository } from '../repositories/UserRepository.js';
import { ApiError } from '../utils/ApiError.js';
import { env } from '../config/env.js';

const generateToken = (user) =>
  jwt.sign({ id: user._id, role: user.role }, env.jwtSecret, { expiresIn: env.jwtExpiresIn });

export const authService = {
  async register({ nom, prenom, email, telephone, password, role }) {
    const existing = await userRepository.findOne({ email });
    if (existing) throw ApiError.conflict('Un compte existe déjà avec cet email');

    const user = await userRepository.create({ nom, prenom, email, telephone, password, role });
    const token = generateToken(user);
    return { user: user.toSafeObject(), token };
  },

  async login({ email, password }) {
    const user = await userRepository.findByEmailWithPassword(email);
    if (!user) throw ApiError.unauthorized('Identifiants invalides');

    const match = await user.comparePassword(password);
    if (!match) throw ApiError.unauthorized('Identifiants invalides');
    if (!user.actif) throw ApiError.forbidden('Compte désactivé');

    const token = generateToken(user);
    return { user: user.toSafeObject(), token };
  },
};
