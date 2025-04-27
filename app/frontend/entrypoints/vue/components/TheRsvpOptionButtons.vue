<template>
  <div class="flex justify-center mt-4 space-x-4">

    <!-- Can't go -->
    <div class="flex flex-col items-center" @click="chooseGuestStatus('no')">
      <div class="border-2 rounded-full p-2 bg-purple-600 border-purple-600 text-gray-200  w-22 h-22 flex flex-col items-center justify-center cursor-pointer hover:(bg-purple-400 text-gray-800)" :class="{'bg-purple-400 !text-gray-800 border-purple-600': currentUserStore.getStatus === 'no'}">
        <font-awesome-icon icon="fa-solid fa-xmark" class="text-3xl"/>
        <p class="text-sm">Can't go</p>
      </div>
    </div>

    <!-- Maybe -->
    <div class="flex flex-col items-center" @click="chooseGuestStatus('maybe')">
      <div class="border-2 rounded-full p-4 bg-purple-600 border-purple-600 text-gray-200 w-22 h-22 flex flex-col items-center justify-center cursor-pointer hover:(bg-purple-400 text-gray-800)" :class="{'bg-purple-400 !text-gray-800 border-purple-600': currentUserStore.getStatus === 'maybe'}">
        <font-awesome-icon icon="fa-solid fa-question" class="text-3xl"/>
        <p class="text-sm">Maybe</p>
      </div>
    </div>

    <!-- Going -->
    <div class="flex flex-col items-center" @click="chooseGuestStatus('yes')">
      <div class="border-2 rounded-full p-4 bg-purple-600 border-purple-600 text-gray-200 w-22 h-22 flex flex-col items-center justify-center cursor-pointer hover:(bg-purple-400 text-gray-800)" :class="{'bg-purple-400 !text-gray-800 border-purple-600': currentUserStore.getStatus === 'yes'}">
        <font-awesome-icon icon="fa-solid fa-check" class="text-3xl"/>
        <p class="text-sm">Going</p>
      </div>
    </div>

  </div>
</template>


<script setup>
import { useModalStore } from '../stores/modalStore';
import { ref } from 'vue';
import { useCurrentUserStore } from '../stores/currentUserStore';

const currentUserStore = useCurrentUserStore();
const modalStore = useModalStore();
const chosenStatus = ref(null);
const emit = defineEmits(['chosenStatus']);

const chooseGuestStatus = (status) => {
  chosenStatus.value = status;

  if (chosenStatus.value) {
    emit('chosenStatus', chosenStatus.value);
    currentUserStore.addGuestStatus(status);
      if (!currentUserStore.isGuest) {
        modalStore.openModal('addGuestToInvite');
      }
    };
};

</script>
