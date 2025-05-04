import { defineConfig } from 'vite'
// import RubyPlugin from 'vite-plugin-ruby'
import vue from '@vitejs/plugin-vue'
import ViteRails from 'vite-plugin-rails'
import WindiCSS from 'vite-plugin-windicss'
import EnvironmentPlugin from 'vite-plugin-environment'

export default defineConfig({
  build: {
    outDir: 'public/vite',
    emptyOutDir: true,
  },
  plugins: [
    // RubyPlugin(),
    vue(),
    ViteRails(),
    EnvironmentPlugin(['VITE_GOOGLE_API_KEY']),
    WindiCSS({
      root: new URL('.', import.meta.url).pathname,
      scan: {
        dirs: ['app/views', 'app/frontend'],
        fileExtensions: ['erb', 'haml', 'html', 'vue', 'js', 'ts', 'jsx', 'tsx'],
      },
    }),
  ],
})
