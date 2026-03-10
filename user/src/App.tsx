import { Routes, Route } from 'react-router-dom';
import FeedbackPage from './pages/FeedbackPage';
import ThankYouPage from './pages/ThankYouPage';
import ErrorPage from './pages/ErrorPage';

export default function App() {
  return (
    <Routes>
      <Route path="/feedback" element={<FeedbackPage />} />
      <Route path="/thank-you" element={<ThankYouPage />} />
      <Route path="*" element={<ErrorPage />} />
    </Routes>
  );
}
