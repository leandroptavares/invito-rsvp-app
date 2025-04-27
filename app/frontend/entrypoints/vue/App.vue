<template>
  <AppWrapper>
    <TheNavbar />

    <TheContainer>
      <RouterView />
    </TheContainer>

  </AppWrapper>
</template>

<script setup>
import { onMounted } from 'vue';
import { RouterView } from 'vue-router';
import TheNavbar from './components/TheNavbar.vue';
import TheContainer from './components/TheContainer.vue';
import AppWrapper from './components/AppWrapper.vue';
import { useInviteStore } from './stores/inviteStore';

const inviteStore = useInviteStore();

onMounted(() => {
  inviteStore.fetchInvites();
});

</script>
