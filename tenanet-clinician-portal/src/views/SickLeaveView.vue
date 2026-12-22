<template>
  <AppLayout role="sick-leave">
    <header class="px-6 py-4 border-b border-light-outline-variant bg-light-surface-container-lowest">
      <h1 class="font-headline text-headline-md text-light-on-surface">Sick-Leave Certificates</h1>
      <p class="font-body text-body-sm text-light-on-surface-variant">Creation is unavailable because its payload schema is unspecified. Submitted workflow transitions are independently authorized by the backend.</p>
    </header>
    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      <section class="lg:col-span-7 rounded-md border border-light-outline-variant bg-light-surface-container-lowest p-6 shadow-sm flex flex-col gap-4">
        <h2 class="font-headline text-title-lg">Certificate Preparation</h2>
        <label class="flex flex-col gap-1"><span class="font-label text-label-md">Patient UUID</span><input v-model.trim="draft.patientId" class="px-3 py-2 rounded border border-light-outline-variant"></label>
        <label class="flex flex-col gap-1"><span class="font-label text-label-md">Encounter UUID</span><input v-model.trim="draft.encounterId" class="px-3 py-2 rounded border border-light-outline-variant"></label>
        <div class="grid grid-cols-2 gap-4">
          <label class="flex flex-col gap-1"><span class="font-label text-label-md">Rest Start Date</span><input v-model="draft.startDate" type="date" class="px-3 py-2 rounded border border-light-outline-variant"></label>
          <label class="flex flex-col gap-1"><span class="font-label text-label-md">Rest End Date</span><input v-model="draft.endDate" type="date" class="px-3 py-2 rounded border border-light-outline-variant"></label>
        </div>
        <label class="flex flex-col gap-1"><span class="font-label text-label-md">Clinician Recommendation</span><textarea v-model.trim="draft.recommendation" rows="3" class="px-3 py-2 rounded border border-light-outline-variant"></textarea></label>
        <div class="rounded bg-warning-container p-3 text-body-sm text-on-warning-container">Save Draft is unavailable: the specification does not define the certificate creation payload.</div>
        <button type="button" disabled class="self-end rounded bg-light-surface-container px-4 py-2 text-light-on-surface-variant cursor-not-allowed">Save Draft unavailable</button>
      </section>
      <aside class="lg:col-span-5 rounded-md border border-light-outline-variant bg-light-surface-container-lowest p-5 shadow-sm">
        <h2 class="font-headline text-title-lg">Certificate History</h2>
        <ApiResourcePanel endpoint="/sick-leave" title="Permitted certificates" label="sick-leave certificates" />
      </aside>
      <section class="lg:col-span-12 rounded-md border border-light-outline-variant bg-light-surface-container-lowest p-5">
        <h2 class="font-headline text-title-md mb-3">Certificate Workflow</h2>
        <form class="grid gap-3 md:grid-cols-[1fr_auto_auto]" @submit.prevent="transitionCertificate">
          <label><span class="mb-1 block text-body-sm">Certificate UUID</span><input v-model.trim="certificateId" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
          <label><span class="mb-1 block text-body-sm">Action</span><select v-model="action" class="w-full rounded border border-light-outline-variant px-3 py-2"><option value="submit-review">Submit for review</option><option value="approve">Approve</option><option value="reject">Reject</option><option value="issue">Issue</option><option value="release">Release</option></select></label>
          <button :disabled="loading" class="self-end rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ loading ? 'Submitting…' : 'Submit transition' }}</button>
        </form>
        <ApiFeedback :loading="loading" :error="error" label="certificate transition" />
        <p v-if="transitionComplete" class="mt-2 text-body-sm" role="status">Transition request accepted. Refresh the certificate history to confirm its server state.</p>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiResourcePanel from '@/components/ApiResourcePanel.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'

const certificateId = ref('')
const action = ref('submit-review')
const draft = ref({ patientId: '', encounterId: '', startDate: '', endDate: '', recommendation: '' })
const loading = ref(false)
const error = ref(null)
const transitionComplete = ref(false)

const transitionCertificate = async () => {
  loading.value = true
  error.value = null
  transitionComplete.value = false
  try {
    await api.post(`/sick-leave/${encodeURIComponent(certificateId.value)}/${action.value}`)
    transitionComplete.value = true
  } catch (requestError) {
    error.value = requestError
  } finally {
    loading.value = false
  }
}
</script>
