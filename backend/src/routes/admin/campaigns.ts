import { Router, Request, Response } from 'express';
import { query } from '../../db';
import { signUserToken } from '../../middleware/auth';

const router = Router();

router.get('/', async (req: Request, res: Response) => {
  try {
    const { page = '1', limit = '20', status } = req.query;
    const offset = (Number(page) - 1) * Number(limit);
    const params: unknown[] = [];
    let where = '';

    if (status) {
      params.push(status);
      where = ` WHERE c.status = $${params.length}`;
    }

    const countResult = await query(`SELECT COUNT(*) FROM campaigns c${where}`, params);
    const total = parseInt(countResult.rows[0].count);

    params.push(Number(limit), offset);
    const result = await query(
      `SELECT c.*,
              (SELECT COUNT(*) FROM campaign_questions cq WHERE cq.campaign_id = c.id) as question_count,
              (SELECT COUNT(DISTINCT a.user_id) FROM answers a WHERE a.campaign_id = c.id) as response_count
       FROM campaigns c${where}
       ORDER BY c.created_at DESC
       LIMIT $${params.length - 1} OFFSET $${params.length}`,
      params,
    );

    res.json({ campaigns: result.rows, total, page: Number(page), limit: Number(limit) });
  } catch (err) {
    console.error('Error fetching campaigns:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

router.post('/', async (req: Request, res: Response) => {
  try {
    const { title, description, status = 'draft', starts_at, ends_at, question_ids } = req.body;
    if (!title) {
      res.status(400).json({ error: 'Title is required' });
      return;
    }

    const result = await query(
      `INSERT INTO campaigns (title, description, status, starts_at, ends_at)
       VALUES ($1, $2, $3, $4, $5) RETURNING *`,
      [title, description, status, starts_at, ends_at],
    );

    const campaign = result.rows[0];

    if (question_ids?.length) {
      for (let i = 0; i < question_ids.length; i++) {
        await query(
          `INSERT INTO campaign_questions (campaign_id, question_id, position, is_required)
           VALUES ($1, $2, $3, true)`,
          [campaign.id, question_ids[i], i + 1],
        );
      }
    }

    res.status(201).json(campaign);
  } catch (err) {
    console.error('Error creating campaign:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

router.get('/:id', async (req: Request, res: Response) => {
  try {
    const campResult = await query('SELECT * FROM campaigns WHERE id = $1', [req.params.id]);
    if (campResult.rows.length === 0) {
      res.status(404).json({ error: 'Campaign not found' });
      return;
    }

    const questionsResult = await query(
      `SELECT cq.position, cq.is_required, q.*
       FROM campaign_questions cq
       JOIN questions q ON q.id = cq.question_id
       WHERE cq.campaign_id = $1
       ORDER BY cq.position`,
      [req.params.id],
    );

    const questions = [];
    for (const q of questionsResult.rows) {
      const optsResult = await query(
        'SELECT * FROM question_options WHERE question_id = $1 ORDER BY display_order',
        [q.id],
      );
      questions.push({ ...q, options: optsResult.rows });
    }

    res.json({ ...campResult.rows[0], questions });
  } catch (err) {
    console.error('Error fetching campaign:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

router.put('/:id', async (req: Request, res: Response) => {
  try {
    const { title, description, status, starts_at, ends_at } = req.body;
    const result = await query(
      `UPDATE campaigns SET title = COALESCE($1, title), description = COALESCE($2, description),
       status = COALESCE($3, status), starts_at = COALESCE($4, starts_at), ends_at = COALESCE($5, ends_at)
       WHERE id = $6 RETURNING *`,
      [title, description, status, starts_at, ends_at, req.params.id],
    );
    if (result.rows.length === 0) {
      res.status(404).json({ error: 'Campaign not found' });
      return;
    }
    res.json(result.rows[0]);
  } catch (err) {
    console.error('Error updating campaign:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

router.get('/:id/responses', async (req: Request, res: Response) => {
  try {
    const { page = '1', limit = '20' } = req.query;
    const offset = (Number(page) - 1) * Number(limit);

    const usersResult = await query(
      `SELECT DISTINCT a.user_id, u.first_name, u.last_name, u.email, u.locale,
              MIN(a.submitted_at) as first_response, MAX(a.submitted_at) as last_response
       FROM answers a
       JOIN users u ON u.id = a.user_id
       WHERE a.campaign_id = $1
       GROUP BY a.user_id, u.first_name, u.last_name, u.email, u.locale
       ORDER BY last_response DESC
       LIMIT $2 OFFSET $3`,
      [req.params.id, Number(limit), offset],
    );

    const countResult = await query(
      'SELECT COUNT(DISTINCT user_id) FROM answers WHERE campaign_id = $1',
      [req.params.id],
    );

    res.json({
      respondents: usersResult.rows,
      total: parseInt(countResult.rows[0].count),
      page: Number(page),
      limit: Number(limit),
    });
  } catch (err) {
    console.error('Error fetching responses:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

router.post('/:id/generate-tokens', async (req: Request, res: Response) => {
  try {
    const { user_ids, locale } = req.body;
    let userQuery = 'SELECT id, locale FROM users';
    const params: unknown[] = [];

    if (user_ids?.length) {
      params.push(user_ids);
      userQuery += ` WHERE id = ANY($${params.length})`;
    } else if (locale) {
      params.push(locale);
      userQuery += ` WHERE locale = $${params.length}`;
    }

    const usersResult = await query(userQuery, params);
    const tokens: { userId: string; token: string }[] = [];

    const campaignId = req.params.id as string;
    for (const user of usersResult.rows) {
      const token = signUserToken({
        userId: user.id,
        campaignId,
        locale: user.locale,
      });

      await query(
        `INSERT INTO feedback_tokens (user_id, campaign_id, token, expires_at)
         VALUES ($1, $2, $3, NOW() + INTERVAL '30 days')
         ON CONFLICT DO NOTHING`,
        [user.id, campaignId, token],
      );

      tokens.push({ userId: user.id, token });
    }

    res.json({ generated: tokens.length, tokens });
  } catch (err) {
    console.error('Error generating tokens:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

export default router;
