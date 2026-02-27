import { useState } from 'react';
import './DigitalAssetsSection.css';

export default function DigitalAssetsSection() {
  const [btcAmount, setBtcAmount] = useState('1.0');
  const rateBtcToUsd = 92564.21;
  const usdAmount = (parseFloat(btcAmount) || 0) * rateBtcToUsd;

  return (
    <section className="digital-assets">
      <div className="digital-assets__inner">
        <h2 className="digital-assets__title">
          PROPERTY PURCHASES, SETTLED WITH <span className="digital-assets__title-accent">DIGITAL ASSETS</span>
        </h2>
        <p className="digital-assets__subtitle">
          A regulated, bank-executed process that converts digital assets, including stablecoins such as USDT, into compliant purchase capital for UAE property transactions.
        </p>
        <div className="digital-assets__converter">
          <div className="digital-assets__card digital-assets__card--input">
            <div className="digital-assets__rate">1 BTC → {rateBtcToUsd.toLocaleString('en-US')} USD</div>
            <div className="digital-assets__dropdown">
              <span className="digital-assets__currency-icon">₿</span>
              <span>BTC</span>
              <span className="digital-assets__chevron">▼</span>
            </div>
            <label className="digital-assets__label">Digital Assets Submitted</label>
            <input
              type="text"
              className="digital-assets__input"
              value={btcAmount}
              onChange={(e) => setBtcAmount(e.target.value)}
              aria-label="BTC amount"
            />
          </div>
          <div className="digital-assets__arrow" aria-hidden>→</div>
          <div className="digital-assets__card digital-assets__card--output">
            <div className="digital-assets__rate">1 USD → 0.003 BTC</div>
            <div className="digital-assets__dropdown">
              <span className="digital-assets__currency-icon">$</span>
              <span>USD</span>
              <span className="digital-assets__chevron">▼</span>
            </div>
            <label className="digital-assets__label">Available for Property Purchase</label>
            <div className="digital-assets__output">{usdAmount.toLocaleString('en-US', { maximumFractionDigits: 0 })} USD</div>
          </div>
        </div>
        <button type="button" className="digital-assets__btn">Structure Your Purchase</button>
        <p className="digital-assets__disclaimer">
          All conversions are executed through licensed financial partners in accordance with UAE regulations.
        </p>
      </div>
    </section>
  );
}
