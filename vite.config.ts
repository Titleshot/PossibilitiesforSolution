import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// GitHub Pages serves the site under /<repo-name>/ — relative base fixes asset URLs.
// If you deploy to the domain root elsewhere, set base: '/' for that build.
export default defineConfig({
  base: './',
  plugins: [react()],
})
