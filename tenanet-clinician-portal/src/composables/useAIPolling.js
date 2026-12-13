import { ref } from 'vue';
import api from '@/api/axios';

export function useAIPolling() {
  const status = ref('IDLE'); // IDLE, PROCESSING, COMPLETED, REFUSED, FAILED, INSUFFICIENT_EVIDENCE
  const queryId = ref(null);
  const answer = ref(null);
  const citations = ref([]);
  const failureReason = ref(null);
  let pollInterval = null;

  const submitQuery = async (patientId, question, purpose = 'CONSULTATION') => {
    // Reset state
    status.value = 'PROCESSING';
    queryId.value = null;
    answer.value = null;
    citations.value = [];
    failureReason.value = null;

    try {
      const response = await api.post('/ai/ask', {
        patient_id: patientId,
        question,
        purpose,
      });

      queryId.value = response.data.query_id;
      startPolling();

    } catch (error) {
      status.value = 'FAILED';
      failureReason.value = error.response?.data?.message || 'LLM_PROVIDER_UNAVAILABLE';
    }
  };

  const startPolling = () => {
    pollInterval = setInterval(async () => {
      try {
        const response = await api.get(`/ai/query/${queryId.value}`);
        const data = response.data;

        status.value = data.status;

        if (data.status === 'COMPLETED') {
          answer.value = data.answer;
          citations.value = data.citations || [];
          stopPolling();
        } else if (data.status === 'REFUSED') {
          failureReason.value = data.reason || 'Citation validation failed';
          stopPolling();
        } else if (data.status === 'INSUFFICIENT_EVIDENCE') {
          stopPolling();
        } else if (data.status === 'FAILED') {
          failureReason.value = data.reason || 'AI service unavailable';
          stopPolling();
        }
        // If still PROCESSING, keep polling
      } catch (error) {
        status.value = 'FAILED';
        failureReason.value = 'Network error during polling';
        stopPolling();
      }
    }, 2000); // Poll every 2 seconds
  };

  const stopPolling = () => {
    if (pollInterval) {
      clearInterval(pollInterval);
      pollInterval = null;
    }
  };

  return {
    status,
    queryId,
    answer,
    citations,
    failureReason,
    submitQuery,
    stopPolling,
  };
}