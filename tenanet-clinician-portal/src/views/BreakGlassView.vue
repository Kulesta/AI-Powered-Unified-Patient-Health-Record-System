<template>
  <AppLayout role="break-glass">
    <header class="px-6 py-4 border-b border-light-outline-variant bg-light-surface-container-lowest">
      <h1 class="font-headline text-headline-md text-light-on-surface">Emergency Break-Glass Access</h1>
      <p class="font-body text-body-sm text-light-on-surface-variant">An active ER queue entry is required. The pre-queue exception is not available.</p>
    </header>
    <div class="grid lg:grid-cols-2">
      <ApiResourcePanel endpoint="/emergency-access/requests" title="Emergency access requests" label="requests" />
      <ApiResourcePanel endpoint="/emergency-access/grants" title="Emergency access grants" label="grants" />
      <ApiResourcePanel endpoint="/audit/emergency-access" title="Emergency access audit" label="audit events" />
      <ApiResourcePanel endpoint="/access/purposes" title="Permitted access purposes" label="purposes" />
      <ApiResourcePanel endpoint="/access/record-categories" title="Permitted record categories" label="categories" />
    </div>
    <form class="mx-6 mb-6 grid max-w-3xl gap-4 rounded border border-light-outline-variant bg-light-surface-container-lowest p-5" @submit.prevent="requestAccess">
      <h2 class="font-headline text-title-md">Request emergency access</h2>
      <label><span class="mb-1 block text-body-sm">Patient UUID</span><input v-model.trim="form.patient_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
      <label><span class="mb-1 block text-body-sm">Active ER queue entry UUID</span><input v-model.trim="form.queue_entry_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
      <label><span class="mb-1 block text-body-sm">Emergency justification</span><textarea v-model.trim="form.reason" required rows="4" class="w-full rounded border border-light-outline-variant px-3 py-2"></textarea></label>
      <fieldset class="flex flex-col gap-2">
        <legend class="mb-1 text-body-sm">Requested record categories</legend>
        <label class="flex items-center gap-2"><input v-model="form.requested_categories" type="checkbox" value="allergies">Allergies</label>
        <label class="flex items-center gap-2"><input v-model="form.requested_categories" type="checkbox" value="critical_history">Critical history</label>
      </fieldset>
      <button :disabled="loading || !form.requested_categories.length" class="justify-self-start rounded bg-light-secondary px-4 py-2 text-light-on-secondary">{{ loading ? 'Submitting…' : 'Request emergency access' }}</button>
      <ApiFeedback :loading="loading" :error="error" label="emergency access request" />
      <p v-if="result !== null" class="text-body-sm" role="status">Emergency access request accepted by the API. Access is disclosed only according to the returned authorization.</p>
    </form>
  </AppLayout>
</template>

<script setup>
import { reactive, ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiResourcePanel from '@/components/ApiResourcePanel.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'

const form = reactive({ patient_id: '', queue_entry_id: '', reason: '', requested_categories: [] })
const loading = ref(false)
const error = ref(null)
const result = ref(null)

const requestAccess = async () => {
  loading.value = true
  error.value = null
  result.value = null
  try {
    const { data } = await api.post('/emergency-access/requests', { ...form })
    result.value = data
  } catch (requestError) {
    error.value = requestError
  } finally {
    loading.value = false
  }
}
</script>
