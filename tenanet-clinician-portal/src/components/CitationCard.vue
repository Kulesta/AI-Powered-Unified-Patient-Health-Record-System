<template>
  <span class="inline-block px-2 py-0.5 rounded bg-info-container text-on-info-container font-mono text-mono-sm cursor-pointer hover:bg-info-container/70 transition-colors" @click="$emit('click', citation)">
    [Source: {{ citation.type }} #{{ citation.id }}, {{ citation.date }}]
  </span>
</template>

<script setup>
defineProps({
  citation: {
    type: Object,
    required: true
  }
});
defineEmits(['click']);
</script>