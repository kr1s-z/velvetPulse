import { Router, Request, Response } from 'express';
import { UserTokenPayload } from '../../middleware/auth';

const router = Router();
const CLASSIFIER_URL = process.env.CLASSIFIER_URL || 'http://localhost:8000';

router.get('/', async (req: Request, res: Response) => {
  try {
    const { userId } = (req as any).user as UserTokenPayload;
    const response = await fetch(`${CLASSIFIER_URL}/recommend/${userId}`);

    if (!response.ok) {
      res.status(response.status).json({ error: 'Recommendation service error' });
      return;
    }

    const data = await response.json();
    res.json(data);
  } catch (err) {
    console.error('Error fetching recommendations:', err);
    res.status(503).json({ error: 'Recommendation service unavailable' });
  }
});

export default router;
