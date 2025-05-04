<template>
  <!-- Mobile version -->
  <div class="block md:hidden">
    <BaseCard>
      <div class="space-y-4 px-4">
        <div class="space-y-4 flex flex-col items-center">
          <h2 class="text-3xl font-semibold">{{ title }}</h2>
          <CardImageTheme :theme @update:themeUrl="handleThemeUrl"/>
        </div>
        <div>
          <h3 class="text-2xl">{{ formattedDate }}</h3>
          <p class="text-gray-600">{{ formattedTime }}</p>
        </div>

        <div class="space-y-2">
          <div class="flex flex-row space-x-2 items-center">
            <p class="text-sm">Hosted by:</p>
          </div>
          <div class="flex flex-row space-x-2 items-center">
            <div class="w-10 h-10 bg-purple-900 text-white rounded-full flex items-center justify-center">
              <p class="text-base font-semibold">{{ hostInitials }}</p>
            </div>
            <p>{{ hostName }}</p>
          </div>
        </div>

        <div>
          <div v-show="locationAddress" class="flex flex-row space-x-2 items-center">
            <font-awesome-icon icon="fa-solid fa-location-dot" /><p class="text-xl font-semibold"> {{ locationName }}</p>
          </div>
          <p class="text-gray-600"> {{ locationAddress }}</p>
        </div>
        <p class="text-gray-600 whitespace-pre-line"> {{ details }}</p>

        <div class="space-y-2">
          <div class="flex flex-row justify-between items-center">
            <div>
              <p class="text-xl font-semibold">Guests list <span>({{ guests.length }})</span></p>
              <p class="text-sm text-gray-600">{{ formattedGuests }}</p>
            </div>
            <div>
              <p class="border-1 p-2 rounded-4xl border-gray-600 text-gray-800 cursor-pointer text-sm" @click="modalStore.openModal('viewAllGuests')">View All</p>
            </div>
          </div>
          <div class="flex gap-1 cursor-pointer">
            <div v-for="guest, index in formattedGuestsInitials.slice(0, 5)" :key="guest.id" class="w-10 h-10 text-white rounded-full flex items-center justify-center" :class="randomBgColor[index]">
              <p class="text-base">{{ guest }}</p>
            </div>
            <div v-if="guests.length > 5">
              <div class="w-10 h-10 bg-purple-900 text-white rounded-full flex items-center justify-center">
                <p class="text-sm">{{ `+${guests.length - 5}` }}</p>
              </div>
            </div>
          </div>
        </div>

      </div>
    </BaseCard>

    <div v-if="status === 'active'">
      <div v-if="!isHost" class="sticky bottom-0 w-full p-2 block md:hidden">
        <TheRsvpOptionButtons @chosenStatus="handleChosenStatus"/>
      </div>
    </div>
    <div v-else-if="status === 'closed'" class="sticky bottom-0 w-full p-2 block md:hidden">
      <p class="p-2 rounded bg-purple-900 text-base text-white text-center">The RSVP is closed</p>
    </div>
    <div v-else-if="status === 'canceled'" class="sticky bottom-0 w-full p-2 block md:hidden">
      <p class="p-2 rounded bg-purple-900 text-base text-white text-center">This event has been canceled by the host</p>
    </div>

  </div>

  <!-- Desktop version -->
  <div class="hidden md:block">
    <div class="flex flex-row justify-around space-x-8">
      <div class="w-1/2">
        <BaseCard>
          <div class="space-y-6 px-4">

            <div class="space-y-4 flex flex-row justify-between items-center">
              <h2 class="text-4xl font-semibold w-8/10">{{ title }}</h2>
              <TheShareInviteButtons></TheShareInviteButtons>
            </div>

            <div>
              <h3 class="text-2xl">{{ formattedDate }}</h3>
              <p class="text-gray-600 text-xl">{{ formattedTime }}</p>
            </div>

            <div class="space-y-2">
              <div class="flex flex-row space-x-2 items-center">
                <p class="text-sm">Hosted by:</p>
              </div>
              <div class="flex flex-row space-x-2 items-center">
                <div class="w-10 h-10 bg-purple-900 text-white rounded-full flex items-center justify-center">
                  <p class="text-base font-semibold">{{ hostInitials }}</p>
                </div>
                <p>{{ hostName }}</p>
              </div>
            </div>

            <div>
              <div v-show="locationAddress" class="flex flex-row space-x-2 items-center">
                <font-awesome-icon icon="fa-solid fa-location-dot" /><p class="text-xl font-semibold"> {{ locationName }}</p>
              </div>
              <p class="text-gray-600"> {{ locationAddress }}</p>
            </div>
            <p class="text-gray-600 whitespace-pre-line"> {{ details }}</p>

            <div class="space-y-2">
              <div class="flex flex-row justify-between items-center">
                <div>
                  <p class="text-xl font-semibold">Guests list <span>({{ guests.length }})</span></p>
                  <p class="text-sm text-gray-600">{{ formattedGuests }}</p>
                </div>
                <div>
                  <p class="border-1 p-2 rounded-4xl border-gray-600 text-gray-800 cursor-pointer" @click="modalStore.openModal('viewAllGuests')">View All</p>
                </div>
              </div>
              <div class="flex gap-1 cursor-pointer">
                <div v-for="guest, index in formattedGuestsInitials.slice(0, 6)" :key="guest.id" class="w-10 h-10 text-white rounded-full flex items-center justify-center" :class="randomBgColor[index]">
                  <p class="text-base">{{ guest }}</p>
                </div>
                <div v-if="guests.length > 6">
                  <div class="w-10 h-10 bg-purple-900 text-white rounded-full flex items-center justify-center">
                    <p class="text-sm">{{ `+${guests.length - 6}` }}</p>
                  </div>
                </div>
              </div>
            </div>

          </div>
        </BaseCard>
      </div>
      <div class="w-2/6">
        <CardImageTheme :theme/>
          <div v-if="status === 'active'">
            <div v-if="!isHost">
              <TheRsvpOptionButtons @chosenStatus="handleChosenStatus"/>
            </div>
          </div>
          <div v-else-if="status === 'closed'">
            <p class="p-2 rounded bg-purple-900 text-base text-white text-center m-4">The RSVP is closed</p>
          </div>
          <div v-else-if="status === 'canceled'">
            <p class="p-2 rounded bg-purple-900 text-base text-white text-center m-4">This event has been canceled by the host</p>
          </div>
      </div>
    </div>
  </div>

  <!-- Share Invite modal mobile AND desktop -->
  <div v-if="modalStore.modals.shareInvite.isOpen" class="fixed inset-0 z-20 opacity-25" @click="modalStore.closeAllModals">
  <Teleport to="body">
    <div class="fixed top-1/2 left-1/2 transform -translate-x-1/2 -translate-y-1/2 z-10">
      <ModalShareInvite :shareInvite="shareInvite" :txtCopyToClipboard="txtCopyToClipboard" />
    </div>
  </Teleport>
  </div>

  <!-- Add Guest modal mobile AND desktop -->
  <div v-if="modalStore.modals.addGuestToInvite.isOpen" class="fixed inset-0 z-20 opacity-25" @click="modalStore.closeAllModals">
  <Teleport to="body">
    <div class="fixed top-1/2 left-1/2 transform -translate-x-1/2 -translate-y-1/2 z-10 md:w-1/3">
      <ModalAddGuestToInvite :guestStatus="chosenStatus"/>
    </div>
  </Teleport>
  </div>

  <!-- View all guests modal mobile AND desktop -->
  <div v-if="modalStore.modals.viewAllGuests.isOpen" class="fixed inset-0 z-20 opacity-25" @click="modalStore.closeAllModals">
  <Teleport to="body">
    <div class="fixed top-1/2 left-1/2 transform -translate-x-1/2 -translate-y-1/2 z-10 w-9/10 md:w-1/3 h-[75vh]">
      <ModalViewAllGuests :guests="guests" />
    </div>
  </Teleport>
  </div>

  <!-- Edit invite modal mobile AND desktop -->
  <div v-if="modalStore.modals.editInvite.isOpen" class="fixed inset-0 z-20 opacity-25" @click="modalStore.closeAllModals">
  <Teleport to="body">
    <div class="fixed top-1/2 left-1/2 transform -translate-x-1/2 -translate-y-1/2 z-10">
      <ModalEditInvite />
    </div>
  </Teleport>
  </div>
