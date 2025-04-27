<template>
  <input
    ref="autocompleteInput"
    type="text"
    placeholder="Place name or address"
    @input="handleInputChanged"
  />
  <p class="text-sm" v-if="selectedAddress">
    {{ selectedAddress }}
  </p>
</template>

<script setup>
import { ref, onMounted, defineEmits } from 'vue';
import { Loader } from '@googlemaps/js-api-loader';

const autocompleteInput = ref(null);
const selectedAddress = ref(''); // Stores the full address

let autocomplete = null;

const emit = defineEmits(['update:location']);

onMounted(async () => {
  try {
    const loader = new Loader({
      apiKey: import.meta.env.VITE_GOOGLE_API_KEY,
      libraries: ['places'],
      language: ['en']
    });

    const { Autocomplete } = await loader.importLibrary('places');

    if (window.google?.maps) {
      initAutocomplete(Autocomplete);
    } else {
      console.error('Google Maps API failed to load.');
    }
  } catch (error) {
    console.error('Error loading Google Maps API:', error);
  }
});

const initAutocomplete = (Autocomplete) => {
  if (!autocompleteInput.value) return;

  // Initialize the Google Autocomplete service
  autocomplete = new Autocomplete(autocompleteInput.value, {
    // types: [''], // Focus on places (not addresses)
    // componentRestrictions: { country: 'nl' }, // Optional: Restrict to a specific country
  });

  // Add event listener to handle place selection
  autocomplete.addListener('place_changed', handlePlaceChanged);
};

const handlePlaceChanged = () => {
  const place = autocomplete.getPlace();
  if (place && place.geometry) {
    // console.log(place);
    autocompleteInput.value.value = place.name; // Show only place name in input
    selectedAddress.value = place.formatted_address; // Show full address below

    emit('update:location', {
      val: place.name,
      fullAddress: place.formatted_address,
    });
  } else {
    console.warn('Place details not available');
    selectedAddress.value = '';
  }
};

const handleInputChanged = () => {
  selectedAddress.value = '';

  emit('update:location', {
    val: autocompleteInput.value.value,
    fullAddress: '',
  });
};
</script>
