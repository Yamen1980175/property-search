import './AutomotiveSection.css';

const CARDS = [
  { id: 'services', title: 'Car Services', href: '/automotive/services', thumb: 'tools' },
  { id: 'buy', title: 'Buy Cars', href: '/automotive/buy', thumb: 'car' },
  { id: 'sell', title: 'Sell Cars', href: '/automotive/sell', thumb: 'handshake' },
  { id: 'rent', title: 'Rent Cars', href: '/automotive/rent', thumb: 'showroom' },
];

export default function AutomotiveSection() {
  return (
    <section className="automotive" aria-labelledby="automotive-title">
      <div className="automotive__inner">
        <h2 id="automotive-title" className="automotive__title">
          P.S. YOUR <span className="automotive__title-accent">CAR</span> IS WAITING.
        </h2>
        <p className="automotive__subtitle">
          Buy, sell, service, insure, or refuel. All in one place.
        </p>
        <div className="automotive__cards">
          {CARDS.map(({ id, title, href }) => (
            <a key={id} href={href} className="automotive__card">
              <div className="automotive__card-image" />
              <span className="automotive__card-title">{title}</span>
              <span className="automotive__card-arrow">→</span>
            </a>
          ))}
        </div>
      </div>
    </section>
  );
}
