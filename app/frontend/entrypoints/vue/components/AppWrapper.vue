<template>
  <div :class="{ 'opacity-25': modalStore.isAnyModalOpen }">
    <slot></slot>
  </div>
</template>

<script setup>
import { useModalStore } from '../stores/modalStore';

const modalStore = useModalStore();

</script>
