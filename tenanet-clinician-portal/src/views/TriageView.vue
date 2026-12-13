<template>
  <AppLayout role="triage">
    <!-- Top Context Header -->
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex flex-wrap items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Outpatient Triage &amp; Vital Signs Intake</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Facility-configurable triage step prior to OPD consultation assignment.
        </p>
      </div>
      <span class="px-3 py-1 rounded-full bg-warning-container text-on-warning-container font-label text-label-sm shrink-0">
        Ticket OPD-013 · URGENT
      </span>
    </header>

    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      
      <!-- Left: Vitals Form -->
      <section class="lg:col-span-7 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-5">
        <div class="flex flex-wrap items-center justify-between gap-2">
          <h2 class="font-headline text-title-lg text-light-on-surface">Bereket Alemu (PAT-2026-004819 · 52M)</h2>
          <span class="font-mono text-mono-sm text-light-on-surface-variant">Arrived: 10:18 AM EAT</span>
        </div>

        <!-- Vitals Grid -->
        <div class="grid grid-cols-2 md:grid-cols-5 gap-3">
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-sm text-light-on-surface-variant">BP (mmHg)</span>
            <input v-model="vitals.bp" type="text" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-md tabular-nums focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-sm text-light-on-surface-variant">Temp (°C)</span>
            <input v-model="vitals.temp" type="text" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-md tabular-nums focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-sm text-light-on-surface-variant">Pulse (bpm)</span>
            <input v-model="vitals.pulse" type="text" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-md tabular-nums focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-sm text-light-on-surface-variant">SpO2 (%)</span>
            <input v-model="vitals.spo2" type="text" class="px-3 py-2 rounded border font-mono text-mono-md tabular-nums focus:ring-1"
              :class="isSpo2Critical ? 'border-light-error text-light-error focus:border-light-error focus:ring-light-error' : 'border-light-outline-variant text-light-on-surface focus:border-light-primary focus:ring-light-primary'">
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-sm text-light-on-surface-variant">Weight (kg)</span>
            <input v-model="vitals.weight" type="text" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-md tabular-nums focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
        </div>

        <!-- Warning Banner if SpO2 is low -->
        <div v-if="isSpo2Critical" class="p-3 rounded bg-light-error-container text-light-on-error-container flex items-start gap-3">
          <span class="material-symbols-outlined text-title-lg shrink-0">warning</span>
          <div class="text-body-sm">
            <strong>Abnormal SpO2:</strong> Reading is below 95%. Consider prioritizing this patient for emergency review.
          </div>
        </div>

        <!-- Triage Notes -->
        <label class="flex flex-col gap-1.5">
          <span class="font-label text-label-md">Presenting Symptoms &amp; Triage Notes</span>
          <textarea v-model="notes" rows="3" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary"></textarea>
        </label>

        <!-- Footer Actions -->
        <div class="pt-3 border-t border-light-outline-variant flex flex-col sm:flex-row sm:items-center justify-between gap-3">
          <span class="font-body text-body-sm text-light-on-surface-variant">Direct OPD routing without triage is permitted where facility config disables triage.</span>
          <button @click="saveVitals" type="button" :disabled="isSaving" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md shrink-0 hover:bg-light-primary-container disabled:opacity-50">
            {{ isSaving ? 'Saving...' : 'Save Vitals & Route to OPD' }}
          </button>
        </div>
      </section>

      <!-- Right: Live OPD & Triage Queue -->
      <aside class="lg:col-span-5 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col gap-4">
        <div class="flex items-center justify-between gap-2">
          <h2 class="font-headline text-title-lg text-light-on-surface">OPD &amp; Triage Queue</h2>
          <span class="px-2.5 py-0.5 rounded-full bg-info-container text-on-info-container font-label text-label-sm shrink-0">{{ queue.length }} Active</span>
        </div>
        <div class="divide-y divide-light-outline-variant border border-light-outline-variant rounded">
          <div v-for="ticket in queue" :key="ticket.id" :class="['p-3.5 flex items-center justify-between gap-2', ticket.status === 'TRIAGING' ? 'bg-info-container/20' : '']">
            <div>
              <span :class="['font-mono text-mono-sm block', ticket.status === 'TRIAGING' ? 'text-light-primary' : 'text-light-on-surface-variant']">
                {{ ticket.code }} · {{ ticket.priority }}
              </span>
              <span class="font-body text-body-sm font-semibold text-light-on-surface block">{{ ticket.name }} ({{ ticket.age }})</span>
              <span class="font-body text-body-sm text-light-on-surface-variant">{{ ticket.location }}</span>
            </div>
            <span v-if="ticket.status === 'TRIAGING'" class="px-2 py-0.5 rounded-full bg-warning-container text-on-warning-container font-label text-label-sm shrink-0">TRIAGING</span>
            <span v-else-if="ticket.status === 'IN_OPD'" class="px-2 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm shrink-0">IN OPD</span>
            <button v-else @click="callPatient(ticket)" type="button" class="px-3 py-1 rounded border border-light-primary text-light-primary font-label text-label-sm shrink-0 hover:bg-info-container transition-colors">Call</button>
          </div>
        </div>
      </aside>
    </main>
  </AppLayout>
</template>

<script setup>
import { reactive, ref, computed } from 'vue';
import { useRouter } from 'vue-router';
import AppLayout from '@/layouts/AppLayout.vue';

const router = useRouter();

// Vitals
const vitals = reactive({
  bp: '165/104',
  temp: '37.1',
  pulse: '98',
  spo2: '91',
  weight: '76.5'
});
const notes = ref('Elevated blood pressure with mild exertional dyspnea and borderline SpO2 (91%). Prioritized to Internal Medicine Room 104.');
const isSaving = ref(false);

const isSpo2Critical = computed(() => {
  const val = parseFloat(vitals.spo2);
  return !isNaN(val) && val < 95;
});

// Live Queue
const queue = ref([
  { id: 1, code: 'OPD-013', priority: 'URGENT', name: 'Bereket Alemu', age: '52M', location: 'In Triage · Room 104', status: 'TRIAGING' },
  { id: 2, code: 'OPD-014', priority: 'NORMAL', name: 'Tigist Kebede', age: '28F', location: 'Waiting for Triage · 10:24 AM', status: 'WAITING' },
  { id: 3, code: 'OPD-012', priority: 'URGENT', name: 'Selamawit Tesfaye', age: '34F', location: 'Routed to Dr. Dawit (Room 104)', status: 'IN_OPD' },
  { id: 4, code: 'OPD-015', priority: 'NORMAL', name: 'Yohannes Girma', age: '41M', location: 'Waiting for Triage · 10:31 AM', status: 'WAITING' },
]);

const callPatient = (ticket) => {
  ticket.status = 'TRIAGING';
  ticket.location = 'In Triage · Room 104';
};

const saveVitals = async () => {
  isSaving.value = true;
  await new Promise(r => setTimeout(r, 800));
  alert(`Vitals saved for Bereket Alemu.\nPatient has been routed to Internal Medicine (Room 104).`);
  router.push('/dashboard');
  isSaving.value = false;
};
</script>