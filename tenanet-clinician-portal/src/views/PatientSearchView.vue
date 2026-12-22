<template>
  <AppLayout role="clinician">
    <header class="px-6 py-4 border-b border-light-outline-variant bg-light-surface-container-lowest">
      <h1 class="font-headline text-headline-md text-light-on-surface">Patient Search and Health History</h1>
      <p class="font-body text-body-sm text-light-on-surface-variant">Patient records are returned only after server-side authorization.</p>
    </header>
    <main class="p-6 flex flex-col gap-5">
      <form class="flex flex-wrap gap-3" @submit.prevent="searchPatients">
        <input v-model.trim="search" required type="search" placeholder="Search patients" class="min-w-64 flex-1 rounded border border-light-outline-variant px-3 py-2">
        <button :disabled="searchLoading" class="rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ searchLoading ? 'Searching…' : 'Search' }}</button>
      </form>
      <ApiFeedback :loading="searchLoading" :error="searchError" :empty="searched && !searchLoading && !searchError && patients.length === 0" label="matching patients" />
      <section v-if="patients.length" class="grid gap-3 md:grid-cols-2">
        <article v-for="patient in patients" :key="patient.id || `${patient.first_name}-${patient.last_name}`" class="rounded-md border border-light-outline-variant bg-light-surface-container-lowest p-4">
          <h2 class="font-headline text-title-md">{{ [patient.first_name, patient.middle_name, patient.last_name].filter(Boolean).join(' ') || 'Patient' }}</h2>
          <p v-if="patient.id" class="font-mono text-mono-sm text-light-on-surface-variant">{{ patient.id }}</p>
          <p class="mt-1 text-body-sm text-light-on-surface-variant">{{ patient.sex || '' }} <span v-if="patient.date_of_birth">· {{ patient.date_of_birth }}</span></p>
          <p v-if="patient.phone_number" class="text-body-sm text-light-on-surface-variant">{{ patient.phone_number }}</p>
          <button v-if="patient.id" type="button" class="mt-3 rounded bg-light-primary px-3 py-1.5 text-light-on-primary" @click="selectPatient(patient.id)">Load history</button>
        </article>
        <p v-if="patients.length && !patients.some((patient) => patient.id)" class="text-body-sm text-light-on-surface-variant">Patient records returned, but no stable identifier is documented in this response; history lookup requires a patient UUID.</p>
      </section>

      <form class="flex flex-wrap gap-3 border-t border-light-outline-variant pt-5" @submit.prevent="loadHistory">
        <label class="flex-1">
          <span class="mb-1 block text-body-sm">Patient UUID</span>
          <input v-model.trim="patientId" required class="w-full rounded border border-light-outline-variant px-3 py-2" placeholder="UUID from an authorized patient search result">
        </label>
        <button :disabled="historyLoading" class="self-end rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ historyLoading ? 'Loading…' : 'Load profile and history' }}</button>
      </form>
      <ApiFeedback :loading="historyLoading" :error="historyError" :empty="historyLoaded && !historyLoading && !historyError && !history" label="authorized patient history" />
      <section v-if="history && !historyError" class="grid gap-4 lg:grid-cols-3">
        <article class="rounded-md border border-light-outline-variant bg-light-surface-container-lowest p-4">
          <h2 class="font-headline text-title-md">Patient profile</h2>
          <p class="mt-2 text-body-sm">{{ [history.profile?.first_name, history.profile?.middle_name, history.profile?.last_name].filter(Boolean).join(' ') }}</p>
          <p class="text-body-sm text-light-on-surface-variant">{{ history.profile?.sex }} <span v-if="history.profile?.date_of_birth">· {{ history.profile.date_of_birth }}</span></p>
          <p v-if="history.profile?.phone_number" class="text-body-sm text-light-on-surface-variant">{{ history.profile.phone_number }}</p>
        </article>
        <article class="rounded-md border border-light-outline-variant bg-light-surface-container-lowest p-4">
          <h2 class="font-headline text-title-md">Authorized clinical timeline</h2>
          <p class="mt-2 text-body-sm text-light-on-surface-variant">{{ collectionSummary(history.history) }}. The history-item schema is not defined, so details are not inferred.</p>
        </article>
        <article class="rounded-md border border-light-outline-variant bg-light-surface-container-lowest p-4">
          <h2 class="font-headline text-title-md">Source availability</h2>
          <p class="mt-2 text-body-sm text-light-on-surface-variant">{{ collectionSummary(history.sources) }}.</p>
        </article>
      </section>
      <form class="grid max-w-3xl gap-3 border-t border-light-outline-variant pt-5" @submit.prevent="evaluateAccess">
        <h2 class="font-headline text-title-md">Evaluate record access</h2>
        <label><span class="mb-1 block text-body-sm">Patient UUID</span><input v-model.trim="access.patient_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">Purpose</span><select v-model="access.purpose" class="w-full rounded border border-light-outline-variant px-3 py-2"><option value="continuity_of_care">Continuity of care</option></select></label>
        <fieldset class="flex flex-col gap-2">
          <legend class="mb-1 text-body-sm">Requested record categories</legend>
          <label v-for="category in categories" :key="category" class="flex items-center gap-2"><input v-model="access.record_categories" type="checkbox" :value="category">{{ category }}</label>
        </fieldset>
        <button :disabled="accessLoading || !access.record_categories.length" class="justify-self-start rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ accessLoading ? 'Evaluating…' : 'Evaluate access' }}</button>
      </form>
      <ApiFeedback :loading="accessLoading" :error="accessError" label="access decision" />
      <section v-if="accessResult !== null" class="rounded-md border border-light-outline-variant bg-light-surface-container-lowest p-4">
        <h2 class="font-headline text-title-md">Access decision: {{ accessResult.decision || 'Decision returned' }}</h2>
        <p v-if="accessResult.decision_id" class="font-mono text-mono-sm text-light-on-surface-variant">Decision ID: {{ accessResult.decision_id }}</p>
        <p class="mt-2 text-body-sm">Allowed categories: {{ (accessResult.allowed_categories || []).join(', ') || 'None specified' }}</p>
        <p class="text-body-sm">Denied categories: {{ (accessResult.denied_categories || []).join(', ') || 'None specified' }}</p>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'

