import { Router, Request, Response } from 'express';
import { query } from '../../db';
import { signAdminToken } from '../../middleware/auth';

const router = Router();

router.post('/login', async (req: Request, res: Response) => {
  try {
    const { email, password } = req.body;
    if (!email || !password) {
      res.status(400).json({ error: 'Email and password required' });
      return;
    }

    const result = await query('SELECT id, email, password_hash FROM admins WHERE email = $1', [email]);
    if (result.rows.length === 0) {
      res.status(401).json({ error: 'Invalid credentials' });
      return;
    }

    const admin = result.rows[0];
    if (password !== admin.password_hash) {
      res.status(401).json({ error: 'Invalid credentials' });
      return;
    }

    const token = signAdminToken({ adminId: admin.id, email: admin.email });
    res.json({ token, admin: { id: admin.id, email: admin.email } });
  } catch (err) {
    console.error('Login error:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

export default router;