</template>



<script setup>
import { ref, computed } from 'vue';
import { useRoute } from 'vue-router';
import { useModalStore } from '../stores/modalStore';
import { useInviteStore } from '../stores/inviteStore';
import { useCurrentUserStore } from '../stores/currentUserStore';
import BaseCard from './BaseCard.vue';
import CardImageTheme from './CardImageTheme.vue';
import TheRsvpOptionButtons from './TheRsvpOptionButtons.vue';
import TheShareInviteButtons from './TheShareInviteButtons.vue';
import ModalShareInvite from './ModalShareInvite.vue';
import ModalAddGuestToInvite from './ModalAddGuestToInvite.vue';
import ModalViewAllGuests from './ModalViewAllGuests.vue';
import ModalEditInvite from './ModalEditInvite.vue';

const route = useRoute();
const modalStore = useModalStore();
const inviteStore = useInviteStore();
const currentUserStore = useCurrentUserStore();
const chosenStatus = ref(null);

const props = defineProps({
  hostName: String,
  status: String,
  title: String,
  locationName: String,
  locationAddress: String,
  startDate: String,
  endDate: String,
  details: String,
  theme: String,
  shareInvite: {
    type: Function,
    required: true
  },
  txtCopyToClipboard: String
});

const currentUser = currentUserStore.getCurrentUser;
const hasTheCurrentUserAnswered = ref(false);

