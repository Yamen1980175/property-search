import './Testimonials.css';

const QUOTES = [
  { text: 'Finally one app for property and travel. Saves so much time.', author: 'Resident, Dubai Marina' },
  { text: 'The AI search actually gets what I want. Top 10 results are spot on.', author: 'User, Dubai' },
];

export default function Testimonials() {
  return (
    <section className="testimonials" id="testimonials">
      <div className="testimonials__inner">
        <h2 className="testimonials__title">Testimonials</h2>
        <div className="testimonials__grid">
          {QUOTES.map(({ text, author }) => (
            <blockquote key={text} className="testimonial">
              <p className="testimonial__text">"{text}"</p>
              <cite className="testimonial__author">— {author}</cite>
            </blockquote>
          ))}
        </div>
      </div>
    </section>
  );
}
