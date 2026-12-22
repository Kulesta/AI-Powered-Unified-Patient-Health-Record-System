<template>
  <AppLayout role="qr-lookup">
    <header class="px-6 py-4 border-b border-light-outline-variant bg-light-surface-container-lowest">
      <h1 class="font-headline text-headline-md text-light-on-surface">Protected Patient Card Lookup</h1>
      <p class="font-body text-body-sm text-light-on-surface-variant">A QR carries only an opaque token. Lookup identifies the patient but does not grant clinical access.</p>
    </header>
    <main class="p-6">
      <form class="grid max-w-2xl gap-4 rounded border border-light-outline-variant bg-light-surface-container-lowest p-5" @submit.prevent="lookup">
        <label><span class="mb-1 block text-body-sm">Opaque QR token</span><input v-model.trim="opaqueToken" required autocomplete="off" class="w-full rounded border border-light-outline-variant px-3 py-2"></label>
        <button :disabled="loading" class="justify-self-start rounded bg-light-primary px-4 py-2 text-light-on-primary">{{ loading ? 'Looking up…' : 'Look up patient card' }}</button>
        <ApiFeedback :loading="loading" :error="error" label="patient card lookup" />
        <p v-if="result !== null" class="text-body-sm" role="status">Lookup completed by the server. Continue through authorized patient workflows; scanning alone does not grant record access.</p>
      </form>
    </main>
  </AppLayout>
</template>

<script setup>
import { ref } from 'vue'
import AppLayout from '@/layouts/AppLayout.vue'
import ApiFeedback from '@/components/ApiFeedback.vue'
import api from '@/api/axios'

const opaqueToken = ref('')
const loading = ref(false)
const error = ref(null)
const result = ref(null)

const lookup = async () => {
  loading.value = true
  error.value = null
  result.value = null
  try {
    const { data } = await api.post('/patient-card/lookup', { opaque_token: opaqueToken.value })
    result.value = data
  } catch (requestError) {
    error.value = requestError
  } finally {
    loading.value = false
  }
}
</script>
