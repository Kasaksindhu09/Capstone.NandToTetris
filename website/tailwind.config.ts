import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./src/pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/components/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      colors: {
        olive: {
          dark: "#2563A6",
          DEFAULT: "#2563A6",
          light: "#B08D68",
        },
        cream: {
          DEFAULT: "#DDF3FF",
          dark: "#E8E2C8",
          light: "#F9F6EA",
        },
        ivory: {
          DEFAULT: "#F4FBFF",
          soft: "#FAF8EE",
        },
        gold: {
          DEFAULT: "#4B9CD3",
          light: "#DFC98C",
          dark: "#A38B48",
        },
        sage: {
          DEFAULT: "#A9D6EB",
          light: "#C0C9AA",
          dark: "#8D9A6F",
        },
        forest: {
          DEFAULT: "#16324F",
          text: "#16324F",
          muted: "#4A5738",
        },
        border: {
          DEFAULT: "#B7D8EA",
          dark: "#B8AF92",
          light: "#EAE4D2",
        },
      },
      fontFamily: {
        serif: ["Cormorant Garamond", "Playfair Display", "Georgia", "serif"],
        sans: ["Plus Jakarta Sans", "-apple-system", "BlinkMacSystemFont", "Segoe UI", "Roboto", "sans-serif"],
        mono: ["JetBrains Mono", "Fira Code", "Courier New", "monospace"],
      },
      borderRadius: {
        'editorial': '1.25rem',
        'pill': '9999px',
      },
      boxShadow: {
        'editorial': '0 4px 20px -2px rgba(63, 75, 37, 0.08)',
        'card': '0 2px 12px rgba(63, 75, 37, 0.06)',
        'lifted': '0 12px 32px -4px rgba(41, 50, 31, 0.16)',
      },
    },
  },
  plugins: [],
};
export default config;
