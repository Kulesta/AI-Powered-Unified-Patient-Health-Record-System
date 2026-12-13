<template>
  <div class="p-4 rounded border border-light-outline-variant bg-light-surface-container-low flex flex-col gap-2">
    <div class="flex items-center gap-2">
      <span class="material-symbols-outlined text-title-md" :class="iconColor">{{ icon }}</span>
      <span class="font-label text-label-md" :class="textColor">{{ title }}</span>
    </div>
    <p class="font-body text-body-sm text-light-on-surface-variant">{{ message }}</p>
  </div>
</template>

<script setup>
import { computed } from 'vue';

const props = defineProps({
  type: {
    type: String,
    default: 'insufficient', // 'insufficient', 'refused', 'failed'
  },
  title: { type: String, required: true },
  message: { type: String, required: true },
});

const icon = computed(() => {
  if (props.type === 'insufficient') return 'help';
  if (props.type === 'refused') return 'block';
  return 'error';
});

const iconColor = computed(() => {
  if (props.type === 'insufficient') return 'text-warning';
  if (props.type === 'refused') return 'text-light-error';
  return 'text-light-outline';
});

const textColor = computed(() => {
  if (props.type === 'insufficient') return 'text-warning';
  if (props.type === 'refused') return 'text-light-error';
  return 'text-light-on-surface';
});
</script>