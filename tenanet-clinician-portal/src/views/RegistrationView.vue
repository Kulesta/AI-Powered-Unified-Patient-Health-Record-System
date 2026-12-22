<template>
  <AppLayout role="card-room">
    <header class="px-6 py-4 border-b border-light-outline-variant bg-light-surface-container-lowest">
      <h1 class="font-headline text-headline-md text-light-on-surface">Patient Registration and Duplicate Review</h1>
      <p class="font-body text-body-sm text-light-on-surface-variant">The server assigns the internal Patient ID. Potential duplicates are reviewed, never merged automatically.</p>
    </header>
    <main class="p-6">
      <form class="grid max-w-3xl grid-cols-1 gap-4 md:grid-cols-2" @submit.prevent="registerPatient">
        <label><span class="mb-1 block text-body-sm">First name</span><input v-model.trim="form.first_name" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">Middle name</span><input v-model.trim="form.middle_name" class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">Last name</span><input v-model.trim="form.last_name" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">Sex</span><select v-model="form.sex" required class="w-full rounded border border-light-outline-variant px-3 py-2"><option value="female">Female</option><option value="male">Male</option></select></label>
        <label><span class="mb-1 block text-body-sm">Date of birth</span><input v-model="form.date_of_birth" required type="date" class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">Preferred language</span><input v-model="form.preferred_language" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">Phone number</span><input v-model.trim="form.phone_number" required type="tel" class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">Region</span><input v-model.trim="form.address.region" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">City</span><input v-model.trim="form.address.city" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <div class="md:col-span-2">
          <button :disabled="loading" class="rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ loading ? 'Registering…' : 'Register patient' }}</button>
        </div>
      </form>
      <ApiFeedback :loading="loading" :error="error" label="patient registration" />
      <p v-if="message" class="mt-4 text-body-sm" role="status">{{ message }}</p>
      <section v-if="created !== null" class="mt-5">
        <h2 class="font-headline text-title-md">Patient registered</h2>
        <p v-if="created.id" class="mt-2 font-mono text-mono-sm">Patient UUID: {{ created.id }}</p>
        <p class="mt-2 text-body-sm text-light-on-surface-variant">Possible duplicate review is performed by the server; no automatic merge is attempted.</p>
      </section>
      <section v-if="duplicates !== null || duplicateError" class="mt-5">
        <ApiFeedback :loading="duplicateLoading" :error="duplicateError" :empty="!duplicateLoading && !duplicateError && duplicateCount === 0" label="possible duplicates" />
        <p v-if="duplicates !== null && !duplicateError" class="mt-2 text-body-sm text-light-on-surface-variant">{{ duplicateCount }} candidate record(s) returned. Candidate field mapping is not specified; review details are not guessed.</p>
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

const form = reactive({
  first_name: '',
  middle_name: '',
  last_name: '',
  sex: 'female',
  date_of_birth: '',
  preferred_language: 'am',
  phone_number: '',
  address: { region: '', city: '' },
})
const loading = ref(false)
const error = ref(null)
const created = ref(null)
const duplicates = ref(null)
const duplicateLoading = ref(false)
const duplicateError = ref(null)
const duplicateCount = ref(0)
const message = ref('')

const registerPatient = async () => {
  loading.value = true
  error.value = null
  duplicates.value = null
  duplicateCount.value = 0
  duplicateError.value = null
  message.value = ''
  try {
    const payload = {
      first_name: form.first_name,
      last_name: form.last_name,
      sex: form.sex,
      date_of_birth: form.date_of_birth,
      preferred_language: form.preferred_language,
      phone_number: form.phone_number,
      address: { ...form.address },
    }
    if (form.middle_name) payload.middle_name = form.middle_name
    const response = await api.post('/patients', payload, { headers: { 'Idempotency-Key': createRequestId() } })
    created.value = response.data
    if (response.data?.id) {
      duplicateLoading.value = true
      try {
        const duplicateResponse = await api.get(`/patients/${encodeURIComponent(response.data.id)}/possible-duplicates`)
        duplicates.value = duplicateResponse.data
        duplicateCount.value = Array.isArray(duplicateResponse.data) ? duplicateResponse.data.length : 0
      } catch (requestError) {
        duplicateError.value = requestError
      } finally {
        duplicateLoading.value = false
      }
    } else {
      message.value = 'Patient registered. The response did not include an ID for duplicate review.'
    }
  } catch (requestError) {
    created.value = null
    error.value = requestError
  } finally {
    loading.value = false
  }
}
</script>
