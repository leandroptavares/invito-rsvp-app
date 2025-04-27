<template>
  <img :src="findImageTheme(theme)" class="rounded-lg"/>
</template>

<script setup>
defineProps({
  theme: {
    type: String,
    required: true
  }
});

const emit = defineEmits();

function findImageTheme(theme) {
  const themes = {
    purple: '/images/purple_theme.jpg',
    giraffe: '/images/giraffe.png',
    saveTheDate: '/images/save_the_date.png',
    gameDay: '/images/game_day.png'
  };

  emit('update:themeUrl', themes[theme]);
  return themes[theme]
}
</script>
