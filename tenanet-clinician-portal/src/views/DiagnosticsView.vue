<template>
  <AppLayout role="diagnostics">
    <header class="px-6 py-4 border-b border-light-outline-variant bg-light-surface-container-lowest">
      <h1 class="font-headline text-headline-md text-light-on-surface">Laboratory and Radiology</h1>
      <p class="font-body text-body-sm text-light-on-surface-variant">Create requests using the documented patient and encounter identifiers. Result-entry forms remain unavailable where required result fields are not defined.</p>
    </header>
    <main>
      <div class="grid lg:grid-cols-2">
        <ApiResourcePanel endpoint="/laboratory/catalog" title="Laboratory catalog" label="catalog tests" />
        <ApiResourcePanel endpoint="/laboratory/requests" title="Laboratory requests" label="laboratory requests" />
        <ApiResourcePanel endpoint="/radiology/requests" title="Radiology requests" label="radiology requests" />
      </div>
      <form class="mx-6 mb-6 grid max-w-3xl gap-4 rounded border border-light-outline-variant bg-light-surface-container-lowest p-5 md:grid-cols-2" @submit.prevent="createRequest">
        <h2 class="font-headline text-title-md md:col-span-2">Create laboratory request</h2>
        <label><span class="mb-1 block text-body-sm">Patient UUID</span><input v-model.trim="form.patient_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">Encounter UUID</span><input v-model.trim="form.encounter_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">Priority</span><select v-model="form.priority" class="w-full rounded border border-light-outline-variant px-3 py-2"><option value="routine">Routine</option></select></label>
        <label><span class="mb-1 block text-body-sm">Test code</span><input v-model.trim="form.test_code" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label class="md:col-span-2"><span class="mb-1 block text-body-sm">Clinical indication</span><textarea v-model.trim="form.clinical_indication" required rows="3" class="w-full rounded border border-light-outline-variant px-3 py-2"></textarea></label>
        <div class="md:col-span-2">
          <button :disabled="loading" class="rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ loading ? 'Submitting…' : 'Submit request' }}</button>
          <ApiFeedback :loading="loading" :error="error" label="laboratory request" />
        </div>
        <p v-if="result !== null" class="text-body-sm md:col-span-2" role="status">Laboratory request created<span v-if="result.id">: {{ result.id }}</span>.</p>
      </form>
    </main>
  </AppLayout>
</template>

<script setup>
import { reactive, ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiResourcePanel from '@/components/ApiResourcePanel.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'
import { createRequestId } from '@/api/requestId'

const form = reactive({ patient_id: '', encounter_id: '', priority: 'routine', test_code: '', clinical_indication: '' })
const loading = ref(false)
const error = ref(null)
const result = ref(null)

const createRequest = async () => {
  loading.value = true
  error.value = null
  result.value = null
  try {
    const payload = {
      patient_id: form.patient_id,
      encounter_id: form.encounter_id,
      priority: form.priority,
      clinical_indication: form.clinical_indication,
      tests: [{ test_code: form.test_code }],
    }
    const response = await api.post('/laboratory/requests', payload, { headers: { 'Idempotency-Key': createRequestId() } })
    result.value = response.data
  } catch (requestError) {
    error.value = requestError
  } finally {
    loading.value = false
  }
}
</script>
