import { useState, useEffect } from 'react';
import { useLocation } from 'react-router-dom';
import { api } from '../utils/api';
import { Heart, ShoppingBag, ExternalLink, Loader2 } from 'lucide-react';
import styles from './ThankYouPage.module.css';

interface Product {
  id: string;
  name: string;
  brand: string;
  category: string;
  price: number;
  score: number;
}

export default function ThankYouPage() {
  const location = useLocation();
  const alreadySubmitted = location.state?.alreadySubmitted;
  const [recommendations, setRecommendations] = useState<Product[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    api.getRecommendations()
      .then((data) => setRecommendations(data.recommendations || []))
      .catch(() => {})
      .finally(() => setLoading(false));
  }, []);

  return (
    <div className={styles.wrapper}>
      <div className={styles.heroSection}>
        <Heart className={styles.heartIcon} size={48} />
        <h1>{alreadySubmitted ? 'Already Submitted' : 'Thank You!'}</h1>
        <p className={styles.subtitle}>
          {alreadySubmitted
            ? 'You have already submitted your feedback for this campaign. We appreciate your response!'
            : 'Your feedback has been submitted successfully. Your insights help us curate better experiences for you.'}
        </p>
      </div>

      <div className={styles.recommendationsSection}>
        <h2>
          <ShoppingBag size={24} />
          Recommended For You
        </h2>
        <p className={styles.recSubtitle}>
          Based on your preferences and purchase history, we think you'll love these.
        </p>

        {loading ? (
          <div className={styles.loadingRec}>
            <Loader2 className={styles.spinner} size={24} />
            <span>Loading recommendations...</span>
          </div>
        ) : recommendations.length > 0 ? (
          <div className={styles.productGrid}>
            {recommendations.map((product) => (
              <div key={product.id} className={styles.productCard}>
                <div className={styles.productImage}>
                  <ShoppingBag size={32} />
                </div>
                <div className={styles.productInfo}>
                  <span className={styles.productBrand}>{product.brand}</span>
                  <h3 className={styles.productName}>{product.name}</h3>
                  <span className={styles.productCategory}>{product.category}</span>
                  <span className={styles.productPrice}>
                    ${product.price?.toLocaleString()}
                  </span>
                </div>
                <div className={styles.matchScore}>
                  {Math.round((product.score || 0.8) * 100)}% match
                </div>
              </div>
            ))}
          </div>
        ) : (
          <div className={styles.noRec}>
            <p>No personalized recommendations available yet.</p>
            <p>Check back after more feedback is collected!</p>
          </div>
        )}
      </div>

      <footer className={styles.footer}>
        <span className={styles.footerBrand}>VelvetPulse</span>
        <span className={styles.footerText}>Luxury Fashion Intelligence</span>
      </footer>
    </div>
  );
}
