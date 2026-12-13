<template>
  <AppLayout role="search">
    <!-- Search Header -->
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex items-center justify-between gap-4">
      <div class="flex-1 max-w-xl relative flex items-center">
        <span class="material-symbols-outlined absolute left-3 text-light-outline text-title-md" aria-hidden="true">search</span>
        <input v-model="searchQuery" type="search" placeholder="Search by ID, Name, or Phone" class="w-full pl-10 pr-4 py-2 rounded border border-light-outline-variant bg-light-surface-container-low font-mono text-mono-md text-light-on-surface focus:border-light-primary focus:ring-1 focus:ring-light-primary">
      </div>
      <span class="px-3 py-1 rounded-full bg-success-container text-on-success-container font-label text-label-sm shrink-0">
        Policy: FULL (Treating OPD Clinician)
      </span>
    </header>

    <main class="p-6 flex flex-col gap-6">
      <!-- Patient Banner -->
      <section class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-wrap items-center justify-between gap-4">
        <div class="flex items-center gap-4">
          <div class="w-12 h-12 rounded-full bg-info-container text-on-info-container flex items-center justify-center font-headline text-title-lg">BA</div>
          <div>
            <div class="flex items-center gap-2.5">
              <h1 class="font-headline text-headline-md text-light-on-surface">Bereket Alemu</h1>
              <span class="font-mono text-mono-md px-2 py-0.5 rounded bg-light-surface-container text-light-primary">PAT-2026-004819</span>
            </div>
            <p class="font-body text-body-sm text-light-on-surface-variant tabular-nums">
              52M · DOB 1974-08-19 · Blood Type: O+ · Phone: +251 918 ••• 204
            </p>
          </div>
        </div>
        <div class="flex items-center gap-2">
          <span class="px-3 py-1 rounded-full bg-light-secondary-container text-light-on-secondary-container font-label text-label-sm">
            Allergy: Penicillin (Severe Rash)
          </span>
          <button @click="$router.push('/ai-assistant')" type="button" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md hover:bg-light-primary-container">
            Ask Clinical AI
          </button>
        </div>
      </section>

      <!-- Longitudinal Cross-Facility Timeline -->
      <section class="grid grid-cols-1 lg:grid-cols-12 gap-6">
        <div class="lg:col-span-8 flex flex-col gap-4">
          <h2 class="font-headline text-title-lg text-light-on-surface">Unified Longitudinal Health History (Cross-Facility)</h2>

          <!-- OPD Encounter -->
          <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col gap-2">
            <div class="flex items-center justify-between">
              <span class="font-headline text-title-md text-light-on-surface">OPD Encounter — Hypertension Follow-up</span>
              <span class="px-2.5 py-0.5 rounded-full bg-info-container text-on-info-container font-label text-label-sm">Felege Hiwot Hospital</span>
            </div>
            <p class="font-mono text-mono-sm text-light-on-surface-variant tabular-nums">Nov 18, 2026 · Dr. Dawit Mekonnen · Enc #ENC-9921</p>
            <p class="font-body text-body-md text-light-on-surface-variant">Diagnosis: Essential Hypertension (Stage 2). Prescription: Amlodipine 5mg PO daily for 30 days.</p>
          </article>

          <!-- Laboratory Result -->
          <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col gap-2">
            <div class="flex items-center justify-between">
              <span class="font-headline text-title-md text-light-on-surface">Laboratory Result — Fasting Lipid &amp; Renal Panel</span>
              <span class="px-2.5 py-0.5 rounded-full bg-light-surface-container text-light-on-surface font-label text-label-sm">Gambi Hospital</span>
            </div>
            <p class="font-mono text-mono-sm text-light-on-surface-variant tabular-nums">Oct 04, 2026 · Lab Tech: Hana Girma · Req #LAB-4410</p>
            <p class="font-body text-body-md text-light-on-surface-variant">Creatinine: 1.1 mg/dL (Normal) · LDL Cholesterol: 148 mg/dL (Borderline High).</p>
          </article>

          <!-- Psychiatric Note (Masked - Category Restriction) -->
          <article class="bg-light-surface-container-low border border-light-outline-variant rounded-md p-5 flex items-center justify-between gap-4">
            <div>
              <div class="flex flex-wrap items-center gap-2 mb-1">
                <span class="font-headline text-title-md text-light-on-surface">Psychiatric Consultation Note</span>
                <span class="px-2 py-0.5 rounded bg-warning-container text-on-warning-container font-label text-label-sm">Restricted Category</span>
              </div>
              <span class="font-body text-body-sm text-light-on-surface-variant">Tibebe Ghion Specialized Hospital · Masked for current OPD role &amp; consultation purpose.</span>
            </div>
            <span class="material-symbols-outlined text-light-outline shrink-0" aria-hidden="true">lock</span>
          </article>

          <!-- HIV/ART Record (Masked - Cross-Facility Policy) -->
          <article class="bg-light-surface-container-low border border-light-outline-variant rounded-md p-5 flex items-center justify-between gap-4">
            <div>
              <div class="flex flex-wrap items-center gap-2 mb-1">
                <span class="font-headline text-title-md text-light-on-surface">HIV / ART Clinic Summary</span>
                <span class="px-2 py-0.5 rounded bg-light-error-container text-light-on-error-container font-label text-label-sm">Cross-Facility Policy</span>
              </div>
              <span class="font-body text-body-sm text-light-on-surface-variant">Record from Gambi Hospital · Masked by Felege Hiwot cross-facility sharing policy.</span>
            </div>
            <span class="material-symbols-outlined text-light-outline shrink-0" aria-hidden="true">lock</span>
          </article>
        </div>

        <!-- Right Sidebar: Active Prescriptions -->
        <aside class="lg:col-span-4 flex flex-col gap-4">
          <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col gap-3">
            <h3 class="font-headline text-title-md text-light-on-surface">Active Prescriptions</h3>
            <div class="p-3 rounded bg-light-surface-container-low">
              <span class="font-label text-label-md text-light-on-surface block">Amlodipine 5mg</span>
              <span class="font-body text-body-sm text-light-on-surface-variant">Once daily · Morning · Reminders Active</span>
            </div>
            <div class="p-3 rounded bg-light-surface-container-low">
              <span class="font-label text-label-md text-light-on-surface block">Metformin 500mg</span>
              <span class="font-body text-body-sm text-light-on-surface-variant">Twice daily with meals · Reminders Active</span>
            </div>
          </article>
        </aside>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { ref } from 'vue';
import AppLayout from '@/layouts/AppLayout.vue';

const searchQuery = ref('PAT-2026-004819');
</script>