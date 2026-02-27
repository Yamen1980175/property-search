import Navigation from '../components/Navigation';
import Hero from '../components/Hero';
import AutomotiveSection from '../components/AutomotiveSection';
import DigitalAssetsSection from '../components/DigitalAssetsSection';
import ArriveStayExperience from '../components/ArriveStayExperience';
import WhatClientsSay from '../components/WhatClientsSay';
import AppAndFAQ from '../components/AppAndFAQ';
import GetInTouch from '../components/GetInTouch';
import Footer from '../components/Footer';
import './HomePage.css';

export default function HomePage() {
  return (
    <div className="home-page">
      <Navigation />
      <main>
        <Hero />
        <AutomotiveSection />
        <DigitalAssetsSection />
        <ArriveStayExperience />
        <WhatClientsSay />
        <AppAndFAQ />
        <GetInTouch />
      </main>
      <Footer />
    </div>
  );
}
