<template>
  <AppLayout role="super-admin">
    <!-- Top Context Header -->
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Platform-Wide System Audit Logs</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Immutable cross-facility security, governance, and integration event ledger. Clinical PHI is masked.
        </p>
      </div>
      <span class="px-3 py-1 rounded-full bg-success-container text-on-success-container font-label text-label-sm shrink-0">
        Ledger Verified
      </span>
    </header>

    <main class="p-6 flex flex-col gap-6">
      <!-- Filter Bar -->
      <section class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-4 shadow-sm grid grid-cols-1 md:grid-cols-4 gap-3 items-end">
        <label class="flex flex-col gap-1">
          <span class="font-label text-label-sm text-light-on-surface-variant">Facility</span>
          <select v-model="filters.facility" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-sm focus:border-light-primary focus:ring-1 focus:ring-light-primary">
            <option value="all">All Participating Facilities</option>
            <option value="felege">Felege Hiwot Hospital</option>
            <option value="tibebe">Tibebe Ghion Hospital</option>
            <option value="gambi">Gambi Hospital</option>
            <option value="platform">Platform Global</option>
          </select>
        </label>
        <label class="flex flex-col gap-1">
          <span class="font-label text-label-sm text-light-on-surface-variant">Event Category</span>
          <select v-model="filters.category" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-sm focus:border-light-primary focus:ring-1 focus:ring-light-primary">
            <option value="all">All Security &amp; Governance Events</option>
            <option value="onboarding">Facility Onboarding</option>
            <option value="rbac">RBAC &amp; Account Provisioning</option>
            <option value="break-glass">Emergency Break-Glass</option>
            <option value="settings">Global Settings Change</option>
            <option value="system">System Service</option>
          </select>
        </label>
        <label class="flex flex-col gap-1">
          <span class="font-label text-label-sm text-light-on-surface-variant">Search Actor or Target ID</span>
          <input v-model="filters.search" type="text" placeholder="e.g. FAC-005 or Admin ID" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-sm focus:border-light-primary focus:ring-1 focus:ring-light-primary">
        </label>
        <button @click="showExportModal = true" type="button" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md hover:bg-light-primary-container">
          Export Audit CSV
        </button>
      </section>

      <!-- Audit Log Table -->
      <section class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md shadow-sm overflow-x-auto">
        <table class="w-full text-left border-collapse">
          <thead class="bg-light-surface-container-low border-b border-light-outline-variant">
            <tr>
              <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Timestamp (EAT)</th>
              <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Facility</th>
              <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Actor &amp; Role</th>
              <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Event Action</th>
              <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Target</th>
              <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Outcome</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-light-outline-variant font-body text-body-sm">
            <tr v-for="log in filteredLogs" :key="log.id">
              <td class="px-4 py-3 font-mono text-mono-sm tabular-nums">{{ log.timestamp }}</td>
              <td class="px-4 py-3">{{ log.facility }}</td>
              <td class="px-4 py-3">{{ log.actor }}</td>
              <td class="px-4 py-3 font-medium">{{ log.action }}</td>
              <td class="px-4 py-3 font-mono text-mono-sm">{{ log.target }}</td>
              <td class="px-4 py-3">
                <span class="px-2 py-0.5 rounded-full font-label text-label-sm" :class="getOutcomeClass(log.outcome)">
                  {{ log.outcome }}
                </span>
              </td>
            </tr>
            <tr v-if="filteredLogs.length === 0">
              <td colspan="6" class="px-4 py-8 text-center font-body text-body-sm text-light-on-surface-variant">
                No audit events match the current filters.
              </td>
            </tr>
          </tbody>
        </table>
      </section>

      <!-- Authorized & Audited Export Confirmation -->
      <section class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-5 shadow-sm flex flex-col md:flex-row md:items-center justify-between gap-4">
        <div class="flex flex-col gap-1">
          <span class="font-headline text-title-md text-light-on-surface">Authorize Audit Log Export</span>
          <span class="font-body text-body-sm text-light-on-surface-variant">
            Every CSV export requires a declared reason and is permanently recorded in the audit ledger.
          </span>
        </div>
        <div class="flex flex-wrap items-center gap-3 shrink-0">
          <input v-model="exportReason" type="text" placeholder="Declared reason for export" class="w-64 px-3 py-2 rounded border border-light-outline-variant font-body text-body-sm focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          <button @click="showExportModal = true" type="button" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md shrink-0 hover:bg-light-primary-container">
            Export Audit CSV
          </button>
        </div>
      </section>
    </main>

    <!-- Export Confirmation Modal -->
    <div v-if="showExportModal" class="fixed inset-0 z-50 bg-light-on-surface/50 flex items-center justify-center p-4">
      <div class="w-full max-w-md bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-md flex flex-col gap-4">
        <div class="flex items-center gap-3">
          <div class="w-10 h-10 rounded bg-warning-container text-on-warning-container flex items-center justify-center shrink-0">
            <span class="material-symbols-outlined text-title-lg" aria-hidden="true">policy</span>
          </div>
          <div>
            <h2 class="font-headline text-title-lg text-light-on-surface">Confirm Audit Log Export</h2>
            <p class="font-body text-body-sm text-light-on-surface-variant">This export will be logged in the audit trail. Confirm?</p>
          </div>
        </div>
        <div v-if="exportReason" class="p-3 rounded bg-light-surface-container-low border border-light-outline-variant">
          <span class="font-label text-label-sm text-light-on-surface-variant block">Declared Reason</span>
          <span class="font-body text-body-sm text-light-on-surface">{{ exportReason }}</span>
        </div>
        <div class="flex items-center justify-end gap-2 pt-2 border-t border-light-outline-variant">
          <button @click="showExportModal = false" type="button" class="px-4 py-2 rounded border border-light-outline-variant font-label text-label-md hover:bg-light-surface-container-low">
            Cancel
          </button>
          <button @click="confirmExport" type="button" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md hover:bg-light-primary-container">
            Confirm &amp; Export CSV
          </button>
        </div>
      </div>
    </div>
  </AppLayout>
