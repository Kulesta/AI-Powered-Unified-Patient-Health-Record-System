<template>
  <AppLayout role="clinician">
    <!-- Top Context Header -->
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex flex-wrap items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Clinical Encounter Documentation</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Patient: <strong>Selamawit Tesfaye</strong> (PAT-2026-001942 · 34F) · Ticket OPD-012 · ACID Transactional Save
        </p>
      </div>
      <div class="flex flex-wrap items-center gap-2 shrink-0">
        <span :class="['px-2.5 py-1 rounded-full font-label text-label-sm', isFinalized ? 'bg-success-container text-on-success-container' : 'bg-warning-container text-on-warning-container']">
          STATUS: {{ isFinalized ? 'FINALIZED' : 'DRAFT' }}
        </span>
        <button type="button" :disabled="isFinalized" class="px-3.5 py-2 rounded border border-light-outline-variant text-light-on-surface font-label text-label-md shrink-0 hover:bg-light-surface-container-low disabled:opacity-50">Order Diagnostics</button>
        <button type="button" :disabled="isFinalized" class="px-3.5 py-2 rounded border border-light-outline-variant text-light-on-surface font-label text-label-md shrink-0 hover:bg-light-surface-container-low disabled:opacity-50">Save Draft</button>
        <button @click="signAndFinalize" type="button" :disabled="isFinalized || isSigning" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md shrink-0 hover:bg-light-primary-container disabled:opacity-50">
          {{ isSigning ? 'Finalizing...' : isFinalized ? 'Finalized' : 'Sign & Finalize Encounter' }}
        </button>
      </div>
    </header>

    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      
      <!-- Left: Main Form -->
      <section class="lg:col-span-8 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-5">
        <!-- Vitals -->
        <div>
          <h2 class="font-headline text-title-lg text-light-on-surface mb-3">Vital Signs</h2>
          <div class="grid grid-cols-2 md:grid-cols-4 gap-3">
            <label class="flex flex-col gap-1">
              <span class="font-label text-label-sm text-light-on-surface-variant">BP (mmHg)</span>
              <input v-model="encounter.vitals.bp" type="text" :disabled="isFinalized" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-md tabular-nums focus:border-light-primary focus:ring-1 focus:ring-light-primary disabled:bg-light-surface-container">
            </label>
            <label class="flex flex-col gap-1">
              <span class="font-label text-label-sm text-light-on-surface-variant">Temp (°C)</span>
              <input v-model="encounter.vitals.temp" type="text" :disabled="isFinalized" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-md tabular-nums focus:border-light-primary focus:ring-1 focus:ring-light-primary disabled:bg-light-surface-container">
            </label>
            <label class="flex flex-col gap-1">
              <span class="font-label text-label-sm text-light-on-surface-variant">Pulse (bpm)</span>
              <input v-model="encounter.vitals.pulse" type="text" :disabled="isFinalized" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-md tabular-nums focus:border-light-primary focus:ring-1 focus:ring-light-primary disabled:bg-light-surface-container">
            </label>
            <label class="flex flex-col gap-1">
              <span class="font-label text-label-sm text-light-on-surface-variant">SpO2 (%)</span>
              <input v-model="encounter.vitals.spo2" type="text" :disabled="isFinalized" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-md tabular-nums focus:border-light-primary focus:ring-1 focus:ring-light-primary disabled:bg-light-surface-container">
            </label>
          </div>
        </div>

        <!-- Chief Complaint -->
        <label class="flex flex-col gap-1.5">
          <span class="font-label text-label-md text-light-on-surface">Chief Complaint</span>
          <input v-model="encounter.chiefComplaint" type="text" :disabled="isFinalized" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary disabled:bg-light-surface-container">
        </label>

        <!-- Diagnosis & Plan -->
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <label class="flex flex-col gap-1.5">
            <span class="font-label text-label-md text-light-on-surface">Diagnosis</span>
            <textarea v-model="encounter.diagnosis" rows="3" :disabled="isFinalized" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary disabled:bg-light-surface-container"></textarea>
          </label>
          <label class="flex flex-col gap-1.5">
            <span class="font-label text-label-md text-light-on-surface">Treatment Plan &amp; Clinical Notes</span>
            <textarea v-model="encounter.plan" rows="3" :disabled="isFinalized" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary disabled:bg-light-surface-container"></textarea>
          </label>
        </div>

        <!-- E-Prescribing -->
        <div class="pt-4 border-t border-light-outline-variant flex flex-col gap-3">
          <div class="flex items-center justify-between">
            <h2 class="font-headline text-title-lg text-light-on-surface">E-Prescribing &amp; Medication Reminders</h2>
            <button type="button" :disabled="isFinalized" class="px-3 py-1.5 rounded border border-light-primary text-light-primary font-label text-label-sm hover:bg-info-container transition-colors disabled:opacity-50">+ Add Medication</button>
          </div>
          <div class="p-4 rounded bg-light-surface-container-low border border-light-outline-variant grid grid-cols-1 md:grid-cols-4 gap-3 items-center">
            <div>
              <span class="font-label text-label-md text-light-on-surface block">Azithromycin 500mg</span>
              <span class="font-body text-body-sm text-light-on-surface-variant">Once daily · 5 days</span>
            </div>
            <div class="font-mono text-mono-sm text-light-on-surface-variant">Start: 2026-12-02</div>
            <div><span class="px-2 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm">Reminders ON</span></div>
            <div class="text-right font-body text-body-sm text-light-on-surface-variant">Synced to Patient App</div>
          </div>
        </div>
      </section>

      <!-- Right: Sidebar -->
      <aside class="lg:col-span-4 flex flex-col gap-4">
        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col gap-3">
          <h3 class="font-headline text-title-md text-light-on-surface">Recorded Allergies</h3>
          <span class="px-3 py-1.5 rounded bg-light-secondary-container text-light-on-secondary-container font-label text-label-md">Penicillin — Anaphylaxis Risk</span>
          <p class="font-body text-body-sm text-light-on-surface-variant">Attributed to Dr. Dawit Mekonnen</p>
        </article>
        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col gap-3">
          <h3 class="font-headline text-title-md text-light-on-surface">Follow-Up Appointment</h3>
          <input v-model="encounter.followUp" type="datetime-local" :disabled="isFinalized" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-sm focus:border-light-primary focus:ring-1 focus:ring-light-primary disabled:bg-light-surface-container">
          <span class="font-body text-body-sm text-light-on-surface-variant">Timezone: Africa/Addis_Ababa (EAT)</span>
        </article>
      </aside>
    </main>
  </AppLayout>
