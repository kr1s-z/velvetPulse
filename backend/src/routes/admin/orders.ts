import { Router, Request, Response } from 'express';
import { query } from '../../db';

const router = Router();

router.get('/', async (req: Request, res: Response) => {
  try {
    const { page = '1', limit = '20', status, search } = req.query;
    const offset = (Number(page) - 1) * Number(limit);
    const params: unknown[] = [];
    let where = '';

    if (status) {
      params.push(status);
      where += ` WHERE o.status = $${params.length}`;
    }
    if (search) {
      params.push(`%${search}%`);
      const clause = `(u.first_name ILIKE $${params.length} OR u.last_name ILIKE $${params.length} OR u.email ILIKE $${params.length})`;
      where += where ? ` AND ${clause}` : ` WHERE ${clause}`;
    }

    const countResult = await query(
      `SELECT COUNT(*) FROM orders o JOIN users u ON u.id = o.user_id${where}`,
      params,
    );
    const total = parseInt(countResult.rows[0].count);

    params.push(Number(limit), offset);
    const result = await query(
      `SELECT o.*, u.first_name, u.last_name, u.email
       FROM orders o
       JOIN users u ON u.id = o.user_id${where}
       ORDER BY o.ordered_at DESC
       LIMIT $${params.length - 1} OFFSET $${params.length}`,
      params,
    );

    res.json({ orders: result.rows, total, page: Number(page), limit: Number(limit) });
  } catch (err) {
    console.error('Error fetching orders:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

router.get('/:id', async (req: Request, res: Response) => {
  try {
    const orderResult = await query(
      `SELECT o.*, u.first_name, u.last_name, u.email
       FROM orders o JOIN users u ON u.id = o.user_id
       WHERE o.id = $1`,
      [req.params.id],
    );
    if (orderResult.rows.length === 0) {
      res.status(404).json({ error: 'Order not found' });
      return;
    }

    const itemsResult = await query(
      `SELECT oi.*, p.name as product_name, p.brand, p.category, p.price as catalog_price, p.image_url, p.description
       FROM order_items oi
       JOIN products p ON p.id = oi.product_id
       WHERE oi.order_id = $1`,
      [req.params.id],
    );

    res.json({ ...orderResult.rows[0], items: itemsResult.rows });
  } catch (err) {
    console.error('Error fetching order:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

export default router;
