import { Router, Request, Response } from 'express';
import { query } from '../../db';

const router = Router();

router.get('/', async (req: Request, res: Response) => {
  try {
    const { page = '1', limit = '20', locale, search } = req.query;
    const offset = (Number(page) - 1) * Number(limit);
    const params: unknown[] = [];
    let where = '';

    if (locale) {
      params.push(locale);
      where += ` WHERE u.locale = $${params.length}`;
    }
    if (search) {
      params.push(`%${search}%`);
      const clause = `(u.first_name ILIKE $${params.length} OR u.last_name ILIKE $${params.length} OR u.email ILIKE $${params.length})`;
      where += where ? ` AND ${clause}` : ` WHERE ${clause}`;
    }

    const countResult = await query(`SELECT COUNT(*) FROM users u${where}`, params);
    const total = parseInt(countResult.rows[0].count);

    params.push(Number(limit), offset);
    const result = await query(
      `SELECT u.*, 
              (SELECT COUNT(*) FROM orders o WHERE o.user_id = u.id) as order_count,
              (SELECT COALESCE(SUM(o.total_amount), 0) FROM orders o WHERE o.user_id = u.id) as total_spent
       FROM users u${where}
       ORDER BY u.created_at DESC
       LIMIT $${params.length - 1} OFFSET $${params.length}`,
      params,
    );

    res.json({ users: result.rows, total, page: Number(page), limit: Number(limit) });
  } catch (err) {
    console.error('Error fetching users:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

router.get('/:id', async (req: Request, res: Response) => {
  try {
    const result = await query(
      `SELECT u.*, 
              (SELECT COUNT(*) FROM orders o WHERE o.user_id = u.id) as order_count,
              (SELECT COALESCE(SUM(o.total_amount), 0) FROM orders o WHERE o.user_id = u.id) as total_spent
       FROM users u WHERE u.id = $1`,
      [req.params.id],
    );
    if (result.rows.length === 0) {
      res.status(404).json({ error: 'User not found' });
      return;
    }
    res.json(result.rows[0]);
  } catch (err) {
    console.error('Error fetching user:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

router.get('/:id/orders', async (req: Request, res: Response) => {
  try {
    const ordersResult = await query(
      `SELECT o.* FROM orders o WHERE o.user_id = $1 ORDER BY o.ordered_at DESC`,
      [req.params.id],
    );

    const orders = [];
    for (const order of ordersResult.rows) {
      const itemsResult = await query(
        `SELECT oi.*, p.name as product_name, p.brand, p.category, p.image_url
         FROM order_items oi
         JOIN products p ON p.id = oi.product_id
         WHERE oi.order_id = $1`,
        [order.id],
      );
      orders.push({ ...order, items: itemsResult.rows });
    }

    res.json({ orders });
  } catch (err) {
    console.error('Error fetching user orders:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

router.get('/:id/answers', async (req: Request, res: Response) => {
  try {
    const result = await query(
      `SELECT a.*, q.label as question_label, q.question_type,
              c.title as campaign_title,
              qo.label as option_label, qo.value as option_value
       FROM answers a
       JOIN questions q ON q.id = a.question_id
       JOIN campaigns c ON c.id = a.campaign_id
       LEFT JOIN question_options qo ON qo.id = a.question_option_id
       WHERE a.user_id = $1
       ORDER BY a.submitted_at DESC`,
      [req.params.id],
    );
    res.json({ answers: result.rows });
  } catch (err) {
    console.error('Error fetching user answers:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

export default router;
