<template>
  <button :class="[bgColor, textColor, 'rounded-4xl', 'px-4', 'py-2', 'border-purple-900']">
    <slot></slot>
  </button>
</template>

<script setup>
defineProps({
  bgColor: {
    type: String,
    default: 'bg-purple-900 hover:(bg-purple-700 border-purple-700)',
  },
  textColor: {
    type: String,
    default: 'text-gray-100',
  }
});
</script>
