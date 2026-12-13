<template>
  <AppLayout role="clinician">
    <!-- Top Context Header -->
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex flex-wrap items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Clinician Dashboard &amp; Outpatient Queue</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Felege Hiwot Comprehensive Specialized Hospital · Purpose: OPD Consultation · Dec 02, 2026 (EAT)
        </p>
      </div>
      <div class="flex flex-wrap items-center gap-3 shrink-0">
        <button @click="isQrModalOpen = true" type="button" class="inline-flex items-center gap-2 px-3.5 py-2 rounded border border-light-outline-variant bg-light-surface-container-lowest text-light-primary font-label text-label-md hover:bg-light-surface-container-low shrink-0">
          <span class="material-symbols-outlined text-title-md" aria-hidden="true">qr_code_scanner</span>
          <span>Scan QR</span>
        </button>
        <button type="button" class="inline-flex items-center gap-2 px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md hover:bg-light-primary-container shrink-0">
          <span class="material-symbols-outlined text-title-md" aria-hidden="true">campaign</span>
          <span>Call Next</span>
        </button>
      </div>
    </header>

    <main class="p-6 flex flex-col gap-6">
      <!-- Session Expiration & Network Status Strip -->
      <div class="p-3.5 rounded bg-warning-container text-on-warning-container flex flex-wrap items-center justify-between gap-3">
        <div class="flex items-center gap-2.5">
          <span class="material-symbols-outlined text-title-md shrink-0" aria-hidden="true">timer</span>
          <span class="font-body text-body-sm">
            <strong>Session expires in {{ sessionTime }}</strong> due to inactivity. · 
            <span class="font-mono text-mono-sm">Network: Online (Sync Active)</span>
          </span>
        </div>
        <button @click="extendSession" type="button" class="px-3 py-1 rounded bg-light-primary text-light-on-primary font-label text-label-sm shrink-0">
          Extend Session
        </button>
      </div>

      <!-- KPI Summary Row -->
      <section class="grid grid-cols-4 gap-4 items-stretch">
        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-4 shadow-sm flex flex-col justify-between gap-2">
          <span class="font-label text-label-md text-light-on-surface-variant">Waiting in Room 104</span>
          <div class="flex items-baseline justify-between">
            <span class="font-headline text-headline-lg tabular-nums text-light-on-surface">{{ queueStore.waitingCount }}</span>
            <span v-if="queueStore.urgentCount > 0" class="px-2 py-0.5 rounded-full bg-info-container text-on-info-container font-label text-label-sm">{{ queueStore.urgentCount }} URGENT</span>
          </div>
        </article>
        
        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-4 shadow-sm flex flex-col justify-between gap-2">
          <span class="font-label text-label-md text-light-on-surface-variant">In Service Now</span>
          <div class="flex items-baseline justify-between">
            <span class="font-mono text-title-lg tabular-nums text-light-primary">{{ queueStore.inServiceTicket?.sequence_number || 'N/A' }}</span>
            <span v-if="queueStore.inServiceTicket" class="px-2 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm">IN SERVICE</span>
          </div>
        </article>

        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-4 shadow-sm flex flex-col justify-between gap-2">
          <span class="font-label text-label-md text-light-on-surface-variant">Pending Lab / Imaging</span>
          <div class="flex items-baseline justify-between">
            <span class="font-headline text-headline-lg tabular-nums text-light-on-surface">4</span>
            <span class="px-2 py-0.5 rounded-full bg-warning-container text-on-warning-container font-label text-label-sm">1 STAT</span>
          </div>
        </article>

        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-4 shadow-sm flex flex-col justify-between gap-2">
          <span class="font-label text-label-md text-light-on-surface-variant">Completed Today</span>
          <div class="flex items-baseline justify-between">
            <span class="font-headline text-headline-lg tabular-nums text-light-on-surface">18</span>
            <span class="font-body text-body-sm text-light-on-surface-variant">1 No-Show</span>
          </div>
        </article>
      </section>

      <!-- Queue Table -->
      <section class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md shadow-sm overflow-hidden">
        <div class="px-5 py-4 border-b border-light-outline-variant flex items-center justify-between gap-4">
          <div>
            <h2 class="font-headline text-title-lg text-light-on-surface">Outpatient Queue — Internal Medicine (Room 104)</h2>
            <p class="font-body text-body-sm text-light-on-surface-variant">Facility-configured workflow: Registration → Triage → Consultation. Sequence locked per room/day.</p>
          </div>
          <div class="flex items-center gap-2">
            <span class="px-2.5 py-1 rounded-full bg-light-surface-container text-light-on-surface font-label text-label-sm">All ({{ queueStore.tickets.length }})</span>
            <span class="px-2.5 py-1 rounded-full bg-light-surface-container-low text-light-on-surface-variant font-label text-label-sm">Waiting</span>
            <span class="px-2.5 py-1 rounded-full bg-light-surface-container-low text-light-on-surface-variant font-label text-label-sm">Called</span>
            <span class="px-2.5 py-1 rounded-full bg-light-surface-container-low text-light-on-surface-variant font-label text-label-sm">In Service</span>
          </div>
        </div>

        <div class="overflow-x-auto">
          <table class="w-full text-left border-collapse">
            <thead class="bg-light-surface-container-low border-b border-light-outline-variant">
              <tr>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Ticket #</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Patient ID &amp; Name</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Priority</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Triage Vitals</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">State</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant text-right">Actions</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-light-outline-variant">
              <tr v-for="ticket in queueStore.tickets" :key="ticket.id" :class="{'bg-info-container/20': ticket.status === 'IN_SERVICE', 'hover:bg-light-surface-container-low': ticket.status !== 'IN_SERVICE'}">
                <td class="px-4 py-3 font-mono text-mono-md tabular-nums font-semibold" :class="ticket.status === 'IN_SERVICE' ? 'text-light-primary' : 'text-light-on-surface'">
                  {{ ticket.sequence_number }}
                </td>
                <td class="px-4 py-3">
                  <span class="font-body text-body-md font-semibold text-light-on-surface block">{{ ticket.patient_name }}</span>
                  <span class="font-mono text-mono-sm text-light-on-surface-variant">{{ ticket.patient_code }} · {{ ticket.demographics }}</span>
                </td>
                <td class="px-4 py-3">
                  <span class="px-2 py-0.5 rounded font-label text-label-sm" :class="getPriorityClass(ticket.priority)">
                    {{ ticket.priority }}
                  </span>
                </td>
                <td class="px-4 py-3 font-mono text-mono-sm tabular-nums text-light-on-surface-variant">{{ ticket.vitals }}</td>
                <td class="px-4 py-3">
                  <span class="px-2.5 py-0.5 rounded-full font-label text-label-sm" :class="getStatusClass(ticket.status)">
                    {{ formatStatus(ticket.status) }}
                  </span>
                </td>
                <td class="px-4 py-3 text-right">
                  <div class="flex items-center justify-end gap-2" v-if="ticket.status === 'IN_SERVICE'">
                    <button @click="$router.push('/encounters')" type="button" class="px-3 py-1.5 rounded bg-light-primary text-light-on-primary font-label text-label-sm">Open Encounter</button>
                  </div>
                  <div class="flex items-center justify-end gap-2" v-else-if="ticket.status === 'CALLED'">
                    <button @click="queueStore.advanceStatus(ticket.id, 'NO_SHOW')" type="button" class="px-2.5 py-1 rounded border border-light-outline-variant text-light-on-surface font-label text-label-sm">No-Show</button>
                    <button @click="queueStore.advanceStatus(ticket.id, 'IN_SERVICE')" type="button" class="px-3 py-1 rounded bg-light-primary text-light-on-primary font-label text-label-sm">Start Service</button>
                  </div>
                  <div class="flex items-center justify-end gap-2" v-else-if="ticket.status === 'WAITING'">
                    <button @click="queueStore.advanceStatus(ticket.id, 'CANCELLED')" type="button" class="px-2.5 py-1 rounded border border-light-outline-variant text-light-on-surface font-label text-label-sm">Cancel</button>
                    <button @click="queueStore.advanceStatus(ticket.id, 'CALLED')" type="button" class="px-3 py-1 rounded border border-light-primary text-light-primary font-label text-label-sm">Call</button>
                  </div>
                  <div class="flex items-center justify-end gap-2" v-else-if="ticket.status === 'CREATED'">
                    <button type="button" class="px-3 py-1 rounded border border-light-outline-variant text-light-on-surface-variant font-label text-label-sm">Assign Room</button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </section>
    </main>

    <!-- QR Scanner Modal -->
    <div v-if="isQrModalOpen" class="fixed inset-0 z-50 bg-light-on-surface/50 flex items-center justify-center p-4">
      <div class="w-full max-w-md bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-md flex flex-col gap-4">
        <div class="flex items-center justify-between">
          <h2 class="font-headline text-title-lg text-light-on-surface">Scan Patient QR Card</h2>
          <button @click="isQrModalOpen = false" type="button" class="p-1 rounded text-light-on-surface-variant hover:bg-light-surface-container">
            <span class="material-symbols-outlined text-title-md" aria-hidden="true">close</span>
          </button>
        </div>
        <div class="rounded-md bg-light-surface-container border-2 border-dashed border-light-primary p-8 flex flex-col items-center justify-center gap-2 text-center">
          <span class="material-symbols-outlined text-4xl text-light-primary" aria-hidden="true">qr_code_scanner</span>
          <span class="font-label text-label-md text-light-on-surface">Camera Feed Active</span>
          <span class="font-body text-body-sm text-light-on-surface-variant">Position patient digital or printed QR inside the frame</span>
        </div>
        <div class="flex items-center justify-end gap-2 pt-2 border-t border-light-outline-variant">
          <button @click="isQrModalOpen = false" type="button" class="px-4 py-2 rounded border border-light-outline-variant font-label text-label-md">Cancel</button>
          <button @click="simulateScan" type="button" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md">Simulate QR Scan</button>
        </div>
      </div>
    </div>
  </AppLayout>
