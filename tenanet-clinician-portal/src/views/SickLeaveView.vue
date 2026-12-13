<template>
  <AppLayout role="sick-leave">
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex items-center justify-between">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Sick-Leave Certificate Preparation &amp; Approval</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Only an authorized clinician may approve or issue. AI cannot prepare or approve certificates.
        </p>
      </div>
      <span :class="['px-3 py-1 rounded-full font-label text-label-sm',
        isApproved ? 'bg-success-container text-on-success-container' : 'bg-warning-container text-on-warning-container']">
        STATUS: {{ isApproved ? 'APPROVED & RELEASED' : 'DRAFT' }}
      </span>
    </header>

    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      <section class="lg:col-span-7 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-5">
        <h2 class="font-headline text-title-lg text-light-on-surface">Certificate Details (Encounter #ENC-9984)</h2>
        <div class="grid grid-cols-2 gap-4">
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md">Patient</span>
            <input type="text" readonly value="Selamawit Tesfaye (PAT-2026-001942)" class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-low font-body text-body-md">
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md">Issuing Facility</span>
            <input type="text" readonly value="Felege Hiwot Comprehensive Specialized Hospital" class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-low font-body text-body-md">
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md">Rest Start Date *</span>
            <input v-model="certificate.startDate" type="date" :disabled="isApproved" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-md tabular-nums disabled:bg-light-surface-container">
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md">Rest End Date *</span>
            <input v-model="certificate.endDate" type="date" :disabled="isApproved" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-md tabular-nums disabled:bg-light-surface-container">
          </label>
        </div>
        <label class="flex flex-col gap-1">
          <span class="font-label text-label-md">Clinician Recommendation (Non-Diagnostic Patient-Safe Summary)</span>
          <textarea v-model="certificate.recommendation" rows="3" :disabled="isApproved" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md disabled:bg-light-surface-container"></textarea>
        </label>
        <div class="pt-3 border-t border-light-outline-variant flex flex-col sm:flex-row sm:items-center justify-between gap-3">
          <div>
            <span class="font-body text-body-sm text-light-on-surface-variant block">Issuer: Dr. Dawit Mekonnen (License #ETH-MD-4481)</span>
            <span class="font-label text-label-sm text-success">Role Verified: Attending Physician (Non-doctor roles blocked)</span>
          </div>
          <div class="flex flex-wrap gap-2 shrink-0">
            <button type="button" :disabled="isApproved" class="px-4 py-2 rounded border border-light-outline-variant font-label text-label-md shrink-0 hover:bg-light-surface-container-low disabled:opacity-50">Save Draft</button>
            <button @click="isReleaseModalOpen = true" type="button" :disabled="isApproved" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md shrink-0 hover:bg-light-primary-container disabled:opacity-50">Approve &amp; Release</button>
          </div>
        </div>
      </section>

      <aside class="lg:col-span-5 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-3">
        <h3 class="font-headline text-title-md text-light-on-surface">Certificate History</h3>
        <div v-if="isApproved" class="p-3.5 rounded bg-light-surface-container-low border border-light-outline-variant flex items-center justify-between">
          <div>
            <span class="font-mono text-mono-sm text-light-primary block">CERT-2026-0813</span>
            <span class="font-body text-body-sm text-light-on-surface-variant">{{ certificate.startDate }} to {{ certificate.endDate }} · Approved</span>
          </div>
          <span class="px-2 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm">RELEASED</span>
        </div>
        <div class="p-3.5 rounded bg-light-surface-container-low border border-light-outline-variant flex items-center justify-between">
          <div>
            <span class="font-mono text-mono-sm text-light-primary block">CERT-2026-0812</span>
            <span class="font-body text-body-sm text-light-on-surface-variant">2026-08-14 to 2026-08-16 · Approved</span>
          </div>
          <span class="px-2 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm">RELEASED</span>
        </div>
      </aside>
    </main>

    <!-- Release-to-Patient Confirmation Modal -->
    <div v-if="isReleaseModalOpen" class="fixed inset-0 z-50 bg-light-on-surface/50 flex items-center justify-center p-4">
      <div class="w-full max-w-md bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-md flex flex-col gap-4">
        <div class="flex items-center justify-between">
          <h2 class="font-headline text-title-lg text-light-on-surface">Confirm Release to Patient</h2>
          <button @click="isReleaseModalOpen = false" type="button" class="p-1 rounded text-light-on-surface-variant hover:bg-light-surface-container">
            <span class="material-symbols-outlined text-title-md">close</span>
          </button>
        </div>
        <div class="p-3.5 rounded bg-light-surface-container-low border border-light-outline-variant flex flex-col gap-1">
          <span class="font-label text-label-md text-light-on-surface">Selamawit Tesfaye (PAT-2026-001942)</span>
          <span class="font-body text-body-sm text-light-on-surface-variant">Rest Period: {{ certificate.startDate }} to {{ certificate.endDate }} (5 days)</span>
        </div>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Approving will release this signed certificate to the patient's mobile app and record an immutable audit entry.
        </p>
        <div class="flex items-center justify-end gap-2 pt-2 border-t border-light-outline-variant">
          <button @click="isReleaseModalOpen = false" type="button" class="px-4 py-2 rounded border border-light-outline-variant font-label text-label-md">Cancel</button>
          <button @click="confirmRelease" type="button" :disabled="isApproving" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md hover:bg-light-primary-container disabled:opacity-50">
            {{ isApproving ? 'Releasing...' : 'Confirm & Release' }}
          </button>
        </div>
      </div>
    </div>
  </AppLayout>
</template>

<script setup>
import { reactive, ref } from 'vue';
import AppLayout from '@/layouts/AppLayout.vue';

const isApproved = ref(false);
const isApproving = ref(false);
const isReleaseModalOpen = ref(false);

const certificate = reactive({
  startDate: '2026-12-02',
  endDate: '2026-12-06',
  recommendation: 'Patient is advised 5 days of complete rest and home recovery from 2026-12-02 to 2026-12-06, with follow-up on 2026-12-09.'
});

const confirmRelease = async () => {
  isApproving.value = true;
  await new Promise(r => setTimeout(r, 1000));
  isApproved.value = true;
  isApproving.value = false;
  isReleaseModalOpen.value = false;
  alert('Sick-leave certificate approved and released to the patient.');
};
</script>