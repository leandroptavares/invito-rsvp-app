import { createApp } from 'vue'
import { createPinia } from 'pinia'
import App from "./vue/App.vue"
import router from './router.js'
import 'virtual:windi.css'
import { FontAwesomeIcon } from './fontawesome.js'
import { createHead } from '@unhead/vue/client'

const pinia = createPinia()
const app = createApp(App)

app.component('font-awesome-icon', FontAwesomeIcon);

app.use(pinia)
app.use(router)
app.use(createHead());

app.mount('#app')
