<template>
  <div class="text-xl font-semibold space-x-4 flex flex-row items-center text-gray-800">
    <div class="border-1 border-gray-600 rounded-full p-3 flex flex-col items-center justify-center cursor-pointer" @click="modalStore.openModal('shareInvite')">
      <font-awesome-icon icon="fa-solid fa-share" />
    </div>
    <div v-if="currentUserStore.currentUser.isHost">
      <font-awesome-icon :icon="['fas', 'pen-to-square']" class="cursor-pointer" @click="modalStore.openModal('editInvite')"/>
    </div>
  </div>
</template>

<script setup>
import { useModalStore } from '../stores/modalStore';
import { useCurrentUserStore } from '../stores/currentUserStore';

const modalStore = useModalStore();
const currentUserStore = useCurrentUserStore();

</script>
