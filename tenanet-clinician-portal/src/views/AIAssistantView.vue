<template>
  <AppLayout role="ai-assistant">
    <header class="px-6 py-4 border-b border-light-outline-variant bg-light-surface-container-lowest">
      <h1 class="font-headline text-headline-md text-light-on-surface">Professional Clinical-Record Assistant</h1>
      <p class="font-body text-body-sm text-light-on-surface-variant">AI output is decision support only; the clinician must review the response and its evidence.</p>
    </header>
    <main class="p-6">
      <form class="grid max-w-3xl gap-4 rounded border border-light-outline-variant bg-light-surface-container-lowest p-5" @submit.prevent="submitQuery">
        <label><span class="mb-1 block text-body-sm">Patient UUID</span><input v-model.trim="form.patient_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">Encounter UUID</span><input v-model.trim="form.encounter_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">Purpose</span><select v-model="form.purpose" class="w-full rounded border border-light-outline-variant px-3 py-2"><option value="continuity_of_care">Continuity of care</option></select></label>
        <label><span class="mb-1 block text-body-sm">Query</span><textarea v-model.trim="form.query" required rows="4" class="w-full rounded border border-light-outline-variant px-3 py-2"></textarea></label>
        <label><span class="mb-1 block text-body-sm">Response language</span><input v-model.trim="form.language" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <button :disabled="loading" class="justify-self-start rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ loading ? 'Submitting…' : 'Submit query' }}</button>
        <ApiFeedback :loading="loading" :error="error" label="AI query" />
      </form>
      <section v-if="submission !== null" class="mt-5 max-w-3xl">
        <h2 class="font-headline text-title-md">Query status</h2>
        <p class="mt-2 text-body-sm">Status: {{ submission.status }}</p>
        <p v-if="queryId" class="font-mono text-mono-sm">Query ID: {{ queryId }}</p>
        <p v-if="jobId" class="font-mono text-mono-sm">Job ID: {{ jobId }}</p>
        <button v-if="queryId" :disabled="responseLoading" class="mt-3 rounded border border-light-primary px-4 py-2 text-light-primary" @click="loadResponse">
          {{ responseLoading ? 'Checking…' : 'Check answer and citations' }}
        </button>
        <ApiFeedback :loading="responseLoading" :error="responseError" label="AI response" />
        <section v-if="answer !== null" class="mt-3 rounded border border-light-outline-variant bg-light-surface-container-lowest p-4">
          <h3 class="font-headline text-title-md">Status: {{ answer.job?.status || answer.status?.status }}</h3>
          <template v-if="answer.response">
            <p class="mt-3 whitespace-pre-wrap text-body-md">{{ answer.response.answer }}</p>
            <p v-if="answer.response.disclaimer" class="mt-3 rounded bg-warning-container p-3 text-body-sm text-on-warning-container">{{ answer.response.disclaimer }}</p>
            <h4 class="mt-4 font-label text-label-md">Evidence</h4>
            <ul class="mt-2 list-disc pl-5 text-body-sm">
              <li v-for="(item, index) in answer.evidence" :key="item.record_id || index">
                {{ item.citation_label || item.record_type }}<span v-if="item.source_facility"> · {{ item.source_facility }}</span><span v-if="item.record_date"> · {{ item.record_date }}</span>
              </li>
              <li v-if="!answer.evidence?.length">No evidence items returned.</li>
            </ul>
            <p v-if="answer.response.limitations?.length" class="mt-3 text-body-sm text-light-on-surface-variant">Limitations: {{ answer.response.limitations.join('; ') }}</p>
          </template>
          <p v-else class="mt-2 text-body-sm text-light-on-surface-variant">The job is not complete. Check again to retrieve its response.</p>
        </section>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { reactive, ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'
import { createRequestId } from '@/api/requestId'

const form = reactive({ patient_id: '', encounter_id: '', purpose: 'continuity_of_care', query: '', language: 'en' })
const loading = ref(false)
const error = ref(null)
const submission = ref(null)
const queryId = ref(null)
const jobId = ref(null)
const responseLoading = ref(false)
const responseError = ref(null)
const answer = ref(null)

const submitQuery = async () => {
  loading.value = true
  error.value = null
  submission.value = null
  answer.value = null
  queryId.value = null
  jobId.value = null
  try {
    const { data } = await api.post('/ai/clinical-assistant/queries', { ...form }, {
      headers: { 'Idempotency-Key': createRequestId() },
    })
    submission.value = data
    queryId.value = data?.query_id || null
    jobId.value = data?.job_id || null
  } catch (requestError) {
    error.value = requestError
  } finally {
    loading.value = false
  }
}

const loadResponse = async () => {
  if (!queryId.value) return
  responseLoading.value = true
  responseError.value = null
  answer.value = null
  try {
    const path = `/ai/clinical-assistant/queries/${encodeURIComponent(queryId.value)}`
    const status = await api.get(path)
    const job = jobId.value ? await api.get(`/jobs/${encodeURIComponent(jobId.value)}`) : null
    const currentStatus = job?.data?.status || status.data?.status
    if (['queued', 'processing', 'failed', 'cancelled'].includes(currentStatus)) {
      answer.value = { status: status.data, job: job?.data ?? null }
      return
    }
    const [response, evidence] = await Promise.all([
      api.get(`${path}/response`),
      api.get(`${path}/evidence`),
    ])
    answer.value = {
      status: status.data,
      job: job?.data ?? null,
      response: response.data,
      evidence: evidence.data,
    }
  } catch (requestError) {
    responseError.value = requestError
  } finally {
    responseLoading.value = false
  }
}
</script>
