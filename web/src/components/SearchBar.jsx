import { useState } from 'react';
import { IconSearch } from './icons/NavIcons';
import './SearchBar.css';

export default function SearchBar({ value, onChange, placeholder }) {
  const [focused, setFocused] = useState(false);

  return (
    <div className={`search-bar ${focused ? 'search-bar--focused' : ''}`}>
      <div className="search-bar__inner">
        <span className="search-bar__try">Try:</span>
        <input
          type="text"
          className="search-bar__input"
          value={value}
          onChange={(e) => onChange(e.target.value)}
          onFocus={() => setFocused(true)}
          onBlur={() => setFocused(false)}
          placeholder={placeholder}
          aria-label="Search with natural language"
        />
      </div>
      <button type="submit" className="search-bar__btn-search" aria-label="Search">
        <IconSearch />
      </button>
    </div>
  );
}
