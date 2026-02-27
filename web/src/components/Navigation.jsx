import { IconPin, IconFlag, IconUser } from './icons/NavIcons';
import './Navigation.css';

const NAV_LINKS = [
  { label: 'Services', href: '/services' },
  { label: 'Media', href: '/media' },
  { label: 'About Us', href: '/about' },
  { label: 'Contact Us', href: '/contact' },
];

export default function Navigation() {
  return (
    <header className="nav">
      <div className="nav__inner">
        <a href="/" className="nav__logo" aria-label="Property Search Home">
          <span className="nav__logo-p">P</span>
          <span className="nav__logo-text">roperty</span>
          <span className="nav__logo-text nav__logo-text--search">Search.com</span>
        </a>

        <nav className="nav__links">
          {NAV_LINKS.map(({ label, href }) => (
            <a key={label} href={href} className="nav__link">
              {label}
            </a>
          ))}
        </nav>

        <div className="nav__actions">
          <button type="button" className="nav__switcher" aria-label="Location">
            <span className="nav__switcher-icon" aria-hidden><IconPin /></span>
            <span>Dubai</span>
            <span className="nav__chevron" aria-hidden>▼</span>
          </button>
          <button type="button" className="nav__switcher" aria-label="Language">
            <span className="nav__switcher-icon" aria-hidden><IconFlag /></span>
            <span>ENG</span>
            <span className="nav__chevron" aria-hidden>▼</span>
          </button>
          <a href="/login" className="nav__btn-login">
            Log In
            <span className="nav__btn-icon" aria-hidden><IconUser /></span>
          </a>
        </div>
      </div>
    </header>
  );
}
