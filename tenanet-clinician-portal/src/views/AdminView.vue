<template>
  <AppLayout role="facility-admin">
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex items-center justify-between">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Facility Configuration, Staff Memberships &amp; Audit Review</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Scoped to Felege Hiwot Hospital. Audit logs are append-only and cannot be edited.
        </p>
      </div>
      <span class="px-3 py-1 rounded-full bg-info-container text-on-info-container font-label text-label-sm">Append-Only Audit (7-Year Retention)</span>
    </header>

    <main class="p-6 flex flex-col gap-6">
      <section class="grid grid-cols-1 lg:grid-cols-2 gap-6">
        
        <!-- Workflow Configuration -->
        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col gap-3">
          <div class="flex items-center justify-between">
            <h2 class="font-headline text-title-lg text-light-on-surface">Local Outpatient Workflow Configuration</h2>
            <button @click="saveWorkflow" type="button" class="px-3 py-1 rounded bg-light-primary text-light-on-primary font-label text-label-sm hover:bg-light-primary-container">Save Workflow</button>
          </div>
          <label class="flex items-center justify-between p-2.5 rounded bg-light-surface-container-low cursor-pointer">
            <span class="font-label text-label-md text-light-on-surface">Enable Triage Step Before OPD</span>
            <input v-model="workflow.triageEnabled" type="checkbox" class="w-4 h-4 rounded border-light-outline-variant text-light-primary focus:ring-light-primary">
          </label>
          <div class="grid grid-cols-2 gap-3">
            <label class="flex flex-col gap-1">
              <span class="font-label text-label-sm text-light-on-surface-variant">Step Order</span>
              <select v-model="workflow.stepOrder" :disabled="!workflow.triageEnabled" class="px-2.5 py-1.5 rounded border border-light-outline-variant font-body text-body-sm focus:border-light-primary focus:ring-1 focus:ring-light-primary disabled:opacity-50">
                <option value="triage_first">Card Room → Triage → OPD</option>
                <option value="direct_opd">Card Room → OPD (Direct)</option>
              </select>
            </label>
            <label class="flex flex-col gap-1">
              <span class="font-label text-label-sm text-light-on-surface-variant">Document Transfer</span>
              <select v-model="workflow.transferMethod" class="px-2.5 py-1.5 rounded border border-light-outline-variant font-body text-body-sm focus:border-light-primary focus:ring-1 focus:ring-light-primary">
                <option value="digital">Digital EHR Transfer</option>
                <option value="patient_carried">Patient-Carried Summary</option>
              </select>
            </label>
          </div>
        </article>

        <!-- Staff Memberships -->
        <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col gap-3">
          <div class="flex items-center justify-between gap-2">
            <h2 class="font-headline text-title-lg text-light-on-surface">Facility Staff Memberships (Felege Hiwot)</h2>
            <button @click="isProvisionModalOpen = true" type="button" class="px-3 py-1 rounded bg-light-primary text-light-on-primary font-label text-label-sm shrink-0 hover:bg-light-primary-container">+ Provision Staff</button>
          </div>
          <div v-for="staff in staffMembers" :key="staff.id" class="flex items-center justify-between text-body-sm">
            <span>{{ staff.name }} · <span class="font-mono">{{ staff.role }}</span></span>
            <span class="px-2 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm">{{ staff.status }}</span>
          </div>
        </article>
      </section>

      <!-- Audit Log Viewer -->
      <section class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md shadow-sm overflow-hidden">
        <div class="px-5 py-4 border-b border-light-outline-variant flex items-center justify-between">
          <h2 class="font-headline text-title-lg text-light-on-surface">Immutable Audit Log (audit.audit_logs)</h2>
          <select v-model="auditFilter" class="px-3 py-1.5 rounded border border-light-outline-variant text-label-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
            <option value="ALL">All Actions</option>
            <option value="BREAK_GLASS">BREAK_GLASS</option>
            <option value="AI_QUERY">AI_QUERY</option>
            <option value="REGISTER_PATIENT">REGISTER_PATIENT</option>
          </select>
        </div>
        <div class="overflow-x-auto">
          <table class="w-full text-left border-collapse">
            <thead class="bg-light-surface-container-low border-b border-light-outline-variant">
              <tr>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Timestamp (EAT)</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Actor &amp; Role</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Action</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Target Resource</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-light-outline-variant font-mono text-mono-sm tabular-nums">
              <tr v-for="log in filteredLogs" :key="log.id">
                <td class="px-4 py-3">{{ log.timestamp }}</td>
                <td class="px-4 py-3 font-body text-body-sm">{{ log.actor }}</td>
                <td class="px-4 py-3"><span class="px-2 py-0.5 rounded font-label text-label-sm" :class="actionClass(log.action)">{{ log.action }}</span></td>
                <td class="px-4 py-3">{{ log.target }}</td>
              </tr>
            </tbody>
          </table>
        </div>
      </section>
    </main>

    <!-- Provision Staff Modal -->
    <div v-if="isProvisionModalOpen" class="fixed inset-0 z-50 bg-light-on-surface/50 flex items-center justify-center p-4">
      <div class="w-full max-w-md bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-md flex flex-col gap-4">
        <div class="flex items-center justify-between">
          <h2 class="font-headline text-title-lg text-light-on-surface">Provision Facility Staff</h2>
          <button @click="isProvisionModalOpen = false" type="button" class="p-1 rounded text-light-on-surface-variant hover:bg-light-surface-container">
            <span class="material-symbols-outlined text-title-md">close</span>
          </button>
        </div>
        <div class="flex flex-col gap-3">
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md">Full Name *</span>
            <input v-model="newStaff.name" type="text" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md">Phone Number *</span>
            <input v-model="newStaff.phone" type="tel" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md">Facility Role *</span>
            <select v-model="newStaff.role" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option>DOCTOR</option>
              <option>TRIAGE_NURSE</option>
              <option>CARD_ROOM_STAFF</option>
              <option>LAB_TECH</option>
              <option>RADIOLOGIST</option>
              <option>FACILITY_ADMIN</option>
            </select>
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md">Department / Room</span>
            <input v-model="newStaff.department" type="text" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
        </div>
        <div class="flex items-center justify-end gap-2 pt-2 border-t border-light-outline-variant">
          <button @click="isProvisionModalOpen = false" type="button" class="px-4 py-2 rounded border border-light-outline-variant font-label text-label-md">Cancel</button>
          <button @click="provisionStaff" type="button" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md hover:bg-light-primary-container">Provision Account</button>
        </div>
      </div>
    </div>
  </AppLayout>
