import {
  IconProperty,
  IconTravel,
  IconHotels,
  IconAutomotive,
  IconServices,
  IconGuide,
} from './icons/CategoryIcons';
import './CategoryCards.css';

const CATEGORIES = [
  { id: 'property', label: 'Property', Icon: IconProperty, slug: '/property', active: true },
  { id: 'travel', label: 'Travel', Icon: IconTravel, slug: '/travel' },
  { id: 'hotels', label: 'Hotels & Stays', Icon: IconHotels, slug: '/hotels' },
  { id: 'automotive', label: 'Automotive', Icon: IconAutomotive, slug: '/automotive' },
  { id: 'services', label: 'Services', Icon: IconServices, slug: '/services' },
  { id: 'guide-me', label: 'Guide Me', Icon: IconGuide, slug: '#guide' },
];

export default function CategoryCards() {
  return (
    <div className="category-cards" role="tablist">
      {CATEGORIES.map(({ id, label, Icon, slug, active }) => (
        <a
          key={id}
          href={slug}
          className={`category-card ${active ? 'category-card--active' : ''}`}
          role="tab"
        >
          <span className="category-card__icon" aria-hidden><Icon /></span>
          <span className="category-card__label">{label}</span>
        </a>
      ))}
    </div>
  );
}