</template>

<script setup>
import { reactive, ref } from 'vue';
import { useRouter } from 'vue-router';
import AppLayout from '@/layouts/AppLayout.vue';

const router = useRouter();
const isFinalized = ref(false);
const isSigning = ref(false);

const encounter = reactive({
  vitals: { bp: '148/92', temp: '38.4', pulse: '94', spo2: '97' },
  chiefComplaint: 'Persistent fever for 3 days with productive cough and mild dyspnea.',
  diagnosis: 'Community-Acquired Pneumonia (suspected), pending CBC & Chest X-Ray.',
  plan: 'Oral hydration, antipyretic PRN, initiate empiric macrolide after allergy check.',
  followUp: '2026-12-09T09:30'
});

const signAndFinalize = async () => {
  const confirmed = window.confirm(
    'Sign and finalize this clinical encounter?\n\nThis action will lock the record and attribute it to your account. Amendments will require a formal addendum.'
  );
  if (!confirmed) return;

  isSigning.value = true;
  await new Promise(r => setTimeout(r, 1200));
  isFinalized.value = true;
  isSigning.value = false;
  alert('Encounter signed and finalized.\nPatient history and prescriptions updated.\nThe finalized encounter has been recorded in the audit trail.');
  router.push('/dashboard');
};
</script>