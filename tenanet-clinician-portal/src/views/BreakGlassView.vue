<template>
  <AppLayout role="break-glass">
    <header class="px-6 py-4 bg-light-secondary-container text-light-on-secondary-container border-b border-light-outline-variant flex items-center justify-between">
      <div>
        <h1 class="font-headline text-headline-md">Emergency Break-Glass Identification &amp; Controlled Access</h1>
        <p class="font-body text-body-sm">
          QR scan identifies the patient only. Immediate audit event recorded prior to limited disclosure.
        </p>
      </div>
      <span v-if="isUnlocked" class="px-3 py-1 rounded-full bg-light-secondary text-light-on-secondary font-mono text-mono-sm tabular-nums">
        Access expires in {{ countdown }}
      </span>
      <span v-else class="px-3 py-1 rounded-full bg-light-surface-container text-light-on-surface-variant font-mono text-mono-sm">
        Access Locked
      </span>
    </header>

    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      <!-- Step 1: QR Lookup & Mandatory Justification -->
      <section class="lg:col-span-6 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-5">
        <h2 class="font-headline text-title-lg text-light-on-surface">1. Patient Identification &amp; Justification</h2>

        <div class="p-4 rounded bg-light-surface-container-low border border-light-outline-variant flex items-center justify-between">
          <div>
            <span class="font-label text-label-md text-light-on-surface block">Permanent QR Resolved Server-Side</span>
            <span class="font-mono text-mono-sm text-light-on-surface-variant">Token: qr_opaque_8f92c1... → PAT-2026-004819 (Bereket Alemu)</span>
          </div>
          <span class="px-2.5 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm shrink-0">ER Queue Verified</span>
        </div>

        <label class="flex flex-col gap-1.5">
          <span class="font-label text-label-md text-light-on-surface">Mandatory Clinical Justification *</span>
          <textarea v-model="justification" rows="3" :disabled="isUnlocked" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-secondary focus:ring-1 focus:ring-light-secondary disabled:bg-light-surface-container"></textarea>
        </label>

        <div class="p-3.5 rounded bg-warning-container text-on-warning-container text-body-sm flex flex-col gap-2.5">
          <button type="button" @click="showPreQueue = !showPreQueue" class="w-full py-2 px-3 rounded border border-light-secondary bg-light-surface-container-lowest text-light-secondary font-label text-label-md text-left flex items-center justify-between gap-2">
            <span>Patient not yet queued? Request Pre-Queue Supervisor Override</span>
            <span class="material-symbols-outlined text-title-md shrink-0" aria-hidden="true">admin_panel_settings</span>
          </button>
          <input v-if="showPreQueue" v-model="supervisorId" type="text" placeholder="Supervisor Approval ID (required if patient not yet in ER queue)" class="px-3 py-1.5 rounded border border-light-outline-variant bg-light-surface-container-lowest text-light-on-surface font-mono text-mono-sm">
        </div>

        <button @click="unlockAccess" type="button" :disabled="isUnlocked || isUnlocking || !justification.trim()" class="w-full py-2.5 rounded bg-light-secondary text-light-on-secondary font-label text-label-lg hover:bg-light-error disabled:opacity-50 disabled:cursor-not-allowed">
          {{ isUnlocking ? 'Logging Audit Event...' : isUnlocked ? 'Access Granted (4h)' : 'Log Audit Event & Unlock 4-Hour Emergency Scope' }}
        </button>
      </section>

      <!-- Step 2: Limited Critical Disclosure -->
      <section class="lg:col-span-6 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4 relative overflow-hidden">
        <div class="flex flex-wrap items-center justify-between gap-2">
          <h2 class="font-headline text-title-lg text-light-on-surface">2. Emergency Data Subset</h2>
          <span v-if="isUnlocked" class="px-2.5 py-0.5 rounded-full bg-light-secondary-container text-light-on-secondary-container font-label text-label-sm shrink-0">LIMITED SCOPE ONLY</span>
          <span v-else class="px-2.5 py-0.5 rounded-full bg-light-surface-container text-light-on-surface-variant font-label text-label-sm shrink-0">LOCKED</span>
        </div>

        <div :class="{ 'blur-sm pointer-events-none select-none opacity-50': !isUnlocked }" class="flex flex-col gap-4 transition-all duration-300">
          <div class="grid grid-cols-2 gap-4">
            <div class="p-4 rounded bg-light-surface-container-low border border-light-outline-variant">
              <span class="font-label text-label-sm text-light-on-surface-variant block">Blood Type</span>
              <span class="font-headline text-headline-lg text-light-secondary">O+</span>
            </div>
            <div class="p-4 rounded bg-light-surface-container-low border border-light-outline-variant">
              <span class="font-label text-label-sm text-light-on-surface-variant block">Emergency Contact</span>
              <span class="font-mono text-mono-md text-light-on-surface">+251 911 782 014</span>
            </div>
          </div>

          <div class="p-4 rounded bg-light-error-container text-light-on-error-container">
            <span class="font-label text-label-md block mb-1">Critical Allergies</span>
            <span class="font-body text-body-md font-semibold">Penicillin — Severe Anaphylaxis Risk</span>
          </div>

          <div class="p-4 rounded bg-light-surface-container-low border border-light-outline-variant flex flex-col gap-2">
            <span class="font-label text-label-md text-light-on-surface">Current Active Medications</span>
            <span class="font-body text-body-md text-light-on-surface-variant">• Amlodipine 5mg PO daily</span>
            <span class="font-body text-body-md text-light-on-surface-variant">• Metformin 500mg PO twice daily</span>
          </div>

          <p class="font-body text-body-sm text-light-on-surface-variant">
            Full longitudinal clinical notes remain hidden. Patient notification queued &amp; mandatory admin audit review flagged.
          </p>
        </div>

        <div v-if="!isUnlocked" class="absolute inset-0 flex flex-col items-center justify-center bg-light-surface-container-lowest/60 backdrop-blur-sm z-10">
          <span class="material-symbols-outlined text-display-lg-mobile text-light-outline mb-2">lock</span>
          <span class="font-label text-label-md text-light-on-surface">Data Locked</span>
          <span class="font-body text-body-sm text-light-on-surface-variant text-center px-8 mt-1">
            Provide a justification and log the audit event to unlock the emergency scope.
          </span>
        </div>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { ref, computed, onUnmounted } from 'vue';
import AppLayout from '@/layouts/AppLayout.vue';

const justification = ref('Unconscious patient arrived in ER triage following road traffic accident; unable to provide allergy or medication history.');
const supervisorId = ref('');
const showPreQueue = ref(false);
const isUnlocked = ref(false);
const isUnlocking = ref(false);
const secondsRemaining = ref(4 * 60 * 60);
let timer = null;

const countdown = computed(() => {
  const h = Math.floor(secondsRemaining.value / 3600);
  const m = Math.floor((secondsRemaining.value % 3600) / 60);
  const s = secondsRemaining.value % 60;
  return `${String(h).padStart(2, '0')}:${String(m).padStart(2, '0')}:${String(s).padStart(2, '0')}`;
});

const unlockAccess = async () => {
  isUnlocking.value = true;
  await new Promise(r => setTimeout(r, 1000));
  isUnlocked.value = true;
  isUnlocking.value = false;
  timer = setInterval(() => {
    if (secondsRemaining.value > 0) secondsRemaining.value--;
    else clearInterval(timer);
  }, 1000);
};

onUnmounted(() => { if (timer) clearInterval(timer); });
</script>