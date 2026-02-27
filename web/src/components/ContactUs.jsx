import './ContactUs.css';

export default function ContactUs() {
  return (
    <section className="contact-us" id="contact">
      <div className="contact-us__inner">
        <h2 className="contact-us__title">Contact Us</h2>
        <p className="contact-us__intro">
          Business Bay, Dubai. We're here for you.
        </p>
        <div className="contact-us__details">
          <p>📍 Office: Business Bay, Dubai</p>
          <p>🕐 Support: 24/7</p>
        </div>
      </div>
    </section>
  );
}