</template>

<script setup>
import { ref, reactive, computed } from 'vue';
import AppLayout from '@/layouts/AppLayout.vue';

const showExportModal = ref(false);
const exportReason = ref('Quarterly Ministry Compliance Review');

const filters = reactive({
  facility: 'all',
  category: 'all',
  search: ''
});

const auditLogs = ref([
  { id: 1, timestamp: '2026-12-02 09:41:12', facility: 'Platform Global', actor: 'Platform Owner (SUPER_ADMIN)', action: 'FACILITY_ONBOARDED', target: 'FAC-005 (BDU Poly Clinic)', outcome: 'SUCCESS', category: 'onboarding', facilityKey: 'platform' },
  { id: 2, timestamp: '2026-12-02 09:18:04', facility: 'Tibebe Ghion Hospital', actor: 'Dr. Hana Girma (ER_PHYSICIAN)', action: 'BREAK_GLASS_GRANTED', target: 'PAT-2026-004819 (Masked)', outcome: '4H_AUDITED', category: 'break-glass', facilityKey: 'tibebe' },
  { id: 3, timestamp: '2026-12-02 08:52:39', facility: 'Felege Hiwot Hospital', actor: 'A. Worku (FACILITY_ADMIN)', action: 'STAFF_ROLE_PROVISIONED', target: 'USR-1042 (DOCTOR)', outcome: 'SUCCESS', category: 'rbac', facilityKey: 'felege' },
  { id: 4, timestamp: '2026-12-02 08:15:20', facility: 'Platform Global', actor: 'System Admin (SYSTEM_ADMIN)', action: 'SMS_GATEWAY_RETRY', target: 'SVC-SMS-01', outcome: 'DEGRADED', category: 'system', facilityKey: 'platform' },
  { id: 5, timestamp: '2026-12-01 17:30:05', facility: 'Gambi Hospital', actor: 'Unknown IP (196.188.xx.xx)', action: 'AUTH_LOCKOUT_TRIGGERED', target: 'USR-0891 (5 failed)', outcome: 'LOCKED', category: 'system', facilityKey: 'gambi' },
]);

const filteredLogs = computed(() => {
  return auditLogs.value.filter(log => {
    if (filters.facility !== 'all' && log.facilityKey !== filters.facility) return false;
    if (filters.category !== 'all' && log.category !== filters.category) return false;
    if (filters.search) {
      const q = filters.search.toLowerCase();
      if (!log.actor.toLowerCase().includes(q) && !log.target.toLowerCase().includes(q)) return false;
    }
    return true;
  });
});

const getOutcomeClass = (outcome) => {
  if (outcome === 'SUCCESS') return 'bg-success-container text-on-success-container';
  if (outcome === '4H_AUDITED') return 'bg-warning-container text-on-warning-container';
  if (outcome === 'DEGRADED' || outcome === 'LOCKED') return 'bg-light-error-container text-light-on-error-container';
  return 'bg-light-surface-container text-light-on-surface-variant';
};

const confirmExport = () => {
  alert(`Audit log CSV exported.\nReason: ${exportReason.value}\nThe export action has been recorded in the audit ledger.`);
  showExportModal.value = false;
};
</script>