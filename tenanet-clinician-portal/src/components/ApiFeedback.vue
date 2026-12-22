<template>
  <div v-if="loading" class="px-4 py-3 text-body-sm text-light-on-surface-variant" role="status">
    Loading {{ label }}…
  </div>
  <div v-else-if="error" class="px-4 py-3 rounded bg-light-error-container text-light-on-error-container text-body-sm" role="alert">
    {{ error.message }}
    <span v-if="error.code"> ({{ error.code }})</span>
    <span v-if="error.requestId" class="block font-mono text-mono-sm">Request ID: {{ error.requestId }}</span>
    <pre v-if="error.details" class="mt-2 overflow-auto whitespace-pre-wrap break-words text-xs">{{ JSON.stringify(error.details, null, 2) }}</pre>
  </div>
  <div v-else-if="empty" class="px-4 py-3 text-body-sm text-light-on-surface-variant">
    No {{ label }} available.
  </div>
</template>

<script setup>
defineProps({
  loading: { type: Boolean, default: false },
  error: { type: Object, default: null },
  empty: { type: Boolean, default: false },
  label: { type: String, default: 'records' },
})
</script>
