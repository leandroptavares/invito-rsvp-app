<template>
  <form @submit.prevent="submitCreateInviteForm" @keydown.enter="handleEnterKey">
    <div class="flex flex-col md:(w-5/10 mx-auto)">
      <p v-if="currentStep <= 6" class="text-sm mb-4">Step <span>{{ currentStep }}</span> of 6</p>

      <div v-show="currentStep === 1" class="flex flex-col space-y-2">
        <label for="details">Tell your guests who's hosting</label>
        <p class="text-sm">Name:</p>
        <input type="text" maxlength="50" placeholder="E.g. Taylor Swift" v-model="hostName.val" :class="{'border-red-400': !hostName.isValid, 'bg-red-50': !hostName.isValid}"/>
        <p v-if="!hostName.isValid" class="text-red-500 text-xs">Host name can't be blank</p>
        <p class="text-sm">Email:</p>
        <input type="email" placeholder="taylor.swift@example.com" v-model="hostEmail.val" :class="{'border-red-400': !hostEmail.isValid, 'bg-red-50': !hostEmail.isValid}"/>
        <p v-if="!hostEmail.isValid" class="text-red-500 text-xs">Add a valid email</p>
      </div>

      <div v-show="currentStep === 2" class="flex flex-col space-y-2">
        <label for="title">Add a title to your invite</label>
        <input type="text" maxlength="50" placeholder="E.g. My B-day party" v-model="title.val" :class="{'border-red-400': !title.isValid, 'bg-red-50': !title.isValid}"/>
        <div class="flex justify-end">
          <p class="text-xs">{{ titleMaxLengthCounter }}</p>
        </div>
        <p v-if="!title.isValid" class="text-red-500 text-xs">Title must be between 4 and 50 characters long.</p>
      </div>

      <div v-show="currentStep === 3" class="flex flex-col space-y-2">
        <label for="date">Set date and time</label>

        <flat-pickr v-model="startDate.val" placeholder="Start date" :config="flatPickrConfig" :class="{'border-red-400': !startDate.isValid, 'bg-red-50': !startDate.isValid}"/>
        <p v-if="!startDate.isValid" class="text-red-500 text-xs">Choose a start date greater than today.</p>

        <flat-pickr v-model="endDate.val" placeholder="End date (optional)" :config="flatPickrEndDateConfig" :class="{'border-red-400': !endDate.isValid, 'bg-red-50': !endDate.isValid}"/>
        <p v-if="!endDate.isValid" class="text-red-500 text-xs">Choose an end date greater than start date.</p>
      </div>

      <div v-show="currentStep === 4" class="flex flex-col space-y-2">
        <label for="title">Choose a location (optional)</label>
        <InputSearchLocation @update:location="handleLocationUpdate" />
        <p v-if="!location.isValid" class="text-red-500 text-xs">Add a valid location.</p>
      </div>

      <div v-show="currentStep === 5" class="flex flex-col space-y-2">
        <label for="details">Add more details (optional)</label>
        <textarea class="text-lg w-full" v-model="details.val"></textarea>
      </div>

      <div v-show="currentStep === 6" class="flex flex-col space-y-2">
        <InputSelectTheme @update:theme="handleThemeUpdate" />
      </div>

      <!-- Back and Next arrow buttons -->
      <div class="flex justify-between space-x-2 mt-2">
        <font-awesome-icon
          :class="{
            'opacity-0': !isPreviousButtonVisible,
            'opacity-100': isPreviousButtonVisible,
            'cursor-auto': !isPreviousButtonVisible,
            'cursor-pointer': isPreviousButtonVisible
          }"
          icon="fa-solid fa-circle-arrow-left"
          class="text-4xl text-purple-900"
          @click="previousStep"
        />

        <font-awesome-icon
          :class="{
            'opacity-0': !isNextButtonVisible,
            'opacity-100': isNextButtonVisible,
            'cursor-auto': !isNextButtonVisible,
            'cursor-pointer': isNextButtonVisible
          }"
          icon="fa-solid fa-circle-arrow-right"
          class="text-4xl text-purple-900"
          @click="nextStep"
        />
      </div>

      <div v-show="isFormComplete" class="flex justify-center mt-4">
        <BaseButton>Confirm</BaseButton>
      </div>

    </div>
  </form>
</template>

<script setup>
import { useInviteStore } from '../stores/inviteStore';
import { ref, computed, watch } from 'vue';
import { useRouter } from 'vue-router';
import BaseButton from '../components/BaseButton.vue';

import flatPickr from 'vue-flatpickr-component';
import 'flatpickr/dist/flatpickr.css';

import InputSearchLocation from '../components/InputSearchLocation.vue';
import InputSelectTheme from '../components/InputSelectTheme.vue';

const title = ref({
  val: '',
  isValid: true
});
const titleMaxLength = ref(50);
const titleMaxLengthCounter = computed(() => {
  return titleMaxLength.value - title.value.val.length;
});

