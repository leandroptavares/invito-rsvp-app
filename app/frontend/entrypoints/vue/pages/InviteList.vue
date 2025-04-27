<template>
  <div class="md:(w-5/10 mx-auto)">
    <div class="flex items-center justify-around mb-4">
      <p class="cursor-pointer p-2 border-1 border-gray-500 rounded-4xl text-gray-500" @click="invites=inviteStore.currentUserInvites.all" :class="{ 'border-2 !border-purple-900 !text-white bg-purple-900': chosenFilter === 'all' }">All ({{ inviteStore.currentUserInvites.all.length }})</p>
      <p class="cursor-pointer p-2 border-1 border-gray-500 rounded-4xl text-gray-500" @click="invites=inviteStore.currentUserInvites.asHost" :class="{ 'border-2 !border-purple-900 !text-white bg-purple-900': chosenFilter === 'asHost'}">Hosting ({{ inviteStore.currentUserInvites.asHost.length }})</p>
      <p class="cursor-pointer p-2 border-1 border-gray-500 rounded-4xl text-gray-500" @click="invites=inviteStore.currentUserInvites.asGuest" :class="{ 'border-2 !border-purple-900 !text-white bg-purple-900': chosenFilter === 'asGuest'}">As Guest ({{ inviteStore.currentUserInvites.asGuest.length }})</p>
    </div>
    <div v-if="invites.length !== 0" class="space-y-4">
      <div v-for="invite in invites" :key="invite.id">
        <BaseCard>
          <CardInviteSummary>
            <template #inviteTitle>
              <RouterLink :to="`/invites/${invite.token}`"><span>{{ invite.title }}</span></RouterLink>
            </template>
            <template #inviteDate>
              <span>{{ new Date(invite.start_date).toLocaleString('en-US', {
                      timeZone: 'UTC',
                      // weekday: 'short',
                      // year: 'numeric',
                      month: 'short',
                      day: 'numeric',
                      // hour: 'numeric',
                      // minute: '2-digit'
                    }) }}
              </span>
            </template>
            <template #inviteGuests>
              <span>{{ invite.guests.length }}</span>
            </template>
            <template #inviteHostInitial>
              <span>{{ invite.host.name[0].toUpperCase() }}</span>
            </template>
            <template #inviteHost>
              <span>{{ invite.host.name }}</span>
            </template>
          </CardInviteSummary>
        </BaseCard>
      </div>
    </div>
    <div v-else>
      <BaseCard>
        <p class="text-gray-400">The invites list is empty</p>
      </BaseCard>
    </div>
  </div>
</template>


<script setup>
import { useInviteStore } from '../stores/inviteStore.js';
import { RouterLink } from 'vue-router';
import { ref, computed } from 'vue';
import BaseCard from '../components/BaseCard.vue';
import CardInviteSummary from '../components/CardInviteSummary.vue';


const inviteStore = useInviteStore();
const invites = ref(inviteStore.currentUserInvites.all);

const chosenFilter = computed(() => {
  if (invites.value === inviteStore.currentUserInvites.all) {
    return 'all';
  } else if (invites.value === inviteStore.currentUserInvites.asHost) {
    return 'asHost';
  } else if (invites.value === inviteStore.currentUserInvites.asGuest) {
    return 'asGuest';
  }
  return 'all';
});

</script>
