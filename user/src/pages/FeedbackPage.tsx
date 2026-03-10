import { useState, useEffect } from 'react';
import { useSearchParams, useNavigate } from 'react-router-dom';
import { api, setToken } from '../utils/api';
import { CheckSquare, Square, Circle, CircleDot, Send, Loader2 } from 'lucide-react';
import styles from './FeedbackPage.module.css';

interface QuestionOption {
  id: string;
  label: Record<string, string>;
  value: string;
}

interface Question {
  id: string;
  question_type: 'text' | 'single_select' | 'multi_select';
  label: Record<string, string>;
  description: Record<string, string> | null;
  position: number;
  is_required: boolean;
  options: QuestionOption[];
}

interface FormData {
  campaign: { id: string; title: string; description: string };
  questions: Question[];
  locale: string;
  alreadySubmitted: boolean;
}

export default function FeedbackPage() {
  const [searchParams] = useSearchParams();
  const navigate = useNavigate();
  const [loading, setLoading] = useState(true);
  const [submitting, setSubmitting] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [formData, setFormData] = useState<FormData | null>(null);
  const [answers, setAnswers] = useState<Record<string, any>>({});
  const [currentStep, setCurrentStep] = useState(0);

  const token = searchParams.get('token');

  useEffect(() => {
    if (!token) {
      setError('No feedback token provided. Please use the link from your email.');
      setLoading(false);
      return;
    }

    setToken(token);
    api.getFeedbackForm()
      .then((data) => {
        setFormData(data);
        if (data.alreadySubmitted) {
          navigate('/thank-you', { state: { alreadySubmitted: true } });
        }
      })
      .catch((err) => setError(err.message))
      .finally(() => setLoading(false));
  }, [token, navigate]);

  function getLabel(labelObj: Record<string, string> | null, locale: string): string {
    if (!labelObj) return '';
    return labelObj[locale] || labelObj['en'] || Object.values(labelObj)[0] || '';
  }

  function handleTextChange(questionId: string, value: string) {
    setAnswers((prev) => ({ ...prev, [questionId]: { text_value: value } }));
  }

  function handleSingleSelect(questionId: string, optionId: string) {
    setAnswers((prev) => ({ ...prev, [questionId]: { option_id: optionId } }));
  }

  function handleMultiSelect(questionId: string, optionId: string) {
    setAnswers((prev) => {
      const current = prev[questionId]?.option_ids || [];
      const updated = current.includes(optionId)
        ? current.filter((id: string) => id !== optionId)
        : [...current, optionId];
      return { ...prev, [questionId]: { option_ids: updated } };
    });
  }

  async function handleSubmit() {
    if (!formData) return;

    const formatted = formData.questions.map((q) => ({
      question_id: q.id,
      ...answers[q.id],
    }));

    setSubmitting(true);
    try {
      await api.submitFeedback(formatted);
      navigate('/thank-you', { state: { token } });
    } catch (err: any) {
      setError(err.message);
    } finally {
      setSubmitting(false);
    }
  }

  if (loading) {
    return (
      <div className={styles.centered}>
        <Loader2 className={styles.spinner} size={40} />
        <p>Loading your feedback form...</p>
      </div>
    );
  }

  if (error) {
    return (
      <div className={styles.centered}>
        <div className={styles.errorCard}>
          <h2>Something went wrong</h2>
          <p>{error}</p>
        </div>
      </div>
    );
  }

  if (!formData) return null;

  const { questions, locale, campaign } = formData;
  const totalSteps = questions.length;
  const currentQuestion = questions[currentStep];
  const progress = ((currentStep + 1) / totalSteps) * 100;

  return (
    <div className={styles.wrapper}>
      <header className={styles.header}>
        <h1 className={styles.brand}>VelvetPulse</h1>
        <p className={styles.campaignTitle}>{campaign.title}</p>
      </header>

      <div className={styles.progressBar}>
        <div className={styles.progressFill} style={{ width: `${progress}%` }} />
      </div>
      <p className={styles.stepIndicator}>
        Question {currentStep + 1} of {totalSteps}
      </p>

      <div className={styles.questionCard}>
        <h2 className={styles.questionLabel}>
          {getLabel(currentQuestion.label, locale)}
          {currentQuestion.is_required && <span className={styles.required}>*</span>}
        </h2>
        {currentQuestion.description && (
          <p className={styles.questionDesc}>
            {getLabel(currentQuestion.description, locale)}
          </p>
        )}

        <div className={styles.answerArea}>
          {currentQuestion.question_type === 'text' && (
            <textarea
              value={answers[currentQuestion.id]?.text_value || ''}
              onChange={(e) => handleTextChange(currentQuestion.id, e.target.value)}
              placeholder="Type your answer here..."
              rows={4}
            />
          )}

          {currentQuestion.question_type === 'single_select' && (
            <div className={styles.optionsList}>
              {currentQuestion.options.map((opt) => {
                const selected = answers[currentQuestion.id]?.option_id === opt.id;
                return (
                  <button
                    key={opt.id}
                    className={`${styles.optionBtn} ${selected ? styles.selected : ''}`}
                    onClick={() => handleSingleSelect(currentQuestion.id, opt.id)}
                  >
                    {selected ? <CircleDot size={20} /> : <Circle size={20} />}
                    <span>{getLabel(opt.label, locale)}</span>
                  </button>
                );
              })}
            </div>
          )}

          {currentQuestion.question_type === 'multi_select' && (
            <div className={styles.optionsList}>
              {currentQuestion.options.map((opt) => {
                const selected = (answers[currentQuestion.id]?.option_ids || []).includes(opt.id);
                return (
                  <button
                    key={opt.id}
                    className={`${styles.optionBtn} ${selected ? styles.selected : ''}`}
                    onClick={() => handleMultiSelect(currentQuestion.id, opt.id)}
                  >
                    {selected ? <CheckSquare size={20} /> : <Square size={20} />}
                    <span>{getLabel(opt.label, locale)}</span>
                  </button>
                );
              })}
            </div>
          )}
        </div>
      </div>

      <div className={styles.navigation}>
        {currentStep > 0 && (
          <button
            className={styles.navBtn}
            onClick={() => setCurrentStep((s) => s - 1)}
          >
            Previous
          </button>
        )}
        <div className={styles.navSpacer} />
        {currentStep < totalSteps - 1 ? (
          <button
            className="btn-primary"
            onClick={() => setCurrentStep((s) => s + 1)}
          >
            Next
          </button>
        ) : (
          <button
            className="btn-primary"
            onClick={handleSubmit}
            disabled={submitting}
          >
            {submitting ? <Loader2 className={styles.spinner} size={18} /> : <Send size={18} />}
            Submit Feedback
          </button>
        )}
      </div>
    </div>
  );
}
