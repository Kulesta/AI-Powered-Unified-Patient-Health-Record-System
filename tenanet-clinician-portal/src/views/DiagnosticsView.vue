<template>
  <AppLayout role="diagnostics">
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex items-center justify-between">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Laboratory &amp; Radiology Requests &amp; Results</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Structured lab results &amp; textual radiology reports (Full DICOM/PACS excluded in prototype).
        </p>
      </div>
      <button @click="isRequestModalOpen = true" type="button" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md hover:bg-light-primary-container">
        + New Diagnostic Request
      </button>
    </header>

    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      
      <!-- Left: Lab Worklist & Result Entry -->
      <section class="lg:col-span-7 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <div class="flex items-center justify-between">
          <h2 class="font-headline text-title-lg text-light-on-surface">Laboratory Request #LAB-8824</h2>
          <span class="px-2.5 py-0.5 rounded-full bg-light-secondary-container text-light-on-secondary-container font-label text-label-sm">STAT · ABNORMAL FLAG</span>
        </div>
        <p class="font-body text-body-sm text-light-on-surface-variant">Patient: Selamawit Tesfaye (PAT-2026-001942) · Ordered by Dr. Dawit Mekonnen</p>

        <div class="border border-light-outline-variant rounded overflow-hidden">
          <table class="w-full text-left border-collapse">
            <thead class="bg-light-surface-container-low border-b border-light-outline-variant">
              <tr>
                <th class="px-4 py-2.5 font-label text-label-md text-light-on-surface-variant">Analyte</th>
                <th class="px-4 py-2.5 font-label text-label-md text-light-on-surface-variant">Result</th>
                <th class="px-4 py-2.5 font-label text-label-md text-light-on-surface-variant">Reference</th>
                <th class="px-4 py-2.5 font-label text-label-md text-light-on-surface-variant">Flag</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-light-outline-variant font-mono text-mono-sm tabular-nums">
              <tr>
                <td class="px-4 py-2.5 font-body text-body-md">WBC Count</td>
                <td class="px-4 py-2.5 font-semibold text-light-error">15.8 x10^9/L</td>
                <td class="px-4 py-2.5 text-light-on-surface-variant">4.0 - 11.0</td>
                <td class="px-4 py-2.5"><span class="px-2 py-0.5 rounded bg-light-error-container text-light-on-error-container font-label text-label-sm">HIGH</span></td>
              </tr>
              <tr>
                <td class="px-4 py-2.5 font-body text-body-md">Hemoglobin</td>
                <td class="px-4 py-2.5">12.9 g/dL</td>
                <td class="px-4 py-2.5 text-light-on-surface-variant">12.0 - 15.5</td>
                <td class="px-4 py-2.5"><span class="px-2 py-0.5 rounded bg-success-container text-on-success-container font-label text-label-sm">NORMAL</span></td>
              </tr>
            </tbody>
          </table>
        </div>
        <div class="flex items-center justify-between pt-2">
          <span class="font-body text-body-sm text-light-on-surface-variant">Attachment: Signed S3 PDF Upload (lab_8824_cbc.pdf)</span>
          <button @click="publishResult" type="button" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md hover:bg-light-primary-container">
            Verify &amp; Publish Result
          </button>
        </div>
      </section>

      <!-- Right: Radiology Report -->
      <section class="lg:col-span-5 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <div class="flex flex-wrap items-center justify-between gap-2">
          <h2 class="font-headline text-title-lg text-light-on-surface">Order #RAD-3012</h2>
          <div class="flex items-center gap-1.5">
            <span class="px-2.5 py-0.5 rounded-full bg-warning-container text-on-warning-container font-label text-label-sm">AMENDED</span>
            <span class="px-2.5 py-0.5 rounded-full bg-info-container text-on-info-container font-label text-label-sm">COMPLETED</span>
          </div>
        </div>
        <p class="font-body text-body-sm text-light-on-surface-variant">Modality: Chest PA X-Ray · Radiologist: Dr. Kidist Bekele</p>
        <div class="p-3.5 rounded bg-light-surface-container-low border border-light-outline-variant">
          <span class="font-label text-label-sm text-light-on-surface-variant block mb-1">Textual Radiology Report (v2 · Amended)</span>
          <p class="font-body text-body-md text-light-on-surface">
            Right lower lobe patchy consolidation consistent with pneumonia. No pleural effusion or pneumothorax. Cardiac silhouette normal.
          </p>
        </div>
        <div class="p-3 rounded bg-light-surface-container border border-light-outline-variant flex items-center justify-between gap-2">
          <span class="font-body text-body-sm text-light-on-surface-variant">Amended Dec 02, 11:05 EAT by Dr. Kidist Bekele</span>
          <button @click="isHistoryOpen = true" type="button" class="px-2.5 py-1 rounded border border-light-primary text-light-primary font-label text-label-sm shrink-0 hover:bg-info-container transition-colors">
            Amendment History
          </button>
        </div>
        <span class="font-body text-body-sm text-light-on-surface-variant">Note: Patients cannot view lab or radiology results in the mobile app.</span>
      </section>

      <!-- Diagnostic Request Status List -->
      <section class="lg:col-span-12 bg-light-surface-container-lowest border border-light-outline-variant rounded-md shadow-sm overflow-hidden">
        <div class="px-5 py-4 border-b border-light-outline-variant flex items-center justify-between gap-4">
          <div>
            <h2 class="font-headline text-title-lg text-light-on-surface">Diagnostic Request Status List</h2>
            <p class="font-body text-body-sm text-light-on-surface-variant">Active and completed laboratory &amp; radiology orders for current outpatient shift</p>
          </div>
          <span class="px-3 py-1 rounded-full bg-light-surface-container text-light-on-surface font-label text-label-sm">{{ diagnosticRequests.length }} Requests</span>
        </div>
        <div class="overflow-x-auto">
          <table class="w-full text-left border-collapse">
            <thead class="bg-light-surface-container-low border-b border-light-outline-variant">
              <tr>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Request ID</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Patient</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Type &amp; Test / Modality</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Priority</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Status</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-light-outline-variant">
              <tr v-for="req in diagnosticRequests" :key="req.id">
                <td class="px-4 py-3 font-mono text-mono-sm text-light-primary font-semibold">#{{ req.id }}</td>
                <td class="px-4 py-3 font-body text-body-sm">{{ req.patient }}</td>
                <td class="px-4 py-3 font-body text-body-sm">{{ req.type }}</td>
                <td class="px-4 py-3"><span class="px-2 py-0.5 rounded font-label text-label-sm" :class="priorityClass(req.priority)">{{ req.priority }}</span></td>
                <td class="px-4 py-3"><span class="px-2.5 py-0.5 rounded-full font-label text-label-sm" :class="statusClass(req.status)">{{ req.status }}</span></td>
              </tr>
            </tbody>
          </table>
        </div>
      </section>
    </main>

    <!-- Amendment History Modal -->
    <div v-if="isHistoryOpen" class="fixed inset-0 z-50 bg-light-on-surface/50 flex items-center justify-center p-4">
      <div class="w-full max-w-lg bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-md flex flex-col gap-4">
        <div class="flex items-center justify-between">
          <h2 class="font-headline text-title-lg text-light-on-surface">Amendment History — #RAD-3012</h2>
          <button @click="isHistoryOpen = false" type="button" class="p-1 rounded text-light-on-surface-variant hover:bg-light-surface-container">
            <span class="material-symbols-outlined text-title-md">close</span>
          </button>
        </div>
        <div class="flex flex-col gap-3">
          <div class="p-3 rounded border border-light-outline-variant bg-light-surface-container-lowest">
            <div class="flex items-center justify-between mb-1">
              <span class="font-label text-label-sm text-light-primary">v2 (Current)</span>
              <span class="font-mono text-mono-sm text-light-on-surface-variant">Dec 02, 11:05 EAT</span>
            </div>
            <p class="font-body text-body-sm text-light-on-surface">Right lower lobe patchy consolidation consistent with pneumonia. No pleural effusion or pneumothorax. Cardiac silhouette normal.</p>
            <p class="font-body text-body-sm text-light-on-surface-variant mt-1">Amended by Dr. Kidist Bekele</p>
          </div>
          <div class="p-3 rounded border border-light-outline-variant bg-light-surface-container-lowest">
            <div class="flex items-center justify-between mb-1">
              <span class="font-label text-label-sm text-light-on-surface-variant">v1 (Original)</span>
              <span class="font-mono text-mono-sm text-light-on-surface-variant">Dec 01, 15:42 EAT</span>
            </div>
            <p class="font-body text-body-sm text-light-on-surface">Right lower lobe patchy consolidation. Cardiac silhouette normal.</p>
            <p class="font-body text-body-sm text-light-on-surface-variant mt-1">Signed by Dr. Kidist Bekele</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Create Diagnostic Request Modal -->
    <div v-if="isRequestModalOpen" class="fixed inset-0 z-50 bg-light-on-surface/50 flex items-center justify-center p-4">
      <div class="w-full max-w-lg bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-md flex flex-col gap-4">
        <div class="flex items-center justify-between">
          <h2 class="font-headline text-title-lg text-light-on-surface">Create Lab / Radiology Request</h2>
          <button @click="isRequestModalOpen = false" type="button" class="p-1 rounded text-light-on-surface-variant hover:bg-light-surface-container">
            <span class="material-symbols-outlined text-title-md">close</span>
          </button>
        </div>
        <div class="grid grid-cols-2 gap-3">
          <label class="flex flex-col gap-1 col-span-2">
            <span class="font-label text-label-md">Patient</span>
            <input type="text" readonly value="Selamawit Tesfaye (PAT-2026-001942)" class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-low font-body text-body-md">
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md">Order Category</span>
            <select v-model="newRequest.category" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="Laboratory">Laboratory</option>
              <option value="Radiology">Radiology</option>
            </select>
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md">Priority</span>
            <select v-model="newRequest.priority" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="ROUTINE">ROUTINE</option>
              <option value="URGENT">URGENT</option>
              <option value="STAT">STAT</option>
            </select>
          </label>
          <label class="flex flex-col gap-1 col-span-2">
            <span class="font-label text-label-md">Test / Imaging Modality *</span>
            <select v-model="newRequest.test" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option>Complete Blood Count (CBC)</option>
              <option>Renal Function Test (RFT)</option>
              <option>Chest PA X-Ray</option>
              <option>Abdominal Ultrasound</option>
            </select>
          </label>
          <label class="flex flex-col gap-1 col-span-2">
            <span class="font-label text-label-md">Clinical Indication</span>
            <textarea v-model="newRequest.indication" rows="2" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary" placeholder="Brief clinical indication for diagnostic team..."></textarea>
          </label>
        </div>
        <div class="flex items-center justify-end gap-2 pt-2 border-t border-light-outline-variant">
          <button @click="isRequestModalOpen = false" type="button" class="px-4 py-2 rounded border border-light-outline-variant font-label text-label-md">Cancel</button>
          <button @click="submitRequest" type="button" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md hover:bg-light-primary-container">Submit Request</button>
        </div>
      </div>
    </div>
  </AppLayout>
