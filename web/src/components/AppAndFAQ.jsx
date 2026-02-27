import { useState } from 'react';
import './AppAndFAQ.css';

const FAQ_ITEMS = [
  "Is using crypto for property purchases legal in the UAE?",
  "Can I buy secondary market properties using this structure?",
  "Who is this service designed for?",
  "How is compliance and regulation handled?",
  "Do I need to be a UAE resident to start?",
  "What level of support is provided after purchase?",
];

export default function AppAndFAQ() {
  const [openIndex, setOpenIndex] = useState(null);

  return (
    <section className="app-faq" id="faq">
      <div className="app-faq__inner">
        {/* App promo block */}
        <div className="app-faq__app-block">
          <div className="app-faq__app-text">
            <h2 className="app-faq__app-title">
              YOUR LIFE, <span className="app-faq__accent">INTELLIGENTLY</span> ORGANIZED
            </h2>
            <p className="app-faq__app-desc">
              Access Property Search wherever you are. Review residences, request Services, and manage ongoing arrangements through a single, private mobile experience designed for life in the UAE.
            </p>
            <a href="/app" className="app-faq__app-btn">Get The App</a>
          </div>
          <div className="app-faq__app-visual">
            <div className="app-faq__qr" aria-hidden>QR</div>
            <div className="app-faq__phones">
              <div className="app-faq__phone app-faq__phone--back" />
              <div className="app-faq__phone app-faq__phone--front" />
            </div>
          </div>
        </div>

        {/* FAQ block */}
        <div className="app-faq__faq-block">
          <h2 className="app-faq__faq-title">
            QUESTIONS, <span className="app-faq__accent">ANSWERED</span>.
          </h2>
          <p className="app-faq__faq-subtitle">
            Essential details to help you understand how property, capital, and services are handled, with clarity and discretion.
          </p>
          <div className="app-faq__faq-grid">
            <div className="app-faq__agent">
              <div className="app-faq__agent-image" />
              <button type="button" className="app-faq__agent-btn">Speak to a P.S. Agent</button>
            </div>
            <div className="app-faq__list">
              {FAQ_ITEMS.map((question, i) => (
                <div
                  key={i}
                  className={`app-faq__item ${openIndex === i ? 'app-faq__item--open' : ''}`}
                >
                  <button
                    type="button"
                    className="app-faq__item-btn"
                    onClick={() => setOpenIndex(openIndex === i ? null : i)}
                    aria-expanded={openIndex === i}
                  >
                    <span className="app-faq__item-num">{i + 1}</span>
                    <span className="app-faq__item-q">{question}</span>
                    <span className="app-faq__item-icon">{openIndex === i ? '−' : '+'}</span>
                  </button>
                  <div className="app-faq__item-content">
                    <p>Content for this FAQ item would be loaded here. Compliance and process details.</p>
                  </div>
                </div>
              ))}
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}
