<template>
  <AppLayout role="referrals">
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex items-center justify-between">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Cross-Facility Referral Management</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Attributable digital referrals. Live bed-capacity management and ambulance dispatch are managed separately.
        </p>
      </div>
      <span class="px-3 py-1 rounded-full bg-info-container text-on-info-container font-label text-label-sm">
        2 Incoming · 1 Outgoing
      </span>
    </header>

    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      
      <!-- Left: Create Outgoing Referral -->
      <section class="lg:col-span-6 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <h2 class="font-headline text-title-lg text-light-on-surface">Create Digital Referral</h2>
        
        <div class="grid grid-cols-2 gap-4">
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md text-light-on-surface">Patient</span>
            <input type="text" readonly value="Bereket Alemu (PAT-2026-004819)" class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-low font-body text-body-md">
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md text-light-on-surface">Priority</span>
            <select v-model="newReferral.priority" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="NORMAL">NORMAL</option>
              <option value="URGENT">URGENT</option>
              <option value="EMERGENCY">EMERGENCY</option>
            </select>
          </label>
        </div>

        <label class="flex flex-col gap-1">
          <span class="font-label text-label-md text-light-on-surface">Receiving Participating Facility</span>
          <select v-model="newReferral.facility" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
            <option value="tibebe">Tibebe Ghion Specialized Hospital (Cardiology)</option>
            <option value="felege">Felege Hiwot Comprehensive Specialized Hospital</option>
            <option value="gambi">Gambi Hospital</option>
            <option value="addis_zemen">Addis Zemen Primary Hospital (Not Connected)</option>
          </select>
        </label>

        <div class="p-3 rounded bg-warning-container text-on-warning-container font-body text-body-sm flex items-center gap-2">
          <span class="material-symbols-outlined text-title-md shrink-0">phone_in_talk</span>
          <span>If receiving facility is not connected: Electronic notification unavailable. Please communicate via phone.</span>
        </div>

        <label class="flex flex-col gap-1">
          <span class="font-label text-label-md text-light-on-surface">Referral Reason &amp; Clinical Summary</span>
          <textarea v-model="newReferral.summary" rows="3" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary"></textarea>
        </label>

        <!-- Success Banner -->
        <div v-if="showSuccessBanner" class="p-3.5 rounded bg-success-container text-on-success-container flex items-center justify-between gap-3">
          <div class="flex items-center gap-2">
            <span class="material-symbols-outlined text-title-md shrink-0">check_circle</span>
            <span class="font-body text-body-sm"><strong>Referral #REF-2046 sent digitally</strong> to Tibebe Ghion Specialized Hospital. Receiving facility notified.</span>
          </div>
          <button @click="showSuccessBanner = false" type="button" class="p-1 rounded hover:bg-light-surface-container-lowest/40">
            <span class="material-symbols-outlined text-title-sm">close</span>
          </button>
        </div>

        <div class="flex items-center justify-end gap-3">
          <button type="button" class="px-4 py-2 rounded border border-light-outline-variant font-label text-label-md hover:bg-light-surface-container-low">Save Draft</button>
          <button @click="sendReferral" type="button" :disabled="isSending" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md hover:bg-light-primary-container disabled:opacity-50">
            {{ isSending ? 'Sending...' : 'Send Digital Referral' }}
          </button>
        </div>
      </section>

      <!-- Right: Referral Status Tracking -->
      <section class="lg:col-span-6 flex flex-col gap-4">
        <h2 class="font-headline text-title-lg text-light-on-surface">Incoming &amp; Outgoing Referral Tracker</h2>
        
        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col gap-3">
          <header class="flex items-start justify-between">
            <div>
              <h3 class="font-headline text-title-md text-light-on-surface">Incoming #REF-2041 · Selamawit Tesfaye</h3>
              <p class="font-body text-body-sm text-light-on-surface-variant">From: Siko Tena Tabiya Health Center · Priority: URGENT</p>
            </div>
            <span class="px-2.5 py-0.5 rounded-full bg-warning-container text-on-warning-container font-label text-label-sm">SENT</span>
          </header>
          <p class="font-body text-body-md text-light-on-surface-variant">Persistent high-grade fever and suspected pneumonia requiring hospital chest X-ray and inpatient evaluation.</p>
          <footer class="flex items-center justify-end gap-2 pt-2 border-t border-light-outline-variant">
            <button @click="rejectReferral" type="button" class="px-3 py-1.5 rounded border border-light-error text-light-error font-label text-label-sm hover:bg-light-error-container transition-colors">Reject</button>
            <button @click="acceptReferral" type="button" class="px-3 py-1.5 rounded bg-light-primary text-light-on-primary font-label text-label-sm hover:bg-light-primary-container">Accept Referral</button>
          </footer>
        </article>

        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col gap-2">
          <div class="flex items-center justify-between">
            <span class="font-headline text-title-md text-light-on-surface">Outgoing #REF-1988 · Yohannes Girma</span>
            <span class="px-2.5 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm">ACCEPTED · DIGITAL</span>
          </div>
          <p class="font-body text-body-sm text-light-on-surface-variant">To: Tibebe Ghion Specialized Hospital · Status updated Dec 01, 2026</p>
        </article>

        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col gap-2">
          <div class="flex items-center justify-between gap-2">
            <span class="font-headline text-title-md text-light-on-surface">Outgoing #REF-2045 · Abebe Bikila</span>
            <span class="px-2.5 py-0.5 rounded-full bg-warning-container text-on-warning-container font-label text-label-sm shrink-0">OFFLINE FACILITY</span>
          </div>
          <p class="font-body text-body-sm text-light-on-surface-variant">To: Addis Zemen Primary Hospital (Not connected)</p>
          <div class="p-2.5 rounded bg-warning-container/60 text-on-warning-container font-body text-body-sm">
            Electronic notification is unavailable. Print referral summary or confirm receipt by phone.
          </div>
        </article>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { reactive, ref } from 'vue';
import AppLayout from '@/layouts/AppLayout.vue';

const isSending = ref(false);
const showSuccessBanner = ref(false);

const newReferral = reactive({
  priority: 'URGENT',
  facility: 'tibebe',
  summary: 'Uncontrolled Stage 2 hypertension with exertional dyspnea. Requires echocardiography and cardiology consultation.'
});

const sendReferral = async () => {
  isSending.value = true;
  await new Promise(r => setTimeout(r, 1000));
  isSending.value = false;
  const isOffline = newReferral.facility === 'addis_zemen';
  if (!isOffline) showSuccessBanner.value = true;
  else alert('Referral saved.\n\nElectronic notification is unavailable for Addis Zemen Primary Hospital. Please print the referral summary or confirm receipt by phone.');
};

const acceptReferral = () => alert('Incoming referral #REF-2041 accepted.');
const rejectReferral = () => alert('Incoming referral #REF-2041 rejected.');
</script>