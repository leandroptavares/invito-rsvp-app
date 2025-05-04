<template>
  <div v-if="invite" class="flex flex-col">
    <CardInviteDetails :hostName="invite.host_name" :title="invite.title" :status="invite.status ":startDate="invite.start_date" :endDate="invite.end_date" :locationName="invite.location_name" :locationAddress="invite.location_address" :details="invite.details" :theme="invite.theme" :shareInvite="shareInvite" @update:themeUrl="handleThemeUrl" :txtCopyToClipboard="txtCopyToClipboard"/>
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

// Fetch the invite details using the token from the URL
onMounted(() => {
  fetch(`/api/invites/${route.params.token}.json`)
    .then(response => response.json())
    .then(data => {
      // console.log('Fetched invite data:', data)
      invite.value = data
      currentUserStore.checkCurrentUser(route)
    })
    .catch(error => console.error('Error fetching invite:', error))
})

onBeforeUnmount(() => {
  currentUserStore.resetCurrentUser()
})

// Function and ref to handle the theme URL
const InviteThemeImageUrl = ref(null);

const handleThemeUrl = (themeUrl) => {
  InviteThemeImageUrl.value = themeUrl;
};

// Track meta tags in a computed during setup
const headData = computed(() => {
  if (!invite.value) return null

  const imageUrl = InviteThemeImageUrl.value
    ? `${window.location.origin}${InviteThemeImageUrl.value}`
    : `${window.location.origin}/images/purple_theme.jpg`

  return {
    meta: [
      { name: 'description', content: invite.value.details },
      { property: 'og:title', content: `You're invited: ${invite.value.title}` },
      { property: 'og:description', content: invite.value.details },
      { property: 'og:image', content: imageUrl },
      { property: 'og:url', content: `${window.location.origin}/invites/${invite.value.token}` }
    ]
  }
})

// Apply head tags *immediately in setup*, reactively
useHead(headData)



// Share invite functions
const baseUrl = window.location.origin;
const inviteUrl = computed(() => {
  if (invite.value) {
    return `${baseUrl}/invites/${invite.value.token}`;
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
  const message = encodeURIComponent(`You're invited to ${invite.value.title}! \nInfo & RSVP here: ${inviteUrl.value}`);

  const whatsappUrl = `https://web.whatsapp.com/send?text=${message}`;

  window.open(whatsappUrl, '_blank');
}

const txtCopyToClipboard = ref('Copy link');

const copyInviteLink = () => {
  navigator.clipboard.writeText(inviteUrl.value)
    .then(() => {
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
