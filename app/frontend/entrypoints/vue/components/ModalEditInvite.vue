<template>
  <div class="p-8 border-2 rounded bg-purple-600 border-purple-600 space-y-4">
    <div>
      <h2 class="text-xl font-semibold text-white">Edit Invite</h2>
      <div>
        <p>Title</p>
        <input type="text" class="border-2 rounded p-2 w-full" />
      </div>

      <div>
        <p>Date and time</p>
        <input type="date" class="border-2 rounded p-2 w-full" />
      </div>

      <div>
        <p>Location</p>
        <input type="text" class="border-2 rounded p-2 w-full" />
      </div>

      <div>
        <p>Details</p>
        <textarea class="border-2 rounded p-2 w-full" rows="4"></textarea>
      </div>
    </div>
  </div>
</template>

<script setup>
</script>
