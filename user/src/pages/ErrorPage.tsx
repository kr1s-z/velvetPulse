import { AlertTriangle } from 'lucide-react';
import styles from './ErrorPage.module.css';

export default function ErrorPage() {
  return (
    <div className={styles.wrapper}>
      <AlertTriangle className={styles.icon} size={48} />
      <h1>Page Not Found</h1>
      <p>
        This feedback link may be invalid or expired. Please check your email for a valid link.
      </p>
      <div className={styles.brand}>VelvetPulse</div>
    </div>
  );
}
