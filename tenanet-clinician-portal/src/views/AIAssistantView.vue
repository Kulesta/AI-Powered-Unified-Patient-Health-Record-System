<template>
  <AppLayout role="ai-assistant">
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Healthcare-Professional Clinical-Record Assistant</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          OPD/ER Portal Only · Scoped to Selected Patient: <strong>Bereket Alemu (PAT-2026-004819)</strong>
        </p>
      </div>
      <div class="flex items-center gap-2">
        <span class="px-3 py-1 rounded-full bg-success-container text-on-success-container font-label text-label-sm">Auth &amp; Policy Verified</span>
        <span class="px-3 py-1 rounded-full bg-info-container text-on-info-container font-mono text-mono-sm">PII Masked</span>
      </div>
    </header>

    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      <section class="lg:col-span-8 flex flex-col gap-5">
        <div class="p-3.5 rounded bg-info-container text-on-info-container flex items-start gap-3">
          <span class="material-symbols-outlined text-title-lg shrink-0">info</span>
          <p class="font-body text-body-sm">
            <strong>AI Information-Retrieval Aid:</strong> Retrieves and summarizes only records you are authorized to access. Does not diagnose, prescribe, or replace clinical judgment.
          </p>
        </div>

        <div class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col gap-3">
          <div class="flex flex-wrap items-center justify-between gap-3">
            <label class="font-label text-label-md text-light-on-surface">Ask about permitted clinical history</label>
            <label class="flex items-center gap-2">
              <span class="font-label text-label-sm text-light-on-surface-variant">Declared Purpose:</span>
              <select v-model="purpose" class="px-2.5 py-1 rounded border border-light-outline-variant font-body text-body-sm focus:border-light-primary focus:ring-1 focus:ring-light-primary">
                <option value="Consultation">Consultation</option>
                <option value="Emergency">Emergency</option>
                <option value="Treatment">Treatment</option>
              </select>
            </label>
          </div>
          <div class="flex gap-3">
            <input v-model="question" type="text" class="flex-1 px-3 py-2.5 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
            <button @click="handleAsk" :disabled="status === 'PROCESSING'" class="px-5 py-2.5 rounded bg-light-primary text-light-on-primary font-label text-label-md shrink-0 hover:bg-light-primary-container disabled:opacity-50">
              {{ status === 'PROCESSING' ? 'Processing...' : 'Ask Assistant' }}
            </button>
          </div>
          <div v-if="status === 'PROCESSING' || queryId" class="p-2.5 rounded bg-light-surface-container-low border border-light-outline-variant font-mono text-mono-sm text-light-on-surface-variant">
            Sending masked query to LLM... [PATIENT_NAME] [FACILITY_ID] replaced
          </div>
          <div class="flex items-center justify-between text-body-sm text-light-on-surface-variant">
            <span v-if="queryId" class="font-mono text-mono-sm">Query ID: {{ queryId }} · Status: {{ status }}</span>
            <span v-else class="font-mono text-mono-sm">Ready for query</span>
            <span>All direct identifiers stripped before AI</span>
          </div>
        </div>

        <article v-if="status === 'PROCESSING'" class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex items-center justify-center gap-3">
          <span class="material-symbols-outlined text-title-lg text-light-primary animate-spin">progress_activity</span>
          <span class="font-body text-body-md text-light-on-surface">Reviewing authorized patient records...</span>
        </article>

        <article v-else-if="status === 'COMPLETED'" class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
          <div class="flex items-center justify-between">
            <span class="px-2.5 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm">COMPLETED · 100% CITATIONS VERIFIED</span>
            <span class="font-mono text-mono-sm text-light-on-surface-variant">Click any citation to inspect source</span>
          </div>
          <div class="font-body text-body-md text-light-on-surface flex flex-col gap-3">
            <p>
              <strong>Medications:</strong> The patient has an active prescription for <strong>Amlodipine 5mg PO daily</strong> (30 days) for Stage 2 Essential Hypertension
              <button @click="openSource(sourceRecords[0])" class="inline-block px-2 py-0.5 rounded bg-info-container text-on-info-container font-mono text-mono-sm underline">[Source: Prescription #RX-4412, 2026-11-18]</button>
              and <strong>Metformin 500mg BID</strong>.
            </p>
            <p>
              <strong>Allergies:</strong> Documented severe rash / anaphylaxis risk to <strong>Penicillin</strong>
              <button @click="openSource(sourceRecords[1])" class="inline-block px-2 py-0.5 rounded bg-info-container text-on-info-container font-mono text-mono-sm underline">[Source: Allergy #ALG-102, 2025-04-10]</button>.
            </p>
            <p>
              <strong>Renal Labs:</strong> Serum Creatinine was <strong>1.1 mg/dL (Normal)</strong> and LDL Cholesterol was <strong>148 mg/dL</strong>
              <button @click="openSource(sourceRecords[2])" class="inline-block px-2 py-0.5 rounded bg-info-container text-on-info-container font-mono text-mono-sm underline">[Source: LabResult #LAB-4410, 2026-10-04]</button>.
            </p>
          </div>
          <div v-if="activeSource" class="p-3.5 rounded bg-light-surface-container-low border border-light-primary flex flex-col gap-1">
            <div class="flex items-center justify-between">
              <span class="font-label text-label-sm text-light-primary">Opened Source Record: {{ activeSource.title }}</span>
              <span class="font-mono text-mono-sm text-light-on-surface-variant">{{ activeSource.facility }} · {{ activeSource.date }}</span>
            </div>
            <p class="font-body text-body-sm text-light-on-surface">{{ activeSource.details }}</p>
          </div>
        </article>

        <article v-else-if="status === 'REFUSED'" class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm">
          <RefusalCard type="refused" title="REFUSED · Citation Validation Failed" message="Unable to verify citations against this patient's records. Please review the patient record directly." />
        </article>

        <article v-else-if="status === 'INSUFFICIENT_EVIDENCE'" class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm">
          <RefusalCard type="insufficient" title="INSUFFICIENT_EVIDENCE" message="I don't have enough information in this patient's records to answer that question." />
        </article>

        <article v-else-if="status === 'FAILED'" class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm">
          <RefusalCard type="failed" title="FAILED · Core Charting Unaffected" message="Assistant timeout. Clinical encounters, prescriptions, and lab orders continue uninterrupted." />
        </article>
      </section>

      <aside class="lg:col-span-4 flex flex-col gap-4">
        <h2 class="font-headline text-title-md text-light-on-surface">Guardrail &amp; Refusal States</h2>
        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-4 flex flex-col gap-1.5">
          <span class="px-2 py-0.5 rounded-full bg-warning-container text-on-warning-container font-label text-label-sm self-start">INSUFFICIENT_EVIDENCE</span>
          <p class="font-body text-body-sm text-light-on-surface-variant">No matching records found: AI is bypassed.</p>
        </article>
        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-4 flex flex-col gap-1.5">
          <span class="px-2 py-0.5 rounded-full bg-light-error-container text-light-on-error-container font-label text-label-sm self-start">REFUSED</span>
          <p class="font-body text-body-sm text-light-on-surface-variant">Citation validation failed or out-of-scope patient requested.</p>
        </article>
        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-4 flex flex-col gap-1.5">
          <span class="px-2 py-0.5 rounded-full bg-light-surface-container text-light-on-surface font-label text-label-sm self-start">FAILED · Core Charting Unaffected</span>
          <p class="font-body text-body-sm text-light-on-surface-variant">Assistant timeout: clinical encounters continue.</p>
        </article>
      </aside>
    </main>
  </AppLayout>
</template>

<script setup>
import { ref } from 'vue';
import AppLayout from '@/layouts/AppLayout.vue';
import RefusalCard from '@/components/RefusalCard.vue';

const purpose = ref('Consultation');
const question = ref('Summarize recent hypertension medications, allergies, and renal lab results.');
const status = ref('IDLE');
const queryId = ref(null);

const sourceRecords = [
  { title: 'Prescription #RX-4412', facility: 'Felege Hiwot Hospital', date: '2026-11-18', details: 'Amlodipine 5mg PO daily · 30 days.' },
  { title: 'Allergy #ALG-102', facility: 'Felege Hiwot Hospital', date: '2025-04-10', details: 'Penicillin — Anaphylaxis risk.' },
  { title: 'LabResult #LAB-4410', facility: 'Gambi Hospital', date: '2026-10-04', details: 'Verified by Lab Tech Hana Girma · Serum Creatinine: 1.1 mg/dL (Ref 0.7–1.3) · LDL: 148 mg/dL.' },
];

const activeSource = ref(null);
const openSource = (s) => { activeSource.value = s; };

const handleAsk = async () => {
  status.value = 'PROCESSING';
  queryId.value = 'QRY-90412';
  await new Promise(r => setTimeout(r, 2000));
  status.value = 'COMPLETED';
};
</script>