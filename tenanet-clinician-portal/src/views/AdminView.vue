<template>
  <AppLayout role="facility-admin">
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Facility Configuration, Staff Memberships &amp; Audit Review</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">Configuration and records are scoped by the server to the active facility.</p>
      </div>
      <span class="px-3 py-1 rounded-full bg-info-container text-on-info-container font-label text-label-sm">Facility scope enforced by API</span>
    </header>

    <main class="p-6 flex flex-col gap-6">
      <section class="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col gap-3">
          <div class="flex items-center justify-between">
            <h2 class="font-headline text-title-lg">Local Workflow Configuration</h2>
            <button type="button" disabled title="Workflow mutation payload is not defined in the API specification." class="px-3 py-1 rounded bg-light-surface-container text-light-on-surface-variant font-label text-label-sm cursor-not-allowed">Save unavailable</button>
          </div>
          <ApiFeedback :loading="workflowLoading" :error="workflowError" :empty="workflowLoaded && !workflowLoading && !workflowError && !workflowCount" label="workflows" />
          <p v-if="workflowLoaded && !workflowError" class="text-body-sm text-light-on-surface-variant">{{ workflowCount }} workflow record(s) loaded. The response fields are unspecified, so configuration values are not inferred.</p>
          <label class="flex items-center justify-between p-2.5 rounded bg-light-surface-container-low cursor-not-allowed">
            <span class="font-label text-label-md">Enable Triage Step Before OPD</span><input type="checkbox" disabled class="w-4 h-4">
          </label>
          <div class="grid grid-cols-2 gap-3">
            <label class="flex flex-col gap-1"><span class="text-body-sm">Step Order</span><select disabled class="rounded border border-light-outline-variant px-2.5 py-1.5"><option>Unavailable</option></select></label>
            <label class="flex flex-col gap-1"><span class="text-body-sm">Document Transfer</span><select disabled class="rounded border border-light-outline-variant px-2.5 py-1.5"><option>Unavailable</option></select></label>
          </div>
          <p class="text-body-sm text-light-on-surface-variant">Changes remain unavailable until the workflow write payload schema is defined.</p>
          <button type="button" :disabled="workflowLoading" @click="loadWorkflows" class="self-start rounded border border-light-outline-variant px-3 py-1.5 text-body-sm">Refresh workflows</button>
        </article>

        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col gap-3">
          <div class="flex items-center justify-between gap-2">
            <h2 class="font-headline text-title-lg">Facility Staff Memberships</h2>
            <button type="button" disabled title="Staff provisioning request schema is unspecified." class="px-3 py-1 rounded bg-light-surface-container text-light-on-surface-variant font-label text-label-sm cursor-not-allowed">Provision unavailable</button>
          </div>
          <ApiFeedback :loading="usersLoading" :error="usersError" :empty="usersLoaded && !usersLoading && !usersError && !usersCount" label="staff memberships" />
          <p v-if="usersLoaded && !usersError" class="text-body-sm text-light-on-surface-variant">{{ usersCount }} user record(s) loaded. User field schema is not defined, so details are not guessed.</p>
          <div class="grid grid-cols-2 gap-3">
            <label><span class="mb-1 block text-body-sm">Full name</span><input disabled class="w-full rounded border border-light-outline-variant bg-light-surface-container-low px-3 py-2"></label>
            <label><span class="mb-1 block text-body-sm">Phone number</span><input disabled class="w-full rounded border border-light-outline-variant bg-light-surface-container-low px-3 py-2"></label>
            <label><span class="mb-1 block text-body-sm">Facility role</span><select disabled class="w-full rounded border border-light-outline-variant bg-light-surface-container-low px-3 py-2"><option>Unavailable</option></select></label>
            <label><span class="mb-1 block text-body-sm">Department / room</span><input disabled class="w-full rounded border border-light-outline-variant bg-light-surface-container-low px-3 py-2"></label>
          </div>
          <button type="button" :disabled="usersLoading" @click="loadUsers" class="self-start rounded border border-light-outline-variant px-3 py-1.5 text-body-sm">Refresh staff list</button>
        </article>
      </section>

      <section class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md shadow-sm overflow-hidden">
        <div class="px-5 py-4 border-b border-light-outline-variant flex flex-wrap items-center justify-between gap-3">
          <div>
            <h2 class="font-headline text-title-lg">Immutable Audit Log</h2>
            <p class="text-body-sm text-light-on-surface-variant">Search is passed using the documented `search` query parameter.</p>
          </div>
          <form class="flex gap-2" @submit.prevent="loadAudit">
            <input v-model.trim="auditSearch" type="search" placeholder="Search events" class="rounded border border-light-outline-variant px-3 py-1.5">
            <button :disabled="auditLoading" class="rounded border border-light-outline-variant px-3 py-1.5 text-body-sm">Search</button>
          </form>
        </div>
        <ApiFeedback :loading="auditLoading" :error="auditError" :empty="auditLoaded && !auditLoading && !auditError && !auditCount" label="audit events" />
        <div v-if="auditLoaded && !auditError" class="p-5 text-body-sm text-light-on-surface-variant">{{ auditCount }} event(s) returned. The response item field names are not specified; sensitive event details are not guessed or rendered.</div>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'

const workflows = ref([])
const workflowLoading = ref(false)
const workflowLoaded = ref(false)
const workflowError = ref(null)
const workflowCount = ref(0)
const usersLoading = ref(false)
const usersLoaded = ref(false)
const usersError = ref(null)
const usersCount = ref(0)
const auditSearch = ref('')
const auditLoading = ref(false)
const auditLoaded = ref(false)
const auditError = ref(null)
const auditCount = ref(0)

const loadWorkflows = async () => {
  workflowLoading.value = true
  workflowError.value = null
  try {
    const { data } = await api.get('/admin/facility/workflows', { params: { page: 1, per_page: 20 } })
    workflows.value = Array.isArray(data) ? data : []
    workflowCount.value = workflows.value.length
  } catch (error) {
    workflows.value = []
    workflowError.value = error
  } finally {
    workflowLoaded.value = true
    workflowLoading.value = false
  }
}

const loadUsers = async () => {
  usersLoading.value = true
  usersError.value = null
  try {
    const { data } = await api.get('/admin/facility/users', { params: { page: 1, per_page: 20 } })
    usersCount.value = Array.isArray(data) ? data.length : 0
  } catch (error) {
    usersError.value = error
    usersCount.value = 0
  } finally {
    usersLoaded.value = true
    usersLoading.value = false
  }
}

const loadAudit = async () => {
  auditLoading.value = true
  auditError.value = null
  try {
    const params = { page: 1, per_page: 20 }
    if (auditSearch.value) params.search = auditSearch.value
    const { data } = await api.get('/audit/events', { params })
    auditCount.value = Array.isArray(data) ? data.length : 0
  } catch (error) {
    auditError.value = error
    auditCount.value = 0
  } finally {
    auditLoaded.value = true
    auditLoading.value = false
  }
}

onMounted(() => Promise.all([loadWorkflows(), loadUsers(), loadAudit()]))
</script>
