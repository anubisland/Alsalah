/** Tailwind v3 build (replaces the runtime Play CDN script). Run: npm run build:css */
module.exports = {
  content: ['./index.html', './translations.js'],
  theme: {
    extend: {
      // v4-style sizes used in the markup; v3 does not ship them.
      boxShadow: { '2xs': '0 1px 0 0 rgb(0 0 0 / 0.05)', xs: '0 1px 2px 0 rgb(0 0 0 / 0.05)' },
    },
  },
};
