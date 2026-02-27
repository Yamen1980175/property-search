import './ArriveStayExperience.css';

const SERVICE_CARDS = [
  { id: 'car', title: 'Car Services' },
  { id: 'wellness', title: 'Wellness' },
  { id: 'dining', title: 'Dining' },
  { id: 'experience', title: 'Experience' },
];

export default function ArriveStayExperience() {
  return (
    <section className="arrive-stay">
      <div className="arrive-stay__inner">
        <h2 className="arrive-stay__headline">
          ARRIVE. STAY.<span className="arrive-stay__dot">.</span> EXPERIENCE
        </h2>
        <p className="arrive-stay__subtitle">
          From arrival to checkout, and everything in between.
        </p>
        <div className="arrive-stay__cards">
          {SERVICE_CARDS.map(({ id, title }) => (
            <a key={id} href={`/#${id}`} className="arrive-stay__card">
              <div className="arrive-stay__card-image" />
              <div className="arrive-stay__card-overlay">
                <span className="arrive-stay__card-title">{title}</span>
                <span className="arrive-stay__card-arrow">→</span>
              </div>
            </a>
          ))}
        </div>
      </div>

      <div className="arrive-stay__divider" />

      <div className="arrive-stay__testimonial">
        <div className="arrive-stay__testimonial-inner">
          <div className="arrive-stay__quote-block">
            <h3 className="arrive-stay__quote-title">
              REAL DECISIONS <span className="arrive-stay__quote-accent">FEEL LIGHTER</span> WHEN EVERYTHING IS HANDLED.
            </h3>
            <p className="arrive-stay__quote-bio">
              Ian has 35+ years of residential real estate experience across Central London and Dubai, advising on over AED 10 billion in high-value transactions.
            </p>
          </div>
          <div className="arrive-stay__profile">
            <div className="arrive-stay__profile-image" />
            <span className="arrive-stay__profile-quote-mark">"</span>
            <div className="arrive-stay__profile-label">
              <strong>Ian Hollingdale</strong>
              <span>Residential & Capital Advisory</span>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}
