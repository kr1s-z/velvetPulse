import { Router, Request, Response } from 'express';
import { query } from '../../db';

const router = Router();

router.get('/', async (req: Request, res: Response) => {
  try {
    const { page = '1', limit = '20', brand, category, search } = req.query;
    const offset = (Number(page) - 1) * Number(limit);
    const params: unknown[] = [];
    const conditions: string[] = [];

    if (brand) {
      params.push(brand);
      conditions.push(`p.brand = $${params.length}`);
    }
    if (category) {
      params.push(category);
      conditions.push(`p.category = $${params.length}`);
    }
    if (search) {
      params.push(`%${search}%`);
      conditions.push(`(p.name ILIKE $${params.length} OR p.brand ILIKE $${params.length})`);
    }

    const where = conditions.length ? ' WHERE ' + conditions.join(' AND ') : '';

    const countResult = await query(`SELECT COUNT(*) FROM products p${where}`, params);
    const total = parseInt(countResult.rows[0].count);

    params.push(Number(limit), offset);
    const result = await query(
      `SELECT p.* FROM products p${where} ORDER BY p.brand, p.name LIMIT $${params.length - 1} OFFSET $${params.length}`,
      params,
    );

    const brandsResult = await query('SELECT DISTINCT brand FROM products ORDER BY brand');
    const categoriesResult = await query('SELECT DISTINCT category FROM products ORDER BY category');

    res.json({
      products: result.rows,
      total,
      page: Number(page),
      limit: Number(limit),
      brands: brandsResult.rows.map(r => r.brand),
      categories: categoriesResult.rows.map(r => r.category),
    });
  } catch (err) {
    console.error('Error fetching products:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

export default router;
