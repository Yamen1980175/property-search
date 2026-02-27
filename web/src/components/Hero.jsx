import { useState } from 'react';
import CategoryCards from './CategoryCards';
import SearchBar from './SearchBar';
import './Hero.css';

const SUGGESTION_CHIPS = [
  'Villa near private school',
  'Beachfront Villa in Dubai',
];

export default function Hero() {
  const [searchQuery, setSearchQuery] = useState('I am looking for a villa with the view on sea');

  return (
    <>
      <section className="hero">
        <div className="hero__grid">
          <div className="hero__left">
            <h1 className="hero__title">
              <span className="hero__title-highlight">PROPERTY</span> WAS JUST THE BEGINNING.{' '}
              <span className="hero__title-highlight">SEARCH</span> EVERYTHING THAT COMES NEXT.
            </h1>
            <p className="hero__subtitle">
              Dubai moves fast. So should you. P.S. We've got you.
            </p>
            <div className="hero__categories">
              <CategoryCards />
            </div>
            <div className="hero__search-wrap">
              <SearchBar
                value={searchQuery}
                onChange={setSearchQuery}
                placeholder="I am looking for a villa with the view on sea"
              />
            </div>
            <div className="hero__chips">
              {SUGGESTION_CHIPS.map((label) => (
                <button
                  key={label}
                  type="button"
                  className="hero__chip"
                  onClick={() => setSearchQuery(label)}
                >
                  <span className="hero__chip-icon" aria-hidden>★</span>
                  {label}
                </button>
              ))}
            </div>
          </div>
          <div className="hero__gallery" aria-hidden>
            <img
              src="/images/hero-visual.svg"
              alt=""
              className="hero__gallery-visual"
            />
          </div>
        </div>
      </section>

      <section className="hero-cta">
        <div className="hero-cta__inner">
          <div className="hero-cta__text-block">
            <h2 className="hero-cta__title">
              P.S. WE TAKE CARE OF THE DETAILS. <span className="hero-cta__title-accent">YOUR TIME</span> STAYS YOURS.
            </h2>
            <a href="/services" className="hero-cta__btn">
              Explore All Services
              <span className="hero-cta__btn-arrow">→</span>
            </a>
          </div>
          <div className="hero-cta__radial">
            <div className="hero-cta__radial-item">Relocation</div>
            <div className="hero-cta__radial-item">Residency</div>
            <div className="hero-cta__radial-item">Schooling</div>
            <div className="hero-cta__radial-item">Staffing</div>
          </div>
        </div>
      </section>
    </>
  );
}
