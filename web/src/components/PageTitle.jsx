/**
 * Page titles – P.S. Design System (Figma)
 * Design: https://www.figma.com/design/aVyEgYmO6EO6lUdRQOppqe/P.S.-Design-System?node-id=40006779-640232
 * Spec: Centered=true, bg #131314, text #FFFFFF, Inter 500 32px, padding 24px, border-radius 12px
 */
import './PageTitle.css';

export default function PageTitle({ children, centered = true }) {
  return (
    <div className={`page-title ${centered ? 'page-title--centered' : ''}`} role="banner">
      <h1 className="page-title__text">{children}</h1>
    </div>
  );
}
