<template>
  <div class="p-8 border-2 rounded bg-purple-600 border-purple-600 space-y-4">
    <h3 class="text-xl font-semibold text-gray-200">Share this invite:</h3>
    <div class="flex justify-around space-x-4">

      <div class="flex flex-col items-center">
        <div class="border-2 p-2 rounded-full bg-white border-white w-16 h-16 flex flex-col items-center justify-center cursor-pointer hover:(bg-gray-300 border-gray-300)" @click="shareInvite('copy')">
          <font-awesome-icon icon="fa-solid fa-link" class="text-2xl text-black cursor-pointer" />
        </div>
        <p class="text-sm  text-gray-200">{{txtCopyToClipboard}}</p>
      </div>

      <div class="flex flex-col items-center space-y-2">
        <div class="flex flex-col items-center">
          <div class="border-2 p-2 rounded-full bg-green-500 border-green-500 w-16 h-16 flex flex-col items-center justify-center cursor-pointer hover:(bg-green-600 border-green-600)" @click="shareInvite('whatsapp')">
            <font-awesome-icon icon="fa-brands fa-whatsapp" class="text-2xl text-white cursor-pointer" />
          </div>
          <p class="text-sm text-gray-200">WhatsApp</p>
        </div>
      </div>

      <div class="flex flex-col items-center space-y-2">
        <div class="flex flex-col items-center">
          <div class="border-2 p-2 rounded-full bg-black border-black w-16 h-16 flex flex-col items-center justify-center cursor-pointer hover:(bg-gray-800 border-gray-800)" @click="shareInvite('default')">
            <font-awesome-icon icon="fa-solid fa-arrow-up-from-bracket" class="text-2xl text-white cursor-pointer" />
          </div>
          <p class="text-sm  text-gray-200">More</p>
        </div>
      </div>

    </div>
  </div>
</template>


<script setup>

defineProps({
  shareInvite: {
    type: Function,
    required: true
  },
  txtCopyToClipboard: {
    type: String,
    default: 'Copy link'
  }
})

</script>
