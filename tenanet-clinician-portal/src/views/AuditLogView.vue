<template>
  <AppLayout role="super-admin">
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Platform-Wide System Audit Logs</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">Permitted security, governance, and integration events. Audit records are read-only.</p>
      </div>
      <button type="button" disabled title="Export request parameters are unspecified." class="px-4 py-2 rounded bg-light-surface-container text-light-on-surface-variant font-label text-label-md cursor-not-allowed">Export unavailable</button>
    </header>
    <main class="p-6 flex flex-col gap-6">
      <section class="grid gap-4 md:grid-cols-3">
        <label><span class="mb-1 block text-body-sm">Search</span><input v-model.trim="filters.search" class="w-full rounded border border-light-outline-variant px-3 py-2" placeholder="Search events"></label>
        <label><span class="mb-1 block text-body-sm">From date</span><input v-model="filters.from" type="date" class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <label><span class="mb-1 block text-body-sm">To date</span><input v-model="filters.to" type="date" class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <div class="md:col-span-3 flex items-center gap-3">
          <button type="button" :disabled="loading" @click="loadEvents" class="rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ loading ? 'Searching…' : 'Search audit events' }}</button>
          <ApiFeedback :loading="loading" :error="error" :empty="loaded && !loading && !error && !eventCount" label="audit events" />
        </div>
      </section>
      <section class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md shadow-sm overflow-hidden">
        <div class="px-5 py-4 border-b border-light-outline-variant">
          <h2 class="font-headline text-title-lg">Audit event results</h2>
        </div>
        <div class="overflow-x-auto">
          <table class="w-full text-left border-collapse">
            <thead class="bg-light-surface-container-low border-b border-light-outline-variant">
              <tr><th class="px-4 py-3 font-label text-label-md">Permitted events</th><th class="px-4 py-3 font-label text-label-md">Result</th></tr>
            </thead>
            <tbody><tr><td colspan="2" class="px-4 py-5 text-body-sm text-light-on-surface-variant">
              <template v-if="loaded && !error">{{ eventCount }} event(s) returned. The specification does not define audit response field names; event details are not guessed or displayed.</template>
              <template v-else>No search results loaded.</template>
            </td></tr></tbody>
          </table>
        </div>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { reactive, ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'

const filters = reactive({ search: '', from: '', to: '' })
const loading = ref(false)
const loaded = ref(false)
const error = ref(null)
const eventCount = ref(0)

const loadEvents = async () => {
  loading.value = true
  error.value = null
  const params = { page: 1, per_page: 20 }
  if (filters.search) params.search = filters.search
  if (filters.from) params.from = filters.from
  if (filters.to) params.to = filters.to
  try {
    const { data } = await api.get('/audit/events', { params })
    eventCount.value = Array.isArray(data) ? data.length : 0
  } catch (requestError) {
    error.value = requestError
    eventCount.value = 0
  } finally {
    loaded.value = true
    loading.value = false
  }
}
</script>
