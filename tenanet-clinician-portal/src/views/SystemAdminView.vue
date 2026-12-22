<template>
  <AppLayout role="system-admin">
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex flex-wrap items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">System Admin: RBAC Matrix &amp; External Service Health</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">Technical operations and external interfaces. Clinical data remains outside this scope.</p>
      </div>
      <span class="px-3 py-1 rounded-full bg-light-surface-container text-light-on-surface-variant font-label text-label-sm">Server-reported status only</span>
    </header>
    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      <section class="lg:col-span-6 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-3">
        <h2 class="font-headline text-title-lg">External Interfaces &amp; Worker Status</h2>
        <ApiFeedback :loading="integrationsLoading" :error="integrationsError" :empty="integrationsLoaded && !integrationsLoading && !integrationsError && !integrationCount" label="integration statuses" />
        <div class="p-3.5 rounded bg-light-surface-container-low">
          <span class="font-label text-label-md block">Integration health</span>
          <span v-if="integrationsLoaded && !integrationsError" class="font-body text-body-sm text-light-on-surface-variant">{{ integrationCount }} integration record(s) returned; status fields are not specified in the contract.</span>
        </div>
        <ApiFeedback :loading="queuesLoading" :error="queuesError" :empty="queuesLoaded && !queuesLoading && !queuesError && !queueCount" label="queue health records" />
        <div class="p-3.5 rounded bg-light-surface-container-low">
          <span class="font-label text-label-md block">Operational queues</span>
          <span v-if="queuesLoaded && !queuesError" class="font-body text-body-sm text-light-on-surface-variant">{{ queueCount }} queue health record(s) returned; status fields are not specified.</span>
        </div>
        <ApiFeedback :loading="overviewLoading" :error="overviewError" label="system overview" />
        <div v-if="overviewLoaded && !overviewError" class="p-3.5 rounded bg-light-surface-container-low font-body text-body-sm">System overview loaded from the API.</div>
        <button type="button" @click="refresh" :disabled="loading" class="self-start rounded border border-light-outline-variant px-3 py-1.5 text-body-sm">{{ loading ? 'Refreshing…' : 'Refresh health' }}</button>
      </section>
      <section class="lg:col-span-6 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-3">
        <h2 class="font-headline text-title-lg">Role Boundaries</h2>
        <p class="font-body text-body-sm text-light-on-surface-variant">Patient, Card Room Staff, Doctor, Lab Technician, Radiologist, Facility Admin, System Admin, Super Admin, Emergency Responder.</p>
        <div class="p-3.5 rounded bg-info-container text-on-info-container text-body-sm">Role assignment alone does not grant clinical access; facility membership, purpose, and category are evaluated by the backend.</div>
        <div class="p-3.5 rounded bg-warning-container text-on-warning-container text-body-sm"><strong>System Admin scope:</strong> operational health only. The specification states exact authority still requires project-owner confirmation.</div>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'

const integrationCount = ref(0)
const integrationsLoading = ref(false)
const integrationsLoaded = ref(false)
const integrationsError = ref(null)
const queueCount = ref(0)
const queuesLoading = ref(false)
const queuesLoaded = ref(false)
const queuesError = ref(null)
const overviewLoading = ref(false)
const overviewLoaded = ref(false)
const overviewError = ref(null)
const loading = computed(() => integrationsLoading.value || queuesLoading.value || overviewLoading.value)

const loadIntegrations = async () => {
  integrationsLoading.value = true
  integrationsError.value = null
  try {
    const { data } = await api.get('/admin/system/integrations', { params: { page: 1, per_page: 20 } })
    integrationCount.value = Array.isArray(data) ? data.length : 0
  } catch (error) { integrationsError.value = error } finally {
    integrationsLoaded.value = true
    integrationsLoading.value = false
  }
}
const loadQueues = async () => {
  queuesLoading.value = true
  queuesError.value = null
  try {
    const { data } = await api.get('/admin/system/queues', { params: { page: 1, per_page: 20 } })
    queueCount.value = Array.isArray(data) ? data.length : 0
  } catch (error) { queuesError.value = error } finally {
    queuesLoaded.value = true
    queuesLoading.value = false
  }
}
const loadOverview = async () => {
  overviewLoading.value = true
  overviewError.value = null
  try { await api.get('/admin/system/overview') } catch (error) { overviewError.value = error } finally {
    overviewLoaded.value = true
    overviewLoading.value = false
  }
}
const refresh = () => Promise.all([loadIntegrations(), loadQueues(), loadOverview()])
onMounted(refresh)
</script>
