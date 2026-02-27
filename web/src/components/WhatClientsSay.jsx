import './WhatClientsSay.css';

const TESTIMONIALS = [
  {
    text: "P.S. The process of integrating crypto into a compliant banking framework for property acquisition was executed with utmost clarity and professionalism.",
    name: "Ceyda Marylon",
    role: "Private Investor, UAE",
  },
  {
    text: "P.S. Navigating the process of buying property with cryptocurrency was seamless and professional, ensuring compliance every step of the way.",
    name: "Mason Caldwell",
    role: "Private Investor, UAE",
  },
  {
    text: "P.S. From start to finish, the entire property purchase was executed with discretion and clear communication, expertly handling all complex needs.",
    name: "Mason Caldwell",
    role: "International Buyer",
  },
  {
    text: "P.S. What stood out to us was the reliability. The management of capital structuring and transaction support was straightforward and efficient.",
    name: "Mason Caldwell",
    role: "Family Office Client",
  },
];

export default function WhatClientsSay() {
  return (
    <section className="what-clients-say">
      <div className="what-clients-say__inner">
        <h2 className="what-clients-say__title">
          WHAT <span className="what-clients-say__title-accent">CLIENTS SAY</span>
        </h2>
        <p className="what-clients-say__subtitle">
          Feedback from clients we've worked with across homes, stays, and services.
        </p>
        <div className="what-clients-say__grid">
          {TESTIMONIALS.map(({ text, name, role }, i) => (
            <div key={i} className="what-clients-say__card">
              <span className="what-clients-say__quote">"</span>
              <p className="what-clients-say__text">{text}</p>
              <div className="what-clients-say__author">
                <div className="what-clients-say__avatar" />
                <div>
                  <strong className="what-clients-say__name">{name}</strong>
                  <span className="what-clients-say__role">{role}</span>
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