</template>

<script setup>
import { ref, reactive } from 'vue';
import AppLayout from '@/layouts/AppLayout.vue';

const isHistoryOpen = ref(false);
const isRequestModalOpen = ref(false);

const diagnosticRequests = ref([
  { id: 'LAB-8824', patient: 'Selamawit Tesfaye (PAT-2026-001942)', type: 'Laboratory · Complete Blood Count (CBC)', priority: 'STAT', status: 'VERIFIED' },
  { id: 'RAD-3012', patient: 'Selamawit Tesfaye (PAT-2026-001942)', type: 'Radiology · Chest PA X-Ray', priority: 'ROUTINE', status: 'COMPLETED' },
  { id: 'LAB-8829', patient: 'Bereket Alemu (PAT-2026-004819)', type: 'Laboratory · HbA1c & Lipid Panel', priority: 'URGENT', status: 'IN PROGRESS' },
  { id: 'RAD-3018', patient: 'Tigist Kebede (PAT-2026-005103)', type: 'Radiology · Abdominal Ultrasound', priority: 'ROUTINE', status: 'REQUESTED' },
]);

const newRequest = reactive({
  category: 'Laboratory',
  priority: 'URGENT',
  test: 'Complete Blood Count (CBC)',
  indication: 'Persistent fever and productive cough; rule out leukocytosis.'
});

