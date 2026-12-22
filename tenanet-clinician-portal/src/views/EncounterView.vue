<template>
  <AppLayout role="clinician">
    <header class="px-6 py-4 border-b border-light-outline-variant bg-light-surface-container-lowest">
      <h1 class="font-headline text-headline-md text-light-on-surface">Clinical Encounter Documentation</h1>
      <p class="font-body text-body-sm text-light-on-surface-variant">Use a server-issued encounter UUID. Patient and encounter access is independently authorized by the API.</p>
    </header>
    <main class="p-6">
      <ApiResourcePanel endpoint="/encounters" title="Permitted encounters" label="encounters" />
      <ApiResourcePanel endpoint="/prescriptions" title="Permitted prescriptions" label="prescriptions" />
      <form class="mx-6 grid max-w-3xl gap-3 rounded border border-light-outline-variant bg-light-surface-container-lowest p-5 md:grid-cols-[1fr_auto]" @submit.prevent="activateEncounter">
        <label><span class="mb-1 block text-body-sm">Encounter UUID</span><input v-model.trim="encounterIdInput" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <button class="self-end rounded bg-light-primary px-4 py-2 text-light-on-primary">Load encounter records</button>
      </form>
      <form class="mx-6 mt-4 grid max-w-3xl gap-3 rounded border border-light-outline-variant bg-light-surface-container-lowest p-5 md:grid-cols-[1fr_auto]" @submit.prevent="activatePatient">
        <label><span class="mb-1 block text-body-sm">Patient UUID</span><input v-model.trim="patientIdInput" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <button class="self-end rounded bg-light-primary px-4 py-2 text-light-on-primary">Load allergies</button>
      </form>
      <ApiResourcePanel v-if="patientId" :key="`${patientId}-allergies`" :endpoint="`/patients/${pathPatientId}/allergies`" title="Patient allergies" label="allergies" />
      <template v-if="encounterId">
        <div class="grid lg:grid-cols-2">
          <ApiResourcePanel :key="`${encounterId}-notes`" :endpoint="`/encounters/${pathId}/notes`" title="Clinical notes" label="notes" />
          <ApiResourcePanel :key="`${encounterId}-diagnoses`" :endpoint="`/encounters/${pathId}/diagnoses`" title="Diagnoses" label="diagnoses" />
          <ApiResourcePanel :key="`${encounterId}-vitals`" :endpoint="`/encounters/${pathId}/vitals`" title="Vital signs" label="measurements" />
          <ApiResourcePanel :key="`${encounterId}-history`" :endpoint="`/encounters/${pathId}/history`" title="Encounter history" label="history records" />
        </div>
      </template>
      <form v-if="encounterId" class="mx-6 mb-6 grid max-w-3xl gap-4 rounded border border-light-outline-variant bg-light-surface-container-lowest p-5" @submit.prevent="createNote">
        <h2 class="font-headline text-title-md">Create clinical note</h2>
        <label><span class="mb-1 block text-body-sm">Note type</span><input v-model.trim="note.note_type" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label v-for="field in noteFields" :key="field"><span class="mb-1 block text-body-sm">{{ field }}</span><textarea v-model.trim="note[field]" required rows="3" class="w-full rounded border border-light-outline-variant px-3 py-2"></textarea></label>
        <button :disabled="noteLoading" class="justify-self-start rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ noteLoading ? 'Saving…' : 'Save note' }}</button>
        <ApiFeedback :loading="noteLoading" :error="noteError" label="clinical note" />
        <p v-if="noteResult !== null" class="text-body-sm" role="status">Clinical note saved<span v-if="noteResult.id">: {{ noteResult.id }}</span>.</p>
      </form>
      <form v-if="encounterId" class="mx-6 mb-6 grid max-w-3xl gap-4 rounded border border-light-outline-variant bg-light-surface-container-lowest p-5" @submit.prevent="createDiagnosis">
        <h2 class="font-headline text-title-md">Record clinician diagnosis</h2>
        <label><span class="mb-1 block text-body-sm">Code system</span><input v-model.trim="diagnosis.code_system" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">Code</span><input v-model.trim="diagnosis.code" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">Display</span><input v-model.trim="diagnosis.display" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <button :disabled="diagnosisLoading" class="justify-self-start rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ diagnosisLoading ? 'Saving…' : 'Save diagnosis' }}</button>
        <ApiFeedback :loading="diagnosisLoading" :error="diagnosisError" label="diagnosis" />
        <p v-if="diagnosisResult !== null" class="text-body-sm" role="status">Diagnosis recorded<span v-if="diagnosisResult.id">: {{ diagnosisResult.id }}</span>.</p>
      </form>
      <form v-if="encounterId" class="mx-6 mb-6 grid max-w-3xl gap-4 rounded border border-light-outline-variant bg-light-surface-container-lowest p-5 md:grid-cols-2" @submit.prevent="createVitals">
        <h2 class="font-headline text-title-md md:col-span-2">Record vital signs</h2>
        <label v-for="measurement in measurements" :key="measurement.type"><span class="mb-1 block text-body-sm">{{ measurement.type }} ({{ measurement.unit }})</span><input v-model.number="measurement.value" required type="number" step="any" class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <button :disabled="vitalsLoading" class="justify-self-start rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ vitalsLoading ? 'Saving…' : 'Save vital signs' }}</button>
        <ApiFeedback :loading="vitalsLoading" :error="vitalsError" label="vital signs" />
        <p v-if="vitalsResult !== null" class="text-body-sm md:col-span-2" role="status">Vital signs recorded<span v-if="vitalsResult.id">: {{ vitalsResult.id }}</span>.</p>
      </form>
    </main>
  </AppLayout>
