<template>
  <AppLayout role="super-admin">
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex items-center justify-between">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Super Admin Facility Onboarding &amp; Provisioning</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">Manage participating facilities using documented platform endpoints.</p>
      </div>
      <span class="px-3 py-1 rounded-full bg-light-surface-container text-light-on-surface font-label text-label-sm">No Clinical PHI Access</span>
    </header>
    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      <section class="lg:col-span-6 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <h2 class="font-headline text-title-lg">Onboard New Participating Facility</h2>
        <p class="text-body-sm text-light-on-surface-variant">Facility create and initial-admin payload schemas are not specified; provisioning is unavailable.</p>
        <label class="flex flex-col gap-1"><span class="font-label text-label-md">Facility Name</span><input v-model="newFacility.name" disabled class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-low"></label>
        <div class="grid grid-cols-3 gap-3">
          <label class="flex flex-col gap-1"><span class="font-label text-label-md">Type</span><select v-model="newFacility.type" disabled class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-low"><option>HOSPITAL</option></select></label>
          <label class="flex flex-col gap-1"><span class="font-label text-label-md">Region</span><input v-model="newFacility.region" disabled class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-low"></label>
          <label class="flex flex-col gap-1"><span class="font-label text-label-md">City</span><input v-model="newFacility.city" disabled class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-low"></label>
        </div>
        <h3 class="font-headline text-title-md border-t border-light-outline-variant pt-3">Initial Facility Admin Provisioning</h3>
        <div class="grid grid-cols-2 gap-3"><input v-model="newFacility.adminName" disabled placeholder="Admin Name" class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-low"><input v-model="newFacility.adminPhone" disabled placeholder="Admin Phone" class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-low"></div>
        <button type="button" disabled title="Create/provision request body is unspecified." class="px-4 py-2.5 rounded bg-light-surface-container text-light-on-surface-variant self-end cursor-not-allowed">Register/provision unavailable</button>
      </section>

      <section class="lg:col-span-6 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <h2 class="font-headline text-title-lg">Participating Facilities</h2>
        <ApiFeedback :loading="facilitiesLoading" :error="facilitiesError" :empty="loaded && !facilitiesLoading && !facilitiesError && facilityCount === 0" label="facilities" />
        <p v-if="loaded && !facilitiesError" class="text-body-sm text-light-on-surface-variant">{{ facilityCount }} facility record(s) loaded. List response properties are unspecified; details are not invented.</p>
        <button type="button" :disabled="facilitiesLoading" @click="loadFacilities" class="self-start rounded border border-light-outline-variant px-3 py-1.5 text-body-sm">Refresh facilities</button>
        <form class="grid gap-3 border-t border-light-outline-variant pt-4" @submit.prevent="updateFacility">
          <h3 class="font-headline text-title-md">Activate or suspend by facility UUID</h3>
          <label><span class="mb-1 block text-body-sm">Facility UUID</span><input v-model.trim="facilityId" required class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
          <label><span class="mb-1 block text-body-sm">Action</span><select v-model="facilityAction" class="w-full rounded border border-light-outline-variant px-3 py-2"><option value="activate">Activate</option><option value="suspend">Suspend</option></select></label>
          <button :disabled="actionLoading" class="justify-self-start rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ actionLoading ? 'Updating…' : 'Submit facility transition' }}</button>
          <ApiFeedback :loading="actionLoading" :error="actionError" label="facility transition" />
          <p v-if="actionComplete" class="text-body-sm" role="status">Transition request accepted; refresh the facility list to confirm server state.</p>
        </form>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'

const newFacility = reactive({ name: '', type: 'HOSPITAL', region: '', city: '', adminName: '', adminPhone: '' })
const facilitiesLoading = ref(false)
const facilitiesError = ref(null)
const facilityCount = ref(0)
const loaded = ref(false)
const facilityId = ref('')
const facilityAction = ref('activate')
const actionLoading = ref(false)
const actionError = ref(null)
const actionComplete = ref(false)

const loadFacilities = async () => {
  facilitiesLoading.value = true
  facilitiesError.value = null
  try {
    const { data } = await api.get('/admin/platform/facilities', { params: { page: 1, per_page: 20 } })
    facilityCount.value = Array.isArray(data) ? data.length : 0
  } catch (error) {
    facilitiesError.value = error
  } finally {
    loaded.value = true
    facilitiesLoading.value = false
  }
}

const updateFacility = async () => {
  actionLoading.value = true
  actionError.value = null
  actionComplete.value = false
  try {
    await api.post(`/admin/platform/facilities/${encodeURIComponent(facilityId.value)}/${facilityAction.value}`)
    actionComplete.value = true
    await loadFacilities()
  } catch (error) {
    actionError.value = error
  } finally {
    actionLoading.value = false
  }
}

onMounted(loadFacilities)
</script>