const emit = defineEmits();

// Get the invite guests from the store

const guests = ref(inviteStore.getGuestsByToken(route.params.token) || []);

const formattedGuests = computed(() => {
  const guestsYes = guests.value.filter(guest => guest.status === 'yes');
  const guestsNo = guests.value.filter(guest => guest.status === 'no');
  const guestsMaybe = guests.value.filter(guest => guest.status === 'maybe');

  return `${guestsYes.length} going • ${guestsMaybe.length} maybe • ${guestsNo.length} declined`;
});

const formattedGuestsInitials = computed(() =>
  guests.value.map(guest => guest.name.charAt(0).toUpperCase())
);

const randomBgColor = computed(() => {
  const colors = [
  'bg-purple-600',
  'bg-blue-600',
  'bg-green-600',
  'bg-red-600',
  'bg-yellow-600',
  'bg-pink-600'
];

  return colors;
});


// Computed proerties to handle current user roles (guest or host)
// const isHost = computed(() => {
//   return props.currentUser.isHost;
// });

// const isGuest = computed(() => {
//   return props.currentUser.isGuest;
// });

// // computed properties to handle host icon
const hostInitials = computed(() => {
  return props.hostName[0].toUpperCase();
});

const isHost = ref(currentUserStore.isHost)
const isGuest = ref(currentUserStore.isGuest)
const userStatus = computed(() => currentUserStore.getStatus);  // Use getter for reactivity


// Function and computed properties to format the date and time
const isSameDay = (date1, date2) => {
    return (
      date1.getUTCFullYear() === date2.getUTCFullYear() &&
      date1.getUTCMonth() === date2.getUTCMonth() &&
      date1.getUTCDate() === date2.getUTCDate()
    );
};

const formattedDate = computed(() => {
  const formatUTCDateWithHour = (date) => {
    return date.toLocaleString('en-US', {
      weekday: 'short',
      month: 'short',
      day: '2-digit',
      hour: '2-digit',
      minute: '2-digit',
      hour12: true,
      timeZone: 'UTC'
    });
  };

  const formatUTCDateNoHour = (date) => {
    return date.toLocaleString('en-US', {
      weekday: 'short',
      month: 'short',
      day: '2-digit',
      timeZone: 'UTC'
    });
  };

  const startDate = new Date(props.startDate);
  const endDate = props.endDate ? new Date(props.endDate) : null;

  if (endDate && !isSameDay(startDate, endDate)) {
    return `${formatUTCDateWithHour(startDate)} - ${formatUTCDateWithHour(endDate)}`;
  } else {
    return formatUTCDateNoHour(startDate);
  }
});

const formattedTime = computed(() => {
  const formatUTCTime = (date) => {
    return date.toLocaleString('en-US', {
      hour: '2-digit',
      minute: '2-digit',
      hour12: true,
      timeZone: 'UTC'
    });
  };

  const startDate = new Date(props.startDate);
  const endDate = props.endDate ? new Date(props.endDate) : null;

  if (endDate && isSameDay(startDate, endDate)) {
    return `${formatUTCTime(startDate)} - ${formatUTCTime(endDate)}`;
  } else if (endDate && !isSameDay(startDate, endDate)){
    return;
  } else {
    return formatUTCTime(startDate);
  }
});

// Function to handle the theme URL
const handleThemeUrl = (themeUrl) => {
  emit('update:themeUrl', themeUrl);
};

// Function to handle the chosen status from the TheRsvpOptionButtons component
const handleChosenStatus = (status) => {
  chosenStatus.value = status;
  if (isGuest.value) {
    const guestId = Number(localStorage.getItem(`invito_${route.params.token}_guest_id`))
    updateGuestStatus(guestId, chosenStatus.value)
  }
};

// Function to update the guest status for an existing guest
const updateGuestStatus = (guestId, status) => {
  fetch(`/api/invites/${route.params.token}`, {
    method: 'PATCH',
    headers: {
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({
      invite: {
        guest: {
          id: guestId,
          status: status,
        }
      }
    }),
  })
    .then((response) => response.json())
    .then((data) => {
      // update the guest status in the store
      const updatedGuest = data;
      const guests = inviteStore.getGuestsByToken(route.params.token);
      const index = guests.findIndex(g => g.id === updatedGuest.id);
      if (index !== -1) {
        guests[index].status = updatedGuest.status;
      }
      // console.log('Success:', data);
    })
    .catch((error) => {
      console.error('Error:', error);
    });
};
</script>
