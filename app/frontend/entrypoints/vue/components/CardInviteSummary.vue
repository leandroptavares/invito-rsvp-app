<template>
  <div class="flex flex-col space-y-4">
    <div>
      <div class="flex justify-between">
        <div class="font-semibold text-xl text-gray-900">
          <slot name="inviteTitle"></slot>
        </div>
        <div class="text-gray-500 text-sm">
          <slot name="inviteDate"></slot>
        </div>
      </div>
    </div>

    <div class="flex justify-between items-center text-sm text-gray-900">
      <div class="flex space-x-2 items-center">
        <div class="w-6 h-6 bg-purple-900 text-white rounded-full flex items-center justify-center text-xs">
          <slot name="inviteHostInitial"></slot>
        </div>
        <div>
          <slot name="inviteHost"></slot>
        </div>
      </div>
      <div class="text-gray-900 space-x-2">
        <font-awesome-icon icon="fa-solid fa-users" /><slot name="inviteGuests"></slot>
      </div>
    </div>
  </div>

</template>

<script setup>
import { defineProps } from 'vue';

defineProps({
  bgColor: {
    type: String,
    default: 'bg-yellow-100 border-yellow-300',
  },
  txtColor: {
    type: String,
    default: 'text-gray-800',
  }
});
</script>