</template>

<script setup>
import { ref, onMounted, onUnmounted } from 'vue';
import AppLayout from '@/layouts/AppLayout.vue';
import { useQueueStore } from '@/stores/queue';
import { useRouter } from 'vue-router';

const router = useRouter();
const queueStore = useQueueStore();
const isQrModalOpen = ref(false);
const secondsRemaining = ref(118); // 01:58
let sessionTimer = null;

const sessionTime = ref('01:58');

const updateSessionTime = () => {
  const m = Math.floor(secondsRemaining.value / 60);
  const s = secondsRemaining.value % 60;
  sessionTime.value = `${String(m).padStart(2, '0')}:${String(s).padStart(2, '0')}`;
};

onMounted(() => {
  queueStore.fetchQueue();
  sessionTimer = setInterval(() => {
    if (secondsRemaining.value > 0) {
      secondsRemaining.value--;
      updateSessionTime();
    }
  }, 1000);
});

onUnmounted(() => { if (sessionTimer) clearInterval(sessionTimer); });

const extendSession = () => {
  secondsRemaining.value = 15 * 60;
  updateSessionTime();
};

const simulateScan = () => {
  isQrModalOpen.value = false;
  router.push('/search');
};

const getPriorityClass = (priority) => {
  if (priority === 'EMERGENCY') return 'bg-light-secondary-container text-light-on-secondary-container';
  if (priority === 'URGENT') return 'bg-warning-container text-on-warning-container';
  return 'bg-light-surface-container text-light-on-surface-variant';
};

const getStatusClass = (status) => {
  if (status === 'IN_SERVICE') return 'bg-success-container text-on-success-container';
  if (status === 'CALLED') return 'bg-warning-container text-on-warning-container';
  if (status === 'WAITING') return 'bg-info-container text-on-info-container';
  return 'bg-light-surface-container text-light-on-surface-variant';
};

const formatStatus = (status) => status.replace('_', ' ');
</script>