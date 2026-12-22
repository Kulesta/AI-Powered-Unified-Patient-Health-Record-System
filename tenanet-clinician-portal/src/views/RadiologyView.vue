<template>
  <AppLayout role="radiology">
    <header class="px-6 py-4 border-b border-light-outline-variant bg-light-surface-container-lowest">
      <h1 class="font-headline text-headline-md text-light-on-surface">Radiology Requests and Reports</h1>
      <p class="font-body text-body-sm text-light-on-surface-variant">Textual request/report support only. No DICOM/PACS integration is specified.</p>
    </header>
    <ApiResourcePanel endpoint="/radiology/requests" title="Radiology requests" label="radiology requests" />
    <form class="mx-6 mb-6 grid max-w-3xl gap-4 rounded border border-light-outline-variant bg-light-surface-container-lowest p-5 md:grid-cols-2" @submit.prevent="createRequest">
      <h2 class="font-headline text-title-md md:col-span-2">Create radiology request</h2>
      <label><span class="mb-1 block text-body-sm">Patient UUID</span><input v-model.trim="request.patient_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
      <label><span class="mb-1 block text-body-sm">Encounter UUID</span><input v-model.trim="request.encounter_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
      <label><span class="mb-1 block text-body-sm">Modality</span><select v-model="request.modality" class="w-full rounded border border-light-outline-variant px-3 py-2"><option value="xray">X-ray</option></select></label>
      <label><span class="mb-1 block text-body-sm">Body region</span><input v-model.trim="request.body_region" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
      <label><span class="mb-1 block text-body-sm">Priority</span><select v-model="request.priority" class="w-full rounded border border-light-outline-variant px-3 py-2"><option value="routine">Routine</option></select></label>
      <label class="md:col-span-2"><span class="mb-1 block text-body-sm">Clinical indication</span><textarea v-model.trim="request.clinical_indication" required rows="3" class="w-full rounded border border-light-outline-variant px-3 py-2"></textarea></label>
      <div class="md:col-span-2"><button :disabled="loading" class="rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ loading ? 'Submitting…' : 'Submit request' }}</button><ApiFeedback :loading="loading" :error="error" label="radiology request" /></div>
      <p v-if="requestResult !== null" class="text-body-sm md:col-span-2" role="status">Radiology request created<span v-if="requestResult.id">: {{ requestResult.id }}</span>.</p>
    </form>

    <form class="mx-6 mb-6 grid max-w-3xl gap-4 rounded border border-light-outline-variant bg-light-surface-container-lowest p-5" @submit.prevent="createReport">
      <h2 class="font-headline text-title-md">Submit textual report</h2>
      <label><span class="mb-1 block text-body-sm">Radiology request UUID</span><input v-model.trim="report.request_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
      <label><span class="mb-1 block text-body-sm">Findings</span><textarea v-model.trim="report.findings" required rows="3" class="w-full rounded border border-light-outline-variant px-3 py-2"></textarea></label>
      <label><span class="mb-1 block text-body-sm">Impression</span><textarea v-model.trim="report.impression" required rows="3" class="w-full rounded border border-light-outline-variant px-3 py-2"></textarea></label>
      <div><button :disabled="reportLoading" class="rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ reportLoading ? 'Submitting…' : 'Submit report' }}</button><ApiFeedback :loading="reportLoading" :error="reportError" label="radiology report" /></div>
      <p v-if="reportResult !== null" class="text-body-sm" role="status">Report submitted<span v-if="reportResult.id">: {{ reportResult.id }}</span>. Verification and publication are separate API steps.</p>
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

const request = reactive({ patient_id: '', encounter_id: '', modality: 'xray', body_region: '', clinical_indication: '', priority: 'routine' })
const report = reactive({ request_id: '', findings: '', impression: '' })
const loading = ref(false)
const error = ref(null)
const requestResult = ref(null)
const reportLoading = ref(false)
const reportError = ref(null)
const reportResult = ref(null)

const createRequest = async () => {
  loading.value = true
  error.value = null
  requestResult.value = null
  try {
    const { data } = await api.post('/radiology/requests', { ...request }, { headers: { 'Idempotency-Key': createRequestId() } })
    requestResult.value = data
  } catch (requestError) {
    error.value = requestError
  } finally {
    loading.value = false
  }
}

const createReport = async () => {
  reportLoading.value = true
  reportError.value = null
  reportResult.value = null
  try {
    const { data } = await api.post(`/radiology/requests/${encodeURIComponent(report.request_id)}/reports`, {
      findings: report.findings,
      impression: report.impression,
    })
    reportResult.value = data
  } catch (requestError) {
    reportError.value = requestError
  } finally {
    reportLoading.value = false
  }
}
</script>
