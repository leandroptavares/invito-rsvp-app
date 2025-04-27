<template>
  <div v-if="invite" class="flex flex-col">
    <CardInviteDetails :hostName="invite.host_name" :title="invite.title" :startDate="invite.start_date" :endDate="invite.end_date" :locationName="invite.location_name" :locationAddress="invite.location_address" :details="invite.details" :theme="invite.theme" :shareInvite="shareInvite" @update:themeUrl="handleThemeUrl" :txtCopyToClipboard="txtCopyToClipboard"/>
  </div>
</template>

<script setup>
import { computed, ref, onMounted, onBeforeUnmount } from 'vue';
import { useRoute } from 'vue-router'
import { useHead } from '@unhead/vue';
import CardInviteDetails from '../components/CardInviteDetails.vue';
import { useCurrentUserStore } from '../stores/currentUserStore';

const route = useRoute()
const invite = ref(null)
const currentUserStore = useCurrentUserStore()

// Functions to check if the user is a host or guest
// const currentUser = ref({
//   isHost: false,
//   isGuest: false,
//   status: null
// })

// const checkCurrentUser = () => {
//   const hostUser = localStorage.getItem(`invito_${route.params.token}_host_id`)
//   const guestUser = localStorage.getItem(`invito_${route.params.token}_guest_id`)

//   if (hostUser && Number(hostUser) === invite.value.host_id) {
//     currentUser.value.isHost = true
//   } else {
//     currentUser.value.isHost = false
//   }

//   if (guestUser) {
//     currentUser.value.isGuest = true
//     getCurrentUserStatus(guestUser)
//   } else {
//     currentUser.value.isGuest = false
//   }
// }

// const getCurrentUserStatus = (userId) => {
//   const user = invite.value.guests.find(guest => guest.id === Number(userId))
//   currentUser.value.status = user.status
// }

// Fetch the invite details using the token from the URL
onMounted(() => {
  fetch(`/api/invites/${route.params.token}.json`)
    .then(response => response.json())
    .then(data => {
      // console.log('Fetched invite data:', data)
      invite.value = data
      currentUserStore.checkCurrentUser(route)
      updateMetaTags()
    })
    .catch(error => console.error('Error fetching invite:', error))
})

onBeforeUnmount(() => {
  currentUserStore.resetCurrentUser()
})

// Function and ref to handle the theme URL
const InvitethemeImageUrl = ref(null);

const handleThemeUrl = (themeUrl) => {
  InvitethemeImageUrl.value = themeUrl;
};

// Function to update the meta tags for SEO
const updateMetaTags = () => {
  useHead({
    title: `You're invited: ${invite.value.title}`,
    meta: [
      { name: 'description', content: invite.value.details },
      { property: 'og:title', content: `You're invited: ${invite.value.title}` },
      { property: 'og:description', content: invite.value.details },
      { property: 'og:image', content: InvitethemeImageUrl.value || '/images/purple_theme.jpg' },
      { property: 'og:url', content: `${window.location.origin}/invite/${invite.value.token}` }
    ]
  });
};

// Share invite functions
const baseUrl = window.location.origin;
const inviteUrl = computed(() => {
  if (invite.value) {
    return `${baseUrl}/invite/${invite.value.token}`;
  }
});

const shareInvite = (actionType) => {
  switch (actionType) {
    case 'copy':
      copyInviteLink();
      break;
    case 'whatsapp':
      shareInviteOnWhatsApp();
      break;
    default:
      shareInviteDefault();
  }
};

const shareInviteOnWhatsApp = () => {
  // console.log('Sharing invite on WPP:', inviteUrl.value);

  const message = encodeURIComponent(`You're invited to ${invite.value.title}! \nInfo & RSVP here: ${inviteUrl.value}`);

  const whatsappUrl = `https://web.whatsapp.com/send?text=${message}`;

  window.open(whatsappUrl, '_blank');
}

const txtCopyToClipboard = ref('Copy link');

const copyInviteLink = () => {
  navigator.clipboard.writeText(inviteUrl.value)
    .then(() => {
      // console.log('Invite link copied to clipboard:', inviteUrl.value);
    })
    .catch(err => {
      console.error('Failed to copy invite link:', err);
    });

  txtCopyToClipboard.value = 'Copied!'
  setTimeout(() => {
    txtCopyToClipboard.value = 'Copy link'
  }, 1000);
};

const shareInviteDefault = () => {
  console.log('Sharing invite default:', inviteUrl.value);

  navigator.share({
    title: `You're invited: ${invite.value.title}`,
    text: invite.value.details,
    url: inviteUrl.value
  })
}

</script>
