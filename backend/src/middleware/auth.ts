import { Request, Response, NextFunction } from 'express';
import jwt from 'jsonwebtoken';

const JWT_SECRET = process.env.JWT_SECRET || 'change-me-in-production';

export interface AdminPayload {
  adminId: string;
  email: string;
}

export interface UserTokenPayload {
  userId: string;
  campaignId: string;
  locale: string;
}

export function signAdminToken(payload: AdminPayload): string {
  return jwt.sign(payload, JWT_SECRET, { expiresIn: '24h' });
}

export function signUserToken(payload: UserTokenPayload): string {
  return jwt.sign(payload, JWT_SECRET, { expiresIn: '7d' });
}

export function verifyToken(token: string): AdminPayload | UserTokenPayload {
  return jwt.verify(token, JWT_SECRET) as AdminPayload | UserTokenPayload;
}

export function adminAuth(req: Request, res: Response, next: NextFunction): void {
  const header = req.headers.authorization;
  if (!header?.startsWith('Bearer ')) {
    res.status(401).json({ error: 'Missing authorization token' });
    return;
  }

  try {
    const payload = verifyToken(header.slice(7)) as AdminPayload;
    if (!payload.adminId) {
      res.status(403).json({ error: 'Invalid admin token' });
      return;
    }
    (req as any).admin = payload;
    next();
  } catch {
    res.status(401).json({ error: 'Invalid or expired token' });
  }
}

export function userAuth(req: Request, res: Response, next: NextFunction): void {
  const token = (req.query.token as string) || req.headers.authorization?.replace('Bearer ', '');
  if (!token) {
    res.status(401).json({ error: 'Missing feedback token' });
    return;
  }

  try {
    const payload = verifyToken(token) as UserTokenPayload;
    if (!payload.userId || !payload.campaignId) {
      res.status(403).json({ error: 'Invalid user token' });
      return;
    }
    (req as any).user = payload;
    next();
  } catch {
    res.status(401).json({ error: 'Invalid or expired token' });
  }
}
