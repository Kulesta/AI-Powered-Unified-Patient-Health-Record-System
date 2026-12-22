<template>
  <section class="m-6 rounded-md border border-light-outline-variant bg-light-surface-container-lowest p-4">
    <div class="mb-3 flex items-center justify-between gap-3">
      <div>
        <h2 class="font-headline text-title-md text-light-on-surface">{{ title }}</h2>
        <p class="font-mono text-mono-sm text-light-on-surface-variant">{{ endpoint }}</p>
      </div>
      <button type="button" class="rounded border border-light-outline-variant px-3 py-1.5 text-body-sm" :disabled="loading" @click="load">
        Refresh
      </button>
    </div>
    <ApiFeedback :loading="loading" :error="error" :empty="loaded && !loading && !error && isEmpty" :label="label" />
    <p v-if="loaded && !loading && !error && !isEmpty" class="text-body-sm text-light-on-surface-variant">
      {{ summary }}. This endpoint's item field mapping is not defined, so details aren't rendered here.
    </p>
  </section>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import api from '@/api/axios'
import ApiFeedback from '@/components/ApiFeedback.vue'

const props = defineProps({
  endpoint: { type: String, required: true },
  title: { type: String, required: true },
  label: { type: String, default: 'records' },
  paginate: { type: Boolean, default: true },
})

const loading = ref(false)
const error = ref(null)
const result = ref(null)
const isEmpty = computed(() => Array.isArray(result.value) ? result.value.length === 0 : result.value == null)
const summary = computed(() => Array.isArray(result.value) ? `${result.value.length} ${props.label} returned` : `${props.label} data returned`)
const loaded = ref(false)

const load = async () => {
  loading.value = true
  error.value = null
  try {
    const config = props.paginate ? { params: { page: 1, per_page: 20 } } : undefined
    const response = await api.get(props.endpoint, config)
    result.value = response.data
  } catch (requestError) {
    result.value = null
    error.value = requestError
  } finally {
    loaded.value = true
    loading.value = false
  }
}

onMounted(load)
</script>