</template>

<script setup>
import { computed, reactive, ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiResourcePanel from '@/components/ApiResourcePanel.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'

const encounterIdInput = ref('')
const encounterId = ref('')
const pathId = computed(() => encodeURIComponent(encounterId.value))
const patientIdInput = ref('')
const patientId = ref('')
const pathPatientId = computed(() => encodeURIComponent(patientId.value))
const noteFields = ['subjective', 'objective', 'assessment', 'plan']
const note = reactive({ note_type: 'progress_note', subjective: '', objective: '', assessment: '', plan: '' })
const noteLoading = ref(false)
const noteError = ref(null)
const noteResult = ref(null)
const diagnosis = reactive({ code_system: '', code: '', display: '' })
const diagnosisLoading = ref(false)
const diagnosisError = ref(null)
const diagnosisResult = ref(null)
const measurements = reactive([
  { type: 'temperature', value: null, unit: 'Cel' },
  { type: 'heart_rate', value: null, unit: 'beats/min' },
  { type: 'blood_pressure_systolic', value: null, unit: 'mmHg' },
  { type: 'blood_pressure_diastolic', value: null, unit: 'mmHg' },
])
const vitalsLoading = ref(false)
const vitalsError = ref(null)
const vitalsResult = ref(null)

const activateEncounter = () => { encounterId.value = encounterIdInput.value }
const activatePatient = () => { patientId.value = patientIdInput.value }
const createNote = async () => {
  noteLoading.value = true
  noteError.value = null
  noteResult.value = null
  try {
    const { data } = await api.post(`/encounters/${pathId.value}/notes`, { ...note })
    noteResult.value = data
  } catch (requestError) {
    noteError.value = requestError
  } finally {
    noteLoading.value = false
  }
}
const createDiagnosis = async () => {
  diagnosisLoading.value = true
  diagnosisError.value = null
  diagnosisResult.value = null
  try {
    const { data } = await api.post(`/encounters/${pathId.value}/diagnoses`, {
      code_system: diagnosis.code_system,
      code: diagnosis.code,
      display: diagnosis.display,
      diagnosis_type: 'primary',
      clinical_status: 'active',
    })
    diagnosisResult.value = data
  } catch (requestError) {
    diagnosisError.value = requestError
  } finally {
    diagnosisLoading.value = false
  }
}
const createVitals = async () => {
  vitalsLoading.value = true
  vitalsError.value = null
  vitalsResult.value = null
  try {
    const { data } = await api.post(`/encounters/${pathId.value}/vitals`, {
      measurements: measurements.map(({ type, value, unit }) => ({ type, value, unit })),
    })
    vitalsResult.value = data
  } catch (requestError) {
    vitalsError.value = requestError
  } finally {
    vitalsLoading.value = false
  }
}
</script>
