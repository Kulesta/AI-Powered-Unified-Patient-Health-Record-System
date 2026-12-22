<template>
  <AppLayout role="referrals">
    <header class="px-6 py-4 border-b border-light-outline-variant bg-light-surface-container-lowest">
      <h1 class="font-headline text-headline-md text-light-on-surface">Referral Management</h1>
      <p class="font-body text-body-sm text-light-on-surface-variant">Create referrals with the documented fields and review incoming/outgoing referrals.</p>
    </header>
    <div class="grid lg:grid-cols-2">
      <ApiResourcePanel endpoint="/referrals/incoming" title="Incoming referrals" label="incoming referrals" />
      <ApiResourcePanel endpoint="/referrals/outgoing" title="Outgoing referrals" label="outgoing referrals" />
      <ApiResourcePanel endpoint="/notifications" title="Notifications" label="notifications" />
    </div>
    <form class="mx-6 mb-6 grid max-w-3xl gap-4 rounded border border-light-outline-variant bg-light-surface-container-lowest p-5 md:grid-cols-2" @submit.prevent="createReferral">
      <h2 class="font-headline text-title-md md:col-span-2">Create referral</h2>
      <label><span class="mb-1 block text-body-sm">Patient UUID</span><input v-model.trim="form.patient_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
      <label><span class="mb-1 block text-body-sm">Encounter UUID</span><input v-model.trim="form.encounter_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
      <label><span class="mb-1 block text-body-sm">Receiving facility UUID</span><input v-model.trim="form.receiving_facility_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
      <label><span class="mb-1 block text-body-sm">Priority</span><select v-model="form.priority" class="w-full rounded border border-light-outline-variant px-3 py-2"><option value="urgent">Urgent</option></select></label>
      <label class="md:col-span-2"><span class="mb-1 block text-body-sm">Reason</span><input v-model.trim="form.reason" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
      <label class="md:col-span-2"><span class="mb-1 block text-body-sm">Clinical summary</span><textarea v-model.trim="form.clinical_summary" required rows="3" class="w-full rounded border border-light-outline-variant px-3 py-2"></textarea></label>
      <div class="md:col-span-2"><button :disabled="loading" class="rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ loading ? 'Submitting…' : 'Create referral' }}</button><ApiFeedback :loading="loading" :error="error" label="referral" /></div>
      <p v-if="result !== null" class="text-body-sm md:col-span-2" role="status">Referral created<span v-if="result.id">: {{ result.id }}</span>.</p>
    </form>
    <form class="mx-6 mb-6 grid max-w-3xl gap-3 rounded border border-light-outline-variant bg-light-surface-container-lowest p-5 md:grid-cols-3" @submit.prevent="transitionReferral">
      <h2 class="font-headline text-title-md md:col-span-3">Accept or decline a referral</h2>
      <label class="md:col-span-2"><span class="mb-1 block text-body-sm">Referral UUID</span><input v-model.trim="transition.id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
      <label><span class="mb-1 block text-body-sm">Action</span><select v-model="transition.action" class="w-full rounded border border-light-outline-variant px-3 py-2"><option value="accept">Accept</option><option value="decline">Decline</option></select></label>
      <div class="md:col-span-3"><button :disabled="transitionLoading" class="rounded border border-light-primary px-4 py-2 text-light-primary">{{ transitionLoading ? 'Updating…' : 'Submit transition' }}</button><ApiFeedback :loading="transitionLoading" :error="transitionError" label="referral transition" /></div>
      <p v-if="transitionResult !== null" class="text-body-sm md:col-span-3" role="status">Referral transition accepted by the API.</p>
    </form>
  </AppLayout>
</template>

<script setup>
import { reactive, ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiResourcePanel from '@/components/ApiResourcePanel.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'
import { createRequestId } from '@/api/requestId'

const form = reactive({ patient_id: '', encounter_id: '', receiving_facility_id: '', reason: '', priority: 'urgent', clinical_summary: '' })
const transition = reactive({ id: '', action: 'accept' })
const loading = ref(false)
const error = ref(null)
const result = ref(null)
const transitionLoading = ref(false)
const transitionError = ref(null)
const transitionResult = ref(null)

const createReferral = async () => {
  loading.value = true
  error.value = null
  result.value = null
  try {
    const { data } = await api.post('/referrals', { ...form }, { headers: { 'Idempotency-Key': createRequestId() } })
    result.value = data
  } catch (requestError) {
    error.value = requestError
  } finally {
    loading.value = false
  }
}

const transitionReferral = async () => {
  transitionLoading.value = true
  transitionError.value = null
  transitionResult.value = null
  try {
    const { data } = await api.post(`/referrals/${encodeURIComponent(transition.id)}/${transition.action}`)
    transitionResult.value = data
  } catch (requestError) {
    transitionError.value = requestError
  } finally {
    transitionLoading.value = false
  }
}
</script>
