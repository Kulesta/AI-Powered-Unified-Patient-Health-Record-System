import { ref } from 'vue'
import api from '@/api/axios'
import { createRequestId } from '@/api/requestId'

export function useAIPolling() {
  const status = ref('idle')
  const queryId = ref(null)
  const jobId = ref(null)
  const answer = ref(null)
  const citations = ref([])
  const failureReason = ref(null)
  let pollInterval = null
  let pollInFlight = false

  const submitQuery = async (patientId, encounterId, query, purpose = 'continuity_of_care', language = 'en') => {
    stopPolling()
    status.value = 'processing'
    queryId.value = null
    jobId.value = null
    answer.value = null
    citations.value = []
    failureReason.value = null

    try {
      const { data } = await api.post('/ai/clinical-assistant/queries', {
        patient_id: patientId,
        encounter_id: encounterId,
        purpose,
        query,
        language,
      }, { headers: { 'Idempotency-Key': createRequestId() } })

      queryId.value = data.query_id
      jobId.value = data.job_id
      status.value = data.status
      startPolling()
    } catch (error) {
      status.value = 'failed'
      failureReason.value = error.message || 'The AI request could not be submitted.'
    }
  }

  const poll = async () => {
    if (pollInFlight || !queryId.value) return
    pollInFlight = true
    try {
      const path = `/ai/clinical-assistant/queries/${encodeURIComponent(queryId.value)}`
      const [{ data: query }, job] = await Promise.all([
        api.get(path),
        jobId.value ? api.get(`/jobs/${encodeURIComponent(jobId.value)}`) : Promise.resolve({ data: null }),
      ])
      status.value = job.data?.status || query.status

      if (['queued', 'processing'].includes(status.value)) return
      if (status.value === 'completed') {
        const [response, evidence] = await Promise.all([
          api.get(`${path}/response`),
          api.get(`${path}/evidence`),
        ])
        answer.value = response.data
        citations.value = evidence.data
      }

      if (['completed', 'failed', 'cancelled'].includes(status.value)) stopPolling()
    } catch (error) {
      status.value = 'failed'
      failureReason.value = error.message || 'The AI request could not be checked.'
      stopPolling()
    } finally {
      pollInFlight = false
    }
  }

  const startPolling = () => {
    stopPolling()
    pollInterval = setInterval(poll, 2000)
  }

  const stopPolling = () => {
    if (pollInterval) {
      clearInterval(pollInterval)
      pollInterval = null
    }
  }

  return {
    status,
    queryId,
    jobId,
    answer,
    citations,
    failureReason,
    submitQuery,
    stopPolling,
  }
}
