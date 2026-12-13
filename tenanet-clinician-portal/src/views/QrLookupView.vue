<template>
  <AppLayout role="qr-lookup">
    <!-- Top Context Header -->
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex flex-wrap items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Protected Server-Side QR Lookup &amp; Policy Gate</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Scanning the opaque permanent QR identifies the patient only; disclosed fields depend on staff role and purpose.
        </p>
      </div>
      <span class="px-3 py-1 rounded-full bg-success-container text-on-success-container font-label text-label-sm shrink-0">
        Token Verified · Audited
      </span>
    </header>

    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      
      <!-- Left: Camera QR Scanner -->
      <section class="lg:col-span-5 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <div class="flex items-center justify-between">
          <h2 class="font-headline text-title-lg text-light-on-surface">Camera QR Scanner</h2>
          <span :class="['px-2 py-0.5 rounded-full font-label text-label-sm',
            isScanning ? 'bg-warning-container text-on-warning-container' : 'bg-success-container text-on-success-container']">
            {{ isScanning ? 'Scanning...' : 'Camera Ready' }}
          </span>
        </div>

        <!-- Camera Viewfinder -->
        <div class="rounded-md bg-light-surface-container border-2 border-dashed border-light-primary p-6 flex flex-col items-center justify-center gap-3 text-center relative overflow-hidden">
          <div class="w-24 h-24 rounded-md border-2 border-light-primary bg-light-surface-container-lowest flex items-center justify-center relative">
            <span class="material-symbols-outlined text-4xl text-light-primary" aria-hidden="true">qr_code_scanner</span>
            <div v-if="isScanning" class="absolute inset-0 border-2 border-light-secondary rounded-md animate-pulse"></div>
          </div>
          <span class="font-label text-label-md text-light-on-surface">
            {{ isScanning ? 'Reading QR...' : 'Align Patient QR Card inside frame' }}
          </span>
          <div class="flex items-center gap-2">
            <select v-model="cameraSource" :disabled="isScanning" class="px-2.5 py-1 rounded border border-light-outline-variant bg-light-surface-container-lowest font-body text-body-sm focus:border-light-primary focus:ring-1 focus:ring-light-primary disabled:opacity-50">
              <option value="usb">Front Desk USB Camera</option>
              <option value="webcam">Integrated Webcam</option>
            </select>
            <button @click="simulateScan" type="button" :disabled="isScanning" class="px-3 py-1 rounded bg-light-primary text-light-on-primary font-label text-label-sm hover:bg-light-primary-container disabled:opacity-50">
              {{ isScanning ? 'Scanning...' : 'Scan Now' }}
            </button>
          </div>
        </div>

        <!-- Last Scanned Token Panel -->
        <div v-if="lastScan" class="p-4 rounded bg-light-surface-container-low border border-light-outline-variant flex flex-col gap-2">
          <span class="font-label text-label-sm text-light-on-surface-variant">Last Scanned QR Token</span>
          <span class="font-mono text-mono-md text-light-primary">{{ lastScan.token }}</span>
          <span class="font-body text-body-sm text-light-on-surface-variant">Resolved Patient: <strong>{{ lastScan.patientId }}</strong> ({{ lastScan.patientName }})</span>
        </div>

        <div v-else class="p-4 rounded bg-light-surface-container-low border border-light-outline-variant flex flex-col gap-2 text-center">
          <span class="font-label text-label-sm text-light-on-surface-variant">No QR scanned yet</span>
          <span class="font-body text-body-sm text-light-on-surface-variant">Click "Scan Now" to simulate a QR scan.</span>
        </div>

        <div class="p-3.5 rounded bg-info-container text-on-info-container text-body-sm">
          Non-smartphone fallback: Staff may also look up by internal Patient ID or verified physical card.
        </div>
      </section>

      <!-- Right: Role-Scoped Disclosure Comparison -->
      <section class="lg:col-span-7 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <h2 class="font-headline text-title-lg text-light-on-surface">Role-Scoped Disclosure Comparison</h2>
        
        <div class="p-4 rounded border border-light-outline-variant bg-light-surface-container-low flex flex-col gap-1.5">
          <span class="font-label text-label-md text-light-on-surface">If Scanned by Card Room Staff (DEMOGRAPHIC_ONLY)</span>
          <p class="font-body text-body-sm text-light-on-surface-variant">Shows Name, DOB, Gender, Phone, and Visit Check-In trigger. Clinical diagnoses, labs, and medications remain hidden.</p>
        </div>

        <div class="p-4 rounded border border-light-primary bg-info-container/20 flex flex-col gap-1.5">
          <span class="font-label text-label-md text-light-primary">If Scanned by Treating OPD Doctor (FULL / Policy-Checked)</span>
          <p class="font-body text-body-sm text-light-on-surface">Opens authorized longitudinal history and active encounter chart after verifying facility membership and purpose.</p>
        </div>

        <div class="p-4 rounded border border-light-secondary bg-light-secondary-container/40 flex flex-col gap-1.5">
          <span class="font-label text-label-md text-light-secondary">If Scanned in Emergency Triage (EMERGENCY_ONLY)</span>
          <p class="font-body text-body-sm text-light-on-surface">Requires mandatory Break-Glass justification and ER queue verification before disclosing blood type, allergies, and active meds.</p>
        </div>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { ref } from 'vue';
import { useRouter } from 'vue-router';
import AppLayout from '@/layouts/AppLayout.vue';

const router = useRouter();

const cameraSource = ref('usb');
const isScanning = ref(false);
const lastScan = ref(null);

const simulateScan = async () => {
  isScanning.value = true;
  await new Promise(r => setTimeout(r, 1500));
  lastScan.value = {
    token: 'qr_opaque_8f92c1d4a7',
    patientId: 'PAT-2026-004819',
    patientName: 'Bereket Alemu'
  };
  isScanning.value = false;
};
</script>