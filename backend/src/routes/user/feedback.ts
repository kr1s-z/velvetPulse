import { Router, Request, Response } from 'express';
import { query } from '../../db';
import { UserTokenPayload } from '../../middleware/auth';

const router = Router();

router.get('/', async (req: Request, res: Response) => {
  try {
    const { userId, campaignId, locale } = (req as any).user as UserTokenPayload;

    const campResult = await query('SELECT * FROM campaigns WHERE id = $1', [campaignId]);
    if (campResult.rows.length === 0) {
      res.status(404).json({ error: 'Campaign not found' });
      return;
    }

    const campaign = campResult.rows[0];

    const existingAnswer = await query(
      'SELECT COUNT(*) FROM answers WHERE user_id = $1 AND campaign_id = $2',
      [userId, campaignId],
    );
    const alreadySubmitted = parseInt(existingAnswer.rows[0].count) > 0;

    const questionsResult = await query(
      `SELECT cq.position, cq.is_required, q.id, q.question_type, q.label, q.description
       FROM campaign_questions cq
       JOIN questions q ON q.id = cq.question_id
       WHERE cq.campaign_id = $1
       ORDER BY cq.position`,
      [campaignId],
    );

    const questions = [];
    for (const q of questionsResult.rows) {
      const optsResult = await query(
        'SELECT id, label, value FROM question_options WHERE question_id = $1 ORDER BY display_order',
        [q.id],
      );
      questions.push({ ...q, options: optsResult.rows });
    }

    res.json({
      campaign: {
        id: campaign.id,
        title: campaign.title,
        description: campaign.description,
      },
      questions,
      locale,
      alreadySubmitted,
    });
  } catch (err) {
    console.error('Error fetching feedback form:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

router.post('/', async (req: Request, res: Response) => {
  try {
    const { userId, campaignId } = (req as any).user as UserTokenPayload;
    const { answers: submittedAnswers } = req.body;

    if (!submittedAnswers || !Array.isArray(submittedAnswers)) {
      res.status(400).json({ error: 'Answers array is required' });
      return;
    }

    for (const answer of submittedAnswers) {
      if (answer.text_value) {
        await query(
          `INSERT INTO answers (user_id, campaign_id, question_id, text_value)
           VALUES ($1, $2, $3, $4)`,
          [userId, campaignId, answer.question_id, answer.text_value],
        );
      } else if (answer.option_ids && Array.isArray(answer.option_ids)) {
        for (const optionId of answer.option_ids) {
          await query(
            `INSERT INTO answers (user_id, campaign_id, question_id, question_option_id)
             VALUES ($1, $2, $3, $4)`,
            [userId, campaignId, answer.question_id, optionId],
          );
        }
      } else if (answer.option_id) {
        await query(
          `INSERT INTO answers (user_id, campaign_id, question_id, question_option_id)
           VALUES ($1, $2, $3, $4)`,
          [userId, campaignId, answer.question_id, answer.option_id],
        );
      }
    }

    await query(
      `UPDATE feedback_tokens SET is_used = true WHERE user_id = $1 AND campaign_id = $2`,
      [userId, campaignId],
    );

    res.json({ success: true, message: 'Feedback submitted successfully' });
  } catch (err) {
    console.error('Error submitting feedback:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

export default router;
