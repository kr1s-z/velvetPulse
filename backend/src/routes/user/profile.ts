import { Router, Request, Response } from 'express';
import { query } from '../../db';
import { UserTokenPayload } from '../../middleware/auth';

const router = Router();

router.get('/', async (req: Request, res: Response) => {
  try {
    const { userId } = (req as any).user as UserTokenPayload;
    const result = await query(
      'SELECT id, first_name, last_name, email, locale FROM users WHERE id = $1',
      [userId],
    );
    if (result.rows.length === 0) {
      res.status(404).json({ error: 'User not found' });
      return;
    }
    res.json(result.rows[0]);
  } catch (err) {
    console.error('Error fetching profile:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

export default router;
