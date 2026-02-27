import './HowItWorks.css';

export default function HowItWorks() {
  return (
    <section className="how-it-works" id="how-it-works">
      <div className="how-it-works__inner">
        <h2 className="how-it-works__title">How it works</h2>
        <p className="how-it-works__intro">
          One app. Search property, travel, cars, and lifestyle services. AI helps you find the best matches fast.
        </p>
        <div className="how-it-works__steps">
          <div className="how-it-works__step">
            <span className="how-it-works__step-num">1</span>
            <h3>Search or say it</h3>
            <p>Type or use voice – e.g. “villa with sea view” or “car rental for a week”.</p>
          </div>
          <div className="how-it-works__step">
            <span className="how-it-works__step-num">2</span>
            <h3>Get top results</h3>
            <p>We show you the most relevant options, not hundreds of irrelevant ones.</p>
          </div>
          <div className="how-it-works__step">
            <span className="how-it-works__step-num">3</span>
            <h3>Book or inquire</h3>
            <p>Contact partners or book directly. One account for everything.</p>
          </div>
        </div>
      </div>
    </section>
  );
}
