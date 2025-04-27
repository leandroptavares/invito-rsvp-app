<template>
  <!-- Mobile navigation -->
  <nav class="p-4 bg-purple-300 text-gray-800 sticky top-0 w-full block md:hidden m-0">
    <div v-if ="isHomePage" class="flex justify-between">
      <div class="text-4xl font-semibold">
        <router-link to="/">invito.</router-link>
      </div>
      <div class="space-x-4">
        <BaseButton>
          <router-link to="/create-invite">Create invite</router-link>
        </BaseButton>
      </div>
    </div>
    <div v-else class="flex justify-between">
      <div class="text-2xl font-semibold">
        <router-link to="/"><font-awesome-icon icon="fa-solid fa-arrow-left" /></router-link>
      </div>
      <div v-if="isInvitePage">
        <TheShareInviteButtons />
      </div>
    </div>
  </nav>

  <!-- Desktop navigation -->
  <nav class="hidden md:(flex justify-between p-4 bg-purple-300 text-gray-800 sticky top-0 w-full)">
    <div class="text-4xl font-semibold">
      <router-link to="/">invito.</router-link>
    </div>
    <div class="space-x-4">
      <BaseButton>
        <router-link to="/create-invite">Create invite</router-link>
      </BaseButton>
    </div>
  </nav>
</template>

<script setup>
import BaseButton from './BaseButton.vue';
import TheShareInviteButtons from './TheShareInviteButtons.vue';
import { useRoute, RouterLink } from 'vue-router';
import { computed } from 'vue';


const route = useRoute();

const isHomePage = computed(() => {
  return route.path === '/';
});

const isInvitePage = computed(() => {
  return route.name === 'InviteDetails';
});

</script>
