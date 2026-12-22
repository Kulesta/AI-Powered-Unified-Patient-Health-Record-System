<template>
  <AppLayout role="card-room">    <header class="px-6 py-4 border-b border-light-outline-variant bg-light-surface-container-lowest">
      <h1 class="font-headline text-headline-md text-light-on-surface">Visit and Queue Registration</h1>
      <p class="font-body text-body-sm text-light-on-surface-variant">Queue creation requires existing patient, visit, department, and service UUIDs.</p>
    </header>
    <main class="grid gap-6 p-6 lg:grid-cols-2">
      <form class="grid gap-4" @submit.prevent="createQueueEntry">
        <label v-for="field in idFields" :key="field.key">
          <span class="mb-1 block text-body-sm">{{ field.label }}</span>
          <input v-model.trim="form[field.key]" required class="w-full rounded border border-light-outline-variant px-3 py-2" placeholder="UUID">
        </label>
        <label>
          <span class="mb-1 block text-body-sm">Priority</span>
          <select v-model="form.priority" class="w-full rounded border border-light-outline-variant px-3 py-2"><option value="normal">Normal</option><option value="urgent">Urgent</option><option value="emergency">Emergency</option></select>
        </label>
        <button :disabled="loading" class="justify-self-start rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ loading ? 'Registering…' : 'Register queue entry' }}</button>
        <ApiFeedback :loading="loading" :error="error" label="queue registration" />
        <section v-if="result !== null">
          <h2 class="font-headline text-title-md">Queue response</h2>
          <pre class="mt-2 overflow-auto whitespace-pre-wrap break-words rounded bg-light-surface-container-low p-4 text-xs">{{ pretty(result) }}</pre>
        </section>
      </form>
      <ApiResourcePanel endpoint="/queue/next-number" title="Next queue number" label="sequence data" :paginate="false" />
    </main>
  </AppLayout>
</template>

<script setup>
import { reactive, ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import ApiResourcePanel from '@/components/ApiResourcePanel.vue'
import api from '@/api/axios'
import { createRequestId } from '@/api/requestId'

const idFields = [
  { key: 'patient_id', label: 'Patient UUID' },
  { key: 'visit_id', label: 'Visit UUID' },
  { key: 'department_id', label: 'Department UUID' },
  { key: 'service_id', label: 'Service UUID' },
]
const form = reactive({ patient_id: '', visit_id: '', department_id: '', service_id: '', priority: 'normal' })
const loading = ref(false)
const error = ref(null)
const result = ref(null)
const pretty = (value) => JSON.stringify(value, null, 2)

const createQueueEntry = async () => {
  loading.value = true
  error.value = null
  result.value = null
  try {
    const response = await api.post('/queue', { ...form }, { headers: { 'Idempotency-Key': createRequestId() } })
    result.value = response.data
  } catch (requestError) {
    error.value = requestError
  } finally {
    loading.value = false
  }
}
</script>
