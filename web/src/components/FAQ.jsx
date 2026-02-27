import './FAQ.css';

const ITEMS = [
  { q: 'What is Property Search?', a: 'A single app for property, travel, cars, and lifestyle services in Dubai. One account, one place to search and book.' },
  { q: 'How does the AI search work?', a: 'You type or speak naturally (e.g. “villa with sea view”). Our AI understands intent and shows you the most relevant results instead of long lists.' },
  { q: 'Can I pay with crypto?', a: 'Yes. We support traditional payments and crypto, in line with Dubai’s digital ecosystem.' },
];

export default function FAQ() {
  return (
    <section className="faq" id="faq">
      <div className="faq__inner">
        <h2 className="faq__title">FAQ</h2>
        <ul className="faq__list">
          {ITEMS.map(({ q, a }) => (
            <li key={q} className="faq__item">
              <h3 className="faq__question">{q}</h3>
              <p className="faq__answer">{a}</p>
            </li>
          ))}
        </ul>
      </div>
    </section>
  );
}
