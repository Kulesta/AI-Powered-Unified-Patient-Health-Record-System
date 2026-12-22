<template>
  <AppLayout role="appointments">
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex flex-wrap items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Appointment Scheduling &amp; Reminder Status</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">Appointments are loaded from the API. Reminder delivery details and SMS retry actions are not specified for this portal.</p>
      </div>
      <button type="button" @click="showSchedule = !showSchedule" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md">
        {{ showSchedule ? 'Close form' : '+ Schedule Visit' }}
      </button>
    </header>

    <main class="p-6 flex flex-col gap-6">
      <section class="grid gap-4 md:grid-cols-3">
        <article class="rounded-md border border-light-outline-variant bg-light-surface-container-lowest p-4">
          <span class="font-label text-label-md text-light-on-surface-variant block">Permitted appointments</span>
          <strong class="font-headline text-headline-lg">{{ appointments.length }}</strong>
        </article>
        <article class="rounded-md border border-light-outline-variant bg-light-surface-container-lowest p-4 md:col-span-2">
          <ApiFeedback :loading="loading" :error="error" :empty="loaded && !loading && !error && appointments.length === 0" label="appointments" />
          <button type="button" :disabled="loading" @click="loadAppointments" class="rounded border border-light-outline-variant px-3 py-1.5 text-body-sm">Refresh appointments</button>
        </article>
      </section>

      <section v-if="showSchedule" class="rounded-md border border-light-outline-variant bg-light-surface-container-lowest p-5">
        <h2 class="font-headline text-title-lg mb-4">Schedule an appointment</h2>
        <form class="grid gap-4 md:grid-cols-2" @submit.prevent="createAppointment">
          <label><span class="mb-1 block text-body-sm">Patient UUID</span><input v-model.trim="form.patient_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
          <label><span class="mb-1 block text-body-sm">Facility UUID</span><input v-model.trim="form.facility_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
          <label><span class="mb-1 block text-body-sm">Department UUID</span><input v-model.trim="form.department_id" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
          <label><span class="mb-1 block text-body-sm">Scheduled time (ISO 8601 with offset)</span><input v-model.trim="form.scheduled_at" required placeholder="2026-12-25T09:00:00+03:00" class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
          <label><span class="mb-1 block text-body-sm">Time zone</span><input v-model="form.time_zone" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
          <label><span class="mb-1 block text-body-sm">Reason</span><input v-model.trim="form.reason" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
          <div class="md:col-span-2">
            <button :disabled="submitting" class="rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ submitting ? 'Scheduling…' : 'Create appointment' }}</button>
            <ApiFeedback :loading="submitting" :error="submitError" label="appointment" />
            <p v-if="created" class="mt-2 text-body-sm" role="status">Appointment request accepted. Refresh the list to see the current server state.</p>
          </div>
        </form>
      </section>

      <section class="rounded-md border border-light-outline-variant bg-light-surface-container-lowest shadow-sm overflow-hidden">
        <div class="px-5 py-4 border-b border-light-outline-variant">
          <h2 class="font-headline text-title-lg">Appointments</h2>
        </div>
        <div class="overflow-x-auto">
          <table class="w-full text-left border-collapse">
            <thead class="bg-light-surface-container-low border-b border-light-outline-variant">
              <tr><th class="px-4 py-3 font-label text-label-md">Appointment records</th><th class="px-4 py-3 font-label text-label-md">Data</th></tr>
            </thead>
            <tbody>
              <tr v-if="appointments.length === 0"><td colspan="2" class="px-4 py-8 text-center text-body-sm text-light-on-surface-variant">No appointment records returned.</td></tr>
              <tr v-else><td colspan="2" class="px-4 py-4 text-body-sm text-light-on-surface-variant">{{ appointments.length }} record(s) loaded. The API specification does not define appointment list response fields, so record details are withheld rather than guessed.</td></tr>
            </tbody>
          </table>
        </div>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'
import { createRequestId } from '@/api/requestId'

const appointments = ref([])
const loading = ref(false)
const loaded = ref(false)
const error = ref(null)
const showSchedule = ref(false)
const submitting = ref(false)
const submitError = ref(null)
const created = ref(false)
const form = reactive({
  patient_id: '',
  facility_id: '',
  department_id: '',
  scheduled_at: '',
  time_zone: 'Africa/Addis_Ababa',
  reason: '',
})

const loadAppointments = async () => {
  loading.value = true
  error.value = null
  try {
    const { data } = await api.get('/appointments', { params: { page: 1, per_page: 20 } })
    appointments.value = Array.isArray(data) ? data : []
  } catch (requestError) {
    error.value = requestError
    appointments.value = []
  } finally {
    loaded.value = true
    loading.value = false
  }
}

const createAppointment = async () => {
  submitting.value = true
  submitError.value = null
  created.value = false
  try {
    await api.post('/appointments', { ...form }, { headers: { 'Idempotency-Key': createRequestId() } })
    created.value = true
    await loadAppointments()
  } catch (requestError) {
    submitError.value = requestError
  } finally {
    submitting.value = false
  }
}

onMounted(loadAppointments)
</script>
