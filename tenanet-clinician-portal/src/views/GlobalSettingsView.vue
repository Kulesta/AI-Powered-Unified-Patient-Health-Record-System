<template>
  <AppLayout role="super-admin">
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Super Admin General Settings</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">Platform security, integrations, and audit retention settings.</p>
      </div>
      <span class="px-3 py-1 rounded-full bg-light-surface-container text-light-on-surface font-label text-label-sm">No Clinical PHI Access</span>
    </header>
    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      <section class="lg:col-span-7 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-5">
        <h2 class="font-headline text-title-lg">Authentication &amp; Session Policy</h2>
        <div class="grid sm:grid-cols-2 gap-4">
          <label v-for="name in securityFields" :key="name" class="flex flex-col gap-1">
            <span class="font-label text-label-md">{{ name }}</span>
            <input disabled class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-low text-body-md" value="Read-only: response field mapping unspecified">
          </label>
        </div>
        <h2 class="font-headline text-title-lg">External Integrations &amp; AI Guardrails</h2>
        <div v-for="name in integrationFields" :key="name" class="flex items-center justify-between rounded bg-light-surface-container-low p-3">
          <span class="font-label text-label-md">{{ name }}</span><input disabled type="checkbox" class="w-5 h-5">
        </div>
        <h2 class="font-headline text-title-lg">Audit Retention &amp; Platform Maintenance</h2>
        <div class="grid sm:grid-cols-2 gap-4">
          <label v-for="name in maintenanceFields" :key="name" class="flex flex-col gap-1">
            <span class="font-label text-label-md">{{ name }}</span>
            <input disabled class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-low text-body-md" value="Read-only: response field mapping unspecified">
          </label>
        </div>
        <button type="button" disabled title="Settings update request schema is unspecified." class="self-end px-5 py-2.5 rounded bg-light-surface-container text-light-on-surface-variant font-label text-label-md cursor-not-allowed">Save unavailable</button>
      </section>
      <aside class="lg:col-span-5 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-3">
        <h2 class="font-headline text-title-lg">Participating Facilities Status</h2>
        <ApiFeedback :loading="facilitiesLoading" :error="facilitiesError" :empty="facilitiesLoaded && !facilitiesLoading && !facilitiesError && facilitiesCount === 0" label="facilities" />
        <p v-if="facilitiesLoaded && !facilitiesError" class="text-body-sm text-light-on-surface-variant">{{ facilitiesCount }} facility record(s) loaded. Facility detail fields are not defined by this response contract.</p>
        <button type="button" :disabled="facilitiesLoading" @click="loadFacilities" class="self-start rounded border border-light-outline-variant px-3 py-1.5 text-body-sm">Refresh facilities</button>
        <ApiFeedback :loading="settingsLoading" :error="settingsError" label="global settings" />
        <p v-if="settingsLoaded && !settingsError" class="text-body-sm text-light-on-surface-variant">Global settings retrieved; values are not rendered without a documented response-field mapping.</p>
        <button type="button" :disabled="settingsLoading" @click="loadSettings" class="self-start rounded border border-light-outline-variant px-3 py-1.5 text-body-sm">Refresh settings</button>
      </aside>
    </main>
  </AppLayout>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'

const securityFields = ['Failed login lockout', 'Portal idle timeout', 'Break-glass duration', 'MFA policy']
const integrationFields = ['Fayda identity integration', 'Patient reminders', 'Clinical AI assistant']
const maintenanceFields = ['Default interface language', 'Audit retention', 'Backup window']
const facilitiesLoading = ref(false)
const facilitiesLoaded = ref(false)
const facilitiesError = ref(null)
const facilitiesCount = ref(0)
const settingsLoading = ref(false)
const settingsLoaded = ref(false)
const settingsError = ref(null)

const loadFacilities = async () => {
  facilitiesLoading.value = true
  facilitiesError.value = null
  try {
    const { data } = await api.get('/admin/platform/facilities', { params: { page: 1, per_page: 20 } })
    facilitiesCount.value = Array.isArray(data) ? data.length : 0
  } catch (error) {
    facilitiesError.value = error
  } finally {
    facilitiesLoaded.value = true
    facilitiesLoading.value = false
  }
}

const loadSettings = async () => {
  settingsLoading.value = true
  settingsError.value = null
  try {
    await api.get('/admin/platform/settings')
  } catch (error) {
    settingsError.value = error
  } finally {
    settingsLoaded.value = true
    settingsLoading.value = false
  }
}

onMounted(() => Promise.all([loadFacilities(), loadSettings()]))
</script>