const search = ref('')
const patients = ref([])
const searched = ref(false)
const searchLoading = ref(false)
const searchError = ref(null)
const patientId = ref('')
const history = ref(null)
const historyLoaded = ref(false)
const historyLoading = ref(false)
const historyError = ref(null)
const access = ref({ patient_id: '', purpose: 'continuity_of_care', record_categories: [] })
const categories = ['encounters', 'laboratory', 'prescriptions']
const accessLoading = ref(false)
const accessError = ref(null)
const accessResult = ref(null)

const collectionSummary = (value) => Array.isArray(value) ? `${value.length} record(s) returned` : value == null ? 'No data returned' : 'Source data returned'

const searchPatients = async () => {
  searchLoading.value = true
  searchError.value = null
  searched.value = true
  try {
    const response = await api.get('/patients', { params: { search: search.value, page: 1, per_page: 20 } })
    patients.value = Array.isArray(response.data) ? response.data : []
  } catch (error) {
    patients.value = []
    searchError.value = error
  } finally {
    searchLoading.value = false
  }
}

const selectPatient = (id) => {
  patientId.value = id
  access.value.patient_id = id
  loadHistory()
}

const loadHistory = async () => {
  historyLoading.value = true
  historyError.value = null
  historyLoaded.value = true
  try {
    const patientPath = `/patients/${encodeURIComponent(patientId.value)}`
    const [profile, timeline, sources] = await Promise.all([
      api.get(patientPath),
      api.get(`${patientPath}/history`),
      api.get(`${patientPath}/history/sources`),
    ])
    history.value = { profile: profile.data, history: timeline.data, sources: sources.data }
  } catch (error) {
    history.value = null
    historyError.value = error
  } finally {
    historyLoading.value = false
  }
}

const evaluateAccess = async () => {
  accessLoading.value = true
  accessError.value = null
  accessResult.value = null
  try {
    const response = await api.post('/access/evaluate', { ...access.value })
    accessResult.value = response.data
  } catch (error) {
    accessError.value = error
  } finally {
    accessLoading.value = false
  }
}
</script>
