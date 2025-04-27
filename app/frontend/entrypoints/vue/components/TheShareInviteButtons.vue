<template>
  <div class="text-xl font-semibold space-x-4 flex flex-row items-center text-gray-800">
    <div class="border-1 border-gray-600 rounded-full p-3 flex flex-col items-center justify-center cursor-pointer" @click="modalStore.openModal('shareInvite')">
      <font-awesome-icon icon="fa-solid fa-share" />
    </div>
    <font-awesome-icon icon="fa-solid fa-ellipsis" class="cursor-pointer" />
  </div>
</template>

<script setup>
import { useModalStore } from '../stores/modalStore';

const modalStore = useModalStore();

</script>