const priorityClass = (p) => {
  if (p === 'STAT') return 'bg-light-secondary-container text-light-on-secondary-container';
  if (p === 'URGENT') return 'bg-warning-container text-on-warning-container';
  return 'bg-light-surface-container text-light-on-surface-variant';
};

const statusClass = (s) => {
  if (s === 'VERIFIED' || s === 'COMPLETED') return 'bg-success-container text-on-success-container';
  if (s === 'IN PROGRESS') return 'bg-warning-container text-on-warning-container';
  if (s === 'REQUESTED') return 'bg-info-container text-on-info-container';
  return 'bg-light-surface-container text-light-on-surface-variant';
};

const publishResult = () => alert('Lab Result LAB-8824 verified and published to the patient record.');

const submitRequest = () => {
  diagnosticRequests.value.push({
    id: `LAB-${8830 + diagnosticRequests.value.length}`,
    patient: 'Selamawit Tesfaye (PAT-2026-001942)',
    type: `${newRequest.category} · ${newRequest.test}`,
    priority: newRequest.priority,
    status: 'REQUESTED'
  });
  isRequestModalOpen.value = false;
  alert(`Diagnostic request submitted.\n\nCategory: ${newRequest.category}\nTest: ${newRequest.test}\nPriority: ${newRequest.priority}\n\nThe diagnostic team has been notified.`);
};
</script>