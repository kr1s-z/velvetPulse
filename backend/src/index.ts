import express from 'express';
import cors from 'cors';
import rateLimit from 'express-rate-limit';
import dotenv from 'dotenv';
import { adminAuth, userAuth } from './middleware/auth';
import { errorHandler } from './middleware/errorHandler';
import adminAuthRoutes from './routes/admin/auth';
import adminUsersRoutes from './routes/admin/users';
import adminOrdersRoutes from './routes/admin/orders';
import adminProductsRoutes from './routes/admin/products';
import adminCampaignsRoutes from './routes/admin/campaigns';
import adminPredictionsRoutes from './routes/admin/predictions';
import userFeedbackRoutes from './routes/user/feedback';
import userRecommendationsRoutes from './routes/user/recommendations';
import userProfileRoutes from './routes/user/profile';

dotenv.config();

const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());

const submitLimiter = rateLimit({
  windowMs: 15 * 60 * 1000,
  max: 50,
  message: { error: 'Too many requests, please try again later' },
});

// Admin routes
app.use('/api/admin/auth', adminAuthRoutes);
app.use('/api/admin/users', adminAuth, adminUsersRoutes);
app.use('/api/admin/orders', adminAuth, adminOrdersRoutes);
app.use('/api/admin/products', adminAuth, adminProductsRoutes);
app.use('/api/admin/campaigns', adminAuth, adminCampaignsRoutes);
app.use('/api/admin/predictions', adminAuth, adminPredictionsRoutes);

// User routes
app.use('/api/user/feedback', userAuth, userFeedbackRoutes);
app.use('/api/user/recommendations', userAuth, userRecommendationsRoutes);
app.use('/api/user/profile', userAuth, userProfileRoutes);

// Rate limit on submission
app.use('/api/user/feedback', submitLimiter);

// Health check
app.get('/health', (_req, res) => res.json({ status: 'ok' }));

app.use(errorHandler);

async function start() {
  try {
    const { runMigrations } = await import('./migrate');
    console.log('Running database migrations...');
    await runMigrations();
  } catch (err) {
    console.error('Migration failed, starting server anyway:', err);
  }

  app.listen(PORT, () => {
    console.log(`VelvetPulse Backend running on port ${PORT}`);
  });
}

start();

export default app;
