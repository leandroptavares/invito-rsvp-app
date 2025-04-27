import { createRouter, createWebHistory } from 'vue-router';

const router = createRouter({
  history: createWebHistory(),
  routes: [
    { path: '/', component: () => import('./vue/pages/InviteList.vue') },
    { path: '/create-invite', component: () => import('./vue/pages/InviteNew.vue') },
    { path: '/invites/:token', component: () => import('./vue/pages/InviteDetails.vue'), name: 'InviteDetails' }
  ]
});

export default router;
