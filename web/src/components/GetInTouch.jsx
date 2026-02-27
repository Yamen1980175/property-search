import { useState } from 'react';
import './GetInTouch.css';

const CONTACT = {
  phone: '+971 502509511',
  email: 'Daniel.Madison@ifno.ae',
  address: 'V008 Jumeirah 1, Dubai',
  hours: 'Mon - Friday, 10:00 - 18:00',
};

export default function GetInTouch() {
  const [message, setMessage] = useState('');
  const maxLength = 250;

  return (
    <section className="get-in-touch">
      <div className="get-in-touch__inner">
        <h2 className="get-in-touch__title">
          GET IN <span className="get-in-touch__title-accent">TOUCH</span>
        </h2>
        <p className="get-in-touch__subtitle">
          Share what you need. We'll come back with a clear next step.
        </p>
        <div className="get-in-touch__grid">
          <form className="get-in-touch__form" onSubmit={(e) => e.preventDefault()}>
            <label className="get-in-touch__label">
              Name
              <input type="text" placeholder="Your name" className="get-in-touch__input" />
            </label>
            <label className="get-in-touch__label">
              Email
              <input type="email" placeholder="Your email" className="get-in-touch__input" />
            </label>
            <label className="get-in-touch__label">
              Phone
              <input type="tel" placeholder="Your phone" className="get-in-touch__input" />
            </label>
            <label className="get-in-touch__label">
              Best time to reach out
              <select className="get-in-touch__input get-in-touch__select">
                <option>Any</option>
                <option>Morning</option>
                <option>Afternoon</option>
                <option>Evening</option>
              </select>
            </label>
            <label className="get-in-touch__label">
              What do you need?
              <textarea
                placeholder="Tell us more"
                className="get-in-touch__input get-in-touch__textarea"
                value={message}
                onChange={(e) => setMessage(e.target.value)}
                maxLength={maxLength}
                rows={4}
              />
              <span className="get-in-touch__counter">{message.length}/{maxLength}</span>
            </label>
            <button type="submit" className="get-in-touch__submit">
              Submit
              <span className="get-in-touch__submit-arrow">→</span>
            </button>
          </form>
          <div className="get-in-touch__contact-wrap">
            <div className="get-in-touch__contact-bg" />
            <div className="get-in-touch__contact-card">
              <p className="get-in-touch__contact-item">
                <span className="get-in-touch__contact-icon" aria-hidden>📞</span>
                {CONTACT.phone}
              </p>
              <p className="get-in-touch__contact-item">
                <span className="get-in-touch__contact-icon" aria-hidden>✉</span>
                {CONTACT.email}
              </p>
              <p className="get-in-touch__contact-item">
                <span className="get-in-touch__contact-icon" aria-hidden>📍</span>
                {CONTACT.address}
              </p>
              <p className="get-in-touch__contact-item">
                <span className="get-in-touch__contact-icon" aria-hidden>🕐</span>
                {CONTACT.hours}
              </p>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}