</template>

<script setup>
import { ref, reactive, computed } from 'vue';
import AppLayout from '@/layouts/AppLayout.vue';

const isProvisionModalOpen = ref(false);
const auditFilter = ref('ALL');

const workflow = reactive({
  triageEnabled: true,
  stepOrder: 'triage_first',
  transferMethod: 'digital'
});

const staffMembers = ref([
  { id: 1, name: 'Dr. Dawit Mekonnen', role: 'DOCTOR', status: 'ACTIVE' },
  { id: 2, name: 'Meron Tadesse', role: 'CARD_ROOM_STAFF', status: 'ACTIVE' },
]);

const newStaff = reactive({
  name: 'Dr. Kidist Bekele',
  phone: '0918223344',
  role: 'DOCTOR',
  department: 'Radiology & Diagnostics'
});

const auditLogs = ref([
  { id: 1, timestamp: '2026-12-02 10:42:18', actor: 'Dr. Solomon Hailu (ER)', action: 'BREAK_GLASS', target: 'PAT-2026-004819' },
  { id: 2, timestamp: '2026-12-02 10:38:04', actor: 'Dr. Dawit Mekonnen (DOCTOR)', action: 'AI_QUERY', target: 'QRY-90412 (COMPLETED)' },
  { id: 3, timestamp: '2026-12-02 10:15:51', actor: 'Meron Tadesse (CARD_ROOM)', action: 'REGISTER_PATIENT', target: 'PAT-2026-005104' },
]);

const filteredLogs = computed(() => auditFilter.value === 'ALL' ? auditLogs.value : auditLogs.value.filter(l => l.action === auditFilter.value));

const actionClass = (a) => {
  if (a === 'BREAK_GLASS') return 'bg-light-secondary-container text-light-on-secondary-container';
  if (a === 'AI_QUERY') return 'bg-info-container text-on-info-container';
  return 'bg-light-surface-container text-light-on-surface';
};

const saveWorkflow = () => alert(`Workflow configuration saved.\n\nTriage: ${workflow.triageEnabled}\nStep Order: ${workflow.stepOrder}\nTransfer: ${workflow.transferMethod}`);

const provisionStaff = () => {
  staffMembers.value.push({
    id: staffMembers.value.length + 1,
    name: newStaff.name,
    role: newStaff.role,
    status: 'ACTIVE'
  });
  isProvisionModalOpen.value = false;
  alert(`Staff provisioned.\n\nName: ${newStaff.name}\nRole: ${newStaff.role}\nDepartment: ${newStaff.department}\n\nLogin credentials will be sent via SMS.`);
};
</script>