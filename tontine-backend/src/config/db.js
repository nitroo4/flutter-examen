import mongoose from 'mongoose';
import { env } from './env.js';
import { logger } from '../utils/logger.js';

export const connectDB = async () => {
  try {
    mongoose.set('strictQuery', true);
    const conn = await mongoose.connect(env.mongoUri);
    logger.info(`MongoDB connecté : ${conn.connection.host}`);
  } catch (error) {
    logger.error(`Erreur de connexion MongoDB : ${error.message}`);
    process.exit(1);
  }
};
