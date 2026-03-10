import { Router, Request, Response } from 'express';

const router = Router();
const CLASSIFIER_URL = process.env.CLASSIFIER_URL || 'http://localhost:8000';

router.get('/users/:id', async (req: Request, res: Response) => {
  try {
    const response = await fetch(`${CLASSIFIER_URL}/predict/user/${req.params.id}`);
    if (!response.ok) {
      res.status(response.status).json({ error: 'Classifier service error' });
      return;
    }
    const data = await response.json();
    res.json(data);
  } catch (err) {
    console.error('Error fetching prediction:', err);
    res.status(503).json({ error: 'Classifier service unavailable' });
  }
});

router.get('/users/:id/products', async (req: Request, res: Response) => {
  try {
    const n = req.query.n || '10';
    const response = await fetch(`${CLASSIFIER_URL}/recommend/${req.params.id}?n=${n}`);
    if (!response.ok) {
      res.status(response.status).json({ error: 'Classifier service error' });
      return;
    }
    const data = await response.json();
    res.json(data);
  } catch (err) {
    console.error('Error fetching product predictions:', err);
    res.status(503).json({ error: 'Classifier service unavailable' });
  }
});

router.get('/campaign/:id/summary', async (req: Request, res: Response) => {
  try {
    const response = await fetch(`${CLASSIFIER_URL}/predict/campaign/${req.params.id}/summary`);
    if (!response.ok) {
      res.status(response.status).json({ error: 'Classifier service error' });
      return;
    }
    const data = await response.json();
    res.json(data);
  } catch (err) {
    console.error('Error fetching campaign predictions:', err);
    res.status(503).json({ error: 'Classifier service unavailable' });
  }
});

export default router;
