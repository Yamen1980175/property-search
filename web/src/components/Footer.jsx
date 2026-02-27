import { SOCIAL_ICONS } from './icons/SocialIcons';
import './Footer.css';

const CATEGORIES = [
  { label: 'Real Estate', href: '/real-estate' },
  { label: 'Travel', href: '/travel' },
  { label: 'Hotels & Stays', href: '/hotels' },
  { label: 'Automotive', href: '/automotive' },
  { label: 'Finance & Crypto', href: '/finance-crypto' },
  { label: 'Services', href: '/services' },
];

const COMPANY = [
  { label: 'About Us', href: '/about' },
  { label: 'Careers', href: '/careers' },
  { label: 'Media', href: '/media' },
  { label: 'Become a Partner', href: '/partner' },
];

const SUPPORT = [
  { label: 'Contact Us', href: '/contact' },
  { label: 'FAQ', href: '/#faq' },
];

const SOCIAL = ['Facebook', 'Instagram', 'LinkedIn', 'YouTube', 'X'];

export default function Footer() {
  return (
    <footer className="footer">
      <div className="footer__inner">
        <div className="footer__newsletter">
          <h3 className="footer__heading">JOIN OUR <span className="footer__heading-accent">NEWSLETTER</span></h3>
          <p className="footer__newsletter-desc">
            Sign up for our newsletter to stay informed with the latest updates and insights from Property Search.
          </p>
          <div className="footer__newsletter-inputs">
            <input type="email" placeholder="Your email" className="footer__input" aria-label="Email" />
            <button type="button" className="footer__subscribe">Subscribe</button>
          </div>
        </div>
        <nav className="footer__nav">
          <div className="footer__col">
            <h4 className="footer__col-title">CATEGORIES</h4>
            <ul className="footer__links">
              {CATEGORIES.map(({ label, href }) => (
                <li key={label}><a href={href} className="footer__link">{label}</a></li>
              ))}
            </ul>
          </div>
          <div className="footer__col">
            <h4 className="footer__col-title">COMPANY</h4>
            <ul className="footer__links">
              {COMPANY.map(({ label, href }) => (
                <li key={label}><a href={href} className="footer__link">{label}</a></li>
              ))}
            </ul>
          </div>
          <div className="footer__col">
            <h4 className="footer__col-title">SUPPORT</h4>
            <ul className="footer__links">
              {SUPPORT.map(({ label, href }) => (
                <li key={label}><a href={href} className="footer__link">{label}</a></li>
              ))}
            </ul>
          </div>
        </nav>
        <div className="footer__app">
          <a href="/app" className="footer__app-btn">Get The App</a>
        </div>
        <div className="footer__bottom">
          <div className="footer__legal">
            <a href="/terms" className="footer__legal-link">Terms of service</a>
            <a href="/privacy" className="footer__legal-link">Privacy Policy</a>
            <a href="/legal" className="footer__legal-link">Legal</a>
          </div>
          <p className="footer__copy">© 2026 Property Search. All rights reserved</p>
          <div className="footer__social">
            {SOCIAL.map((name) => {
              const Icon = SOCIAL_ICONS[name];
              return (
                <a key={name} href="#" className="footer__social-link" aria-label={name}>
                  {Icon ? <Icon /> : <span aria-hidden>{name[0]}</span>}
                </a>
              );
            })}
          </div>
        </div>
      </div>
    </footer>
  );
}
