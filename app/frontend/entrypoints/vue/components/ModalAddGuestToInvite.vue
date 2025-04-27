<template>
  <div class="p-8 border-2 rounded bg-purple-600 border-purple-600 space-y-4">
    <div class="flex flex-col space-y-2">
      <label class="text-gray-200">Tell the host who you are</label>
      <p class="text-sm text-gray-200">Name:</p>
      <input type="text" maxlength="50" placeholder="E.g. Travis Kelce" v-model.trim="guestName.val" :class="{'border-red-400': !guestName.isValid, 'bg-red-50': !guestName.isValid}"/>
      <p v-if="!guestName.isValid" class="text-red-500 text-xs">Guest name can't be blank</p>
      <p class="text-sm text-gray-200">Email:</p>
      <input type="email" placeholder="travis.kelce@example.com" v-model="guestEmail.val" :class="{'border-red-400': !guestEmail.isValid, 'bg-red-50': !guestEmail.isValid}"/>
      <p v-if="!guestEmail.isValid" class="text-red-500 text-xs">Add a valid email</p>
    </div>

    <div class="flex justify-center mt-4">
      <BaseButton @click="submitCreateGuestFields">Confirm</BaseButton>
    </div>
  </div>

</template>

<script setup>
import { ref } from 'vue';
import BaseButton from './BaseButton.vue';
import { useRoute, useRouter } from 'vue-router';
import { useModalStore } from '../stores/modalStore';
import { useInviteStore } from '../stores/inviteStore';
import { useCurrentUserStore } from '../stores/currentUserStore';

const props = defineProps({
  guestStatus: {
    type: String,
    required: true
  }
});

const route = useRoute();
const router = useRouter();
const modalStore = useModalStore();
const inviteStore = useInviteStore();
const currentUserStore = useCurrentUserStore();

const guestName = ref({
  val: '',
  isValid: true
});
const guestEmail = ref({
  val: '',
  isValid: true
});

const validateGuestName = () => {
  guestName.value.isValid = guestName.value.val !== '';
};

const validateGuestEmail = () => {
  guestEmail.value.isValid = (guestEmail.value.val !== '' &&  guestEmail.value.val.includes('@'));
};

function submitCreateGuestFields() {
  validateGuestName();
  validateGuestEmail();

  if (guestName.value.isValid && guestEmail.value.isValid) {
    createGuest();
  }
}

function createGuest() {
  fetch(`/api/invites/${route.params.token}`, {
    method: 'PATCH',
    headers: {
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({
      invite: {
        guest: {
          name: guestName.value.val,
          email: guestEmail.value.val,
          status: currentUserStore.getStatus,
        }
      }
    }),
  })
    .then((response) => response.json())
    .then((data) => {
      // console.log('Success:', data);
      inviteStore.addNewGuestToInvite(route.params.token, data);
      modalStore.closeAllModals();
      localStorage.setItem(`invito_${route.params.token}_guest_id`, data.id);
      router.go(0)
    })
    .catch((error) => {
      console.error('Error:', error);
    });
}

</script>
