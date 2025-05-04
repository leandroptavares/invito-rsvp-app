<template>
  <div class="p-8 border-2 rounded bg-purple-600 border-purple-600 space-y-4 h-full">
    <div>
      <h2 class="text-xl font-semibold text-white">All Guests</h2>
      <div class="flex items-center space-x-2 text-sm text-gray-200">
        <span
          class="cursor-pointer p-2"
          :class="{ 'border-b-2': chosenFilter === 'all' }"
          @click="chosenFilter = 'all'"
        >
          {{ `All (${guests.length})` }}
        </span>

        <span
          class="cursor-pointer p-2"
          :class="{ 'border-b-2': chosenFilter === 'yes' }"
          @click="chosenFilter = 'yes'"
        >
          {{ `Going (${guestsYes.length})` }}
        </span>

        <span
          class="cursor-pointer p-2"
          :class="{ 'border-b-2': chosenFilter === 'maybe' }"
          @click="chosenFilter = 'maybe'"
        >
          {{ `Maybe (${guestsMaybe.length})` }}
        </span>

        <span
          class="cursor-pointer p-2"
          :class="{ 'border-b-2': chosenFilter === 'no' }"
          @click="chosenFilter = 'no'"
        >
          {{ `Can't go (${guestsNo.length})` }}
        </span>

      </div>
    </div>

    <BaseCard class="max-h-[50vh] overflow-y-auto pr-2">
    <div v-if="filteredGuests.length > 0">
      <ul>
        <li v-for="guest, index in filteredGuests" :key="guest.id" class="py-2">
          <div class="flex items-center space-x-4">
            <div class="w-10 h-10 text-white rounded-full flex items-center justify-center" :class="randomBgColor[index % randomBgColor.length]">
              <p class="text-base">{{ guest.name[0].toUpperCase() }}</p>
            </div>
            <span>{{ guest.name }}</span>
          </div>
        </li>
      </ul>
    </div>
    <div v-else>
      <p class="text-gray-500">No guests found.</p>
    </div>
    </BaseCard>

  </div>
</template>

<script setup>
import BaseCard from './BaseCard.vue';
import { computed, ref } from 'vue';

const props = defineProps({
  guests: {
    required: true
  }
});

const chosenFilter = ref('all');

const filteredGuests = computed(() => {
  if (chosenFilter.value === 'yes') {
    return guestsYes.value;
  } else if (chosenFilter.value === 'no') {
    return guestsNo.value;
  } else if (chosenFilter.value === 'maybe') {
    return guestsMaybe.value;
  }

  return props.guests;
});
const guestsYes = computed(() => {
  return props.guests.filter(guest => guest.status === 'yes');
});
const guestsNo = computed(() => {
  return props.guests.filter(guest => guest.status === 'no');
});
const guestsMaybe = computed(() => {
  return props.guests.filter(guest => guest.status === 'maybe');
});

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

</script>
