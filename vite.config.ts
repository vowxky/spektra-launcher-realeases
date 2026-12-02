import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import tailwindcss from '@tailwindcss/vite';
import { PAGES_BASE, PAGES_ORIGIN } from './src/lib/project.ts';

export default defineConfig(({ command, isPreview }) => ({
  plugins: [
    react(),
    tailwindcss(),
    {
      name: 'site-url',
      transformIndexHtml: {
        order: 'post',
        handler: (html, { server }) =>
          html.replaceAll(
            '%SITE_URL%',
            server
              ? `http://localhost:${server.config.server.port}/`
              : new URL(process.env.PAGES_BASE || PAGES_BASE, PAGES_ORIGIN).href,
          ),
      },
    },
  ],
  base:
    command === 'serve' && !isPreview
      ? '/'
      : process.env.PAGES_BASE || PAGES_BASE,
  server: { port: 5173, strictPort: true },
}));
