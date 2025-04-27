<template>
  <div class="p-4">
    <Carousel v-bind="carouselConfig" >
      <Slide v-for="(theme, index) in themes" :key="index">
        <div class="flex flex-col items-center" @click="choosenTheme(theme)" :class="{' rounded border-3 border-purple-800': selectedTheme === theme.name}">
          <div v-if="theme.value" class="w-52 h-52 object-cover rounded">
            <img :src="theme.value" alt="Theme image" class="object-cover rounded cursor-pointer"/>
          </div>
        </div>
      </Slide>

      <template #addons>
        <div>
          <Navigation />
          <Pagination />
        </div>
      </template>
    </Carousel>
  </div>
</template>





<script setup>
import { ref, defineEmits } from 'vue';
import { Carousel, Slide, Navigation, Pagination } from 'vue3-carousel';
import 'vue3-carousel/dist/carousel.css';

const themes = ref([
  { name: 'purple', value: '/images/purple_theme.jpg' },
  { name: 'giraffe', value: '/images/giraffe.png' },
  { name: 'saveTheDate', value: '/images/save_the_date.png' },
  { name: 'gameDay', value: '/images/game_day.png' },
]);

const emit = defineEmits(['update:theme']);
const selectedTheme = ref(themes.value[0].name);;

const choosenTheme = (theme) => {
  selectedTheme.value = theme.name;
  emit('update:theme', theme.name);
};

const carouselConfig = ref({
  itemsToShow: 1,
  wrapAround: true
});
</script>