const location = ref({
  val: '',
  fullAddress: '',
  isValid: true
});
const startDate = ref({
  val: '',
  isValid: true
});
const endDate = ref({
  val: '',
  isValid: true
});
const details = ref({
  val: '',
  isValid: true
});
const theme = ref({
  val: 'purple', // default theme
  isValid: true
});

const hostName = ref({
  val: '',
  isValid: true
});

const hostEmail = ref({
  val: '',
  isValid: true
});


let currentStep = ref(1);

// Flatpickr config for start date and end date;

const flatPickrConfig = ref({
      enableTime: true,
      minDate: new Date().fp_incr(1),
      time_24hr: true,
      disableMobile: "true"
    });

const flatPickrEndDateConfig = ref({
  ...flatPickrConfig.value,
  minDate: new Date(flatPickrConfig.value.minDate),
});

watch(() => startDate.value.val, (newVal) => {
  flatPickrEndDateConfig.value.minDate = new Date(newVal);
}); // Update end date min date when start date changes



const handleLocationUpdate = (updatedLocation) => {
  location.value.val = updatedLocation.val;
  location.value.fullAddress = updatedLocation.fullAddress;
};

const handleThemeUpdate = (updatedTheme) => {
  theme.value.val = updatedTheme;
};


const nextStep = () => {
  if (isTheFieldValid(currentStep.value)) {
    if(currentStep.value < 6) {
      currentStep.value++;
    }
  }
}

const previousStep = () => {
  if (currentStep.value > 1) {
    currentStep.value--;
  }
}

const isTheFieldValid = (step) => {
  switch(step) {
    case 1:
      return validateHost();
    case 2:
      return validateTitle();
    case 3:
      return validateDate();
    case 4:
      return true;
    case 5:
      return true;
    case 6:
      return true;
  }
}

const validateTitle = () => {
  if (title.value.val !== '' && title.value.val.length > 3 && title.value.val.length < 50) {
    title.value.isValid = true;
    return true;
  } else {
    title.value.isValid = false;
    return false;
  }
}

const validateDate = () => {
  if (startDate.value.val) {
    const currentDate = new Date();

    const formattedStartDate = startDate.value.val.replace(" ", "T");
    const selectedStartDate = new Date(formattedStartDate);

    if (selectedStartDate >= currentDate) {
      startDate.value.isValid = true;

      if (endDate.value.val) {
        const formattedEndDate = endDate.value.val.replace(" ", "T");
        const selectedEndDate = new Date(formattedEndDate);

        if (selectedEndDate > selectedStartDate) {
          endDate.value.isValid = true;
          return true;

        } else {
          endDate.value.isValid = false;
          return false;
        }
      } else {
        return true;
      }

    } else {
      startDate.value.isValid = false;
      return false;
    }
  } else {
    startDate.value.isValid = false;
    return false;
  }
}

const validateHost = () => {
  if (hostName.value.val !== '' && hostName.value.val.length <= 50){
    hostName.value.isValid = true;
  } else {
    hostName.value.isValid = false;
  }

  if (hostEmail.value.val !== '' && hostEmail.value.val.includes('@')) {
    hostEmail.value.isValid = true;
  } else {
    hostEmail.value.isValid = false;
  }

  if (hostName.value.isValid && hostEmail.value.isValid) {
    return true;
  } else {
    return false;
  }
}


const isNextButtonVisible = computed(() => {
  return currentStep.value < 6 ? 1 : 0;
});

const isPreviousButtonVisible = computed(() => {
  return currentStep.value > 1 ? 1 : 0;
});

const isFormComplete = computed(() => {
  return [title, startDate, hostName, hostEmail].every(field => field.value.val !== '') && currentStep.value === 6;
});

const convertedStartDate = computed(() => {
  const localStartDate = `${startDate.value.val}Z`;
  return new Date(localStartDate).toISOString();
});

const convertedEndDate = computed(() => {
  if (endDate.value.val) {
    const localEndDate = `${endDate.value.val}Z`;
    return new Date(localEndDate).toISOString();
  }
});

const store = useInviteStore();
const router = useRouter();

function submitCreateInviteForm() {
  createInvite();
}

function createInvite() {
  fetch('api/invites', {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({
      invite: {
        title: title.value.val.trim(),
        start_date: startDate.value.val,
        end_date: endDate.value.val,
        location_name: location.value.val,
        location_address: location.value.fullAddress,
        details: details.value.val,
        theme: theme.value.val,
        host: {
          name: hostName.value.val,
          email: hostEmail.value.val,
        }
      }
    }),
  })
  .then((response) => response.json())
  .then((data) => {
    console.log('Success:', data);
    store.addInvite(data);
    localStorage.setItem(`invito_${data.token}_host_id`, data.host_id);
    router.push(`/invites/${data.token}`);
  })
  .catch((error) => {
    console.error('Error:', error);
  });
}

function handleEnterKey(event) {
  if (event.key === 'Enter' && event.target.tagName !== 'TEXTAREA') {
    event.preventDefault();
  }
}
</script>
