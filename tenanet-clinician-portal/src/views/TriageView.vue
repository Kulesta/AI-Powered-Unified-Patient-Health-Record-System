<template>
  <AppLayout role="triage">
    <header class="px-6 py-4 border-b border-light-outline-variant bg-light-surface-container-lowest">
      <h1 class="font-headline text-headline-md text-light-on-surface">Triage and Vital Signs</h1>
      <p class="font-body text-body-sm text-light-on-surface-variant">Queue transitions and triage-specific notes are not submitted here because their request schemas are not defined.</p>
    </header>
    <ApiResourcePanel endpoint="/queue" title="Current queue" label="queue entries" />
    <form class="mx-6 mb-6 grid max-w-3xl gap-4 rounded border border-light-outline-variant bg-light-surface-container-lowest p-5 md:grid-cols-2" @submit.prevent="saveVitals">
      <h2 class="font-headline text-title-md md:col-span-2">Record encounter vital signs</h2>
      <label class="md:col-span-2"><span class="mb-1 block text-body-sm">Encounter UUID</span><input v-model.trim="encounterId" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
      <label v-for="measurement in measurements" :key="measurement.type"><span class="mb-1 block text-body-sm">{{ measurement.type }} ({{ measurement.unit }})</span><input v-model.number="measurement.value" required type="number" step="any" class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
      <button :disabled="loading" class="justify-self-start rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ loading ? 'Saving…' : 'Save vital signs' }}</button>
      <ApiFeedback :loading="loading" :error="error" label="vital signs" />
      <p v-if="result !== null" class="text-body-sm md:col-span-2" role="status">Vital signs recorded<span v-if="result.id">: {{ result.id }}</span>.</p>
    </form>
  </AppLayout>
</template>

<script setup>
import { reactive, ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiResourcePanel from '@/components/ApiResourcePanel.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'

const encounterId = ref('')
const measurements = reactive([
  { type: 'temperature', value: null, unit: 'Cel' },
  { type: 'heart_rate', value: null, unit: 'beats/min' },
  { type: 'blood_pressure_systolic', value: null, unit: 'mmHg' },
  { type: 'blood_pressure_diastolic', value: null, unit: 'mmHg' },
])
const loading = ref(false)
const error = ref(null)
const result = ref(null)

const saveVitals = async () => {
  loading.value = true
  error.value = null
  result.value = null
  try {
    const { data } = await api.post(`/encounters/${encodeURIComponent(encounterId.value)}/vitals`, {
      measurements: measurements.map(({ type, value, unit }) => ({ type, value, unit })),
    })
    result.value = data
  } catch (requestError) {
    error.value = requestError
  } finally {
    loading.value = false
  }
}
</script>
