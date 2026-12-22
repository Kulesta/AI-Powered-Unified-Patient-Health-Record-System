<template>
  <AppLayout role="clinician">
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex flex-wrap items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Clinician Dashboard &amp; Outpatient Queue</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">Live facility overview and operational lists.</p>
      </div>
      <div class="flex items-center gap-3">
        <router-link to="/qr-lookup" class="rounded border border-light-outline-variant px-3 py-2 text-light-primary">Patient card lookup</router-link>
        <button type="button" disabled title="Queue row identifiers and transition response schema are unspecified." class="rounded bg-light-surface-container px-4 py-2 text-light-on-surface-variant cursor-not-allowed">Call Next unavailable</button>
      </div>
    </header>
    <main class="p-6 flex flex-col gap-6">
      <ApiFeedback :loading="overviewLoading" :error="overviewError" label="dashboard overview" />
      <section class="grid grid-cols-1 md:grid-cols-4 gap-4">
        <article class="rounded-md border border-light-outline-variant bg-light-surface-container-lowest p-4">
          <span class="font-label text-label-md text-light-on-surface-variant block">Dashboard</span>
          <strong class="font-headline text-title-lg">{{ overviewLoaded && !overviewError ? 'Connected' : '—' }}</strong>
        </article>
        <article v-for="item in collections" :key="item.key" class="rounded-md border border-light-outline-variant bg-light-surface-container-lowest p-4">
          <span class="font-label text-label-md text-light-on-surface-variant block">{{ item.label }}</span>
          <strong class="font-headline text-headline-lg">{{ item.count }}</strong>
          <ApiFeedback :loading="item.loading" :error="item.error" :empty="item.loaded && !item.loading && !item.error && item.count === 0" :label="item.label.toLowerCase()" />
        </article>
      </section>
      <section class="rounded-md border border-light-outline-variant bg-light-surface-container-lowest shadow-sm overflow-hidden">
        <div class="px-5 py-4 border-b border-light-outline-variant">
          <h2 class="font-headline text-title-lg">Outpatient Queue</h2>
          <p class="font-body text-body-sm text-light-on-surface-variant">Queue response fields are not specified; record details and transitions are withheld rather than inferred.</p>
        </div>
        <div class="overflow-x-auto">
          <table class="w-full text-left border-collapse">
            <thead class="bg-light-surface-container-low border-b border-light-outline-variant">
              <tr><th class="px-4 py-3 font-label text-label-md">Queue entries</th><th class="px-4 py-3 font-label text-label-md">Details</th></tr>
            </thead>
            <tbody><tr><td colspan="2" class="px-4 py-5 text-body-sm text-light-on-surface-variant">{{ queueCount }} queue record(s) loaded.</td></tr></tbody>
          </table>
        </div>
        <ApiFeedback :loading="queueLoading" :error="queueError" :empty="queueLoaded && !queueLoading && !queueError && queueCount === 0" label="queue entries" />
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'

const overviewLoading = ref(false)
const overviewLoaded = ref(false)
const overviewError = ref(null)
const queueLoading = ref(false)
const queueLoaded = ref(false)
const queueError = ref(null)
const queueCount = ref(0)
const collections = reactive([
  { key: 'appointments', label: 'Appointments', count: 0, loading: false, loaded: false, error: null },
  { key: 'visits', label: 'Visits', count: 0, loading: false, loaded: false, error: null },
  { key: 'workflows', label: 'Workflows', count: 0, loading: false, loaded: false, error: null },
  { key: 'workflow-instances', label: 'Workflow instances', count: 0, loading: false, loaded: false, error: null },
])

const loadOverview = async () => {
  overviewLoading.value = true
  overviewError.value = null
  try { await api.get('/dashboard/overview') } catch (error) { overviewError.value = error } finally {
    overviewLoaded.value = true
    overviewLoading.value = false
  }
}
const loadQueue = async () => {
  queueLoading.value = true
  queueError.value = null
  try {
    const { data } = await api.get('/queue', { params: { page: 1, per_page: 20 } })
    queueCount.value = Array.isArray(data) ? data.length : 0
  } catch (error) {
    queueError.value = error
    queueCount.value = 0
  } finally { queueLoaded.value = true; queueLoading.value = false }
}
const loadCollection = async (item) => {
  item.loading = true
  item.error = null
  const endpoint = item.key === 'workflow-instances' ? '/workflow-instances' : `/${item.key}`
  try {
    const { data } = await api.get(endpoint, { params: { page: 1, per_page: 20 } })
    item.count = Array.isArray(data) ? data.length : 0
  } catch (error) { item.error = error; item.count = 0 } finally {
    item.loaded = true
    item.loading = false
  }
}
onMounted(() => Promise.all([loadOverview(), loadQueue(), ...collections.map(loadCollection)]))
</script>
