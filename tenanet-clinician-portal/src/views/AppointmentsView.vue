<template>
  <AppLayout role="appointments">
    <!-- Top Context Header -->
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex flex-wrap items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Appointment Scheduling &amp; Reminder Status</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Provider-reported SMS/Push reminder states (QUEUED, SUBMITTED, DELIVERED, FAILED, UNKNOWN).
        </p>
      </div>
      <div class="flex flex-wrap items-center gap-3 shrink-0">
        <select v-model="reminderFilter" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-sm focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          <option value="ALL">Reminder: All States</option>
          <option value="DELIVERED">DELIVERED</option>
          <option value="FAILED">FAILED</option>
          <option value="UNKNOWN">UNKNOWN</option>
          <option value="SUBMITTED">SUBMITTED</option>
          <option value="QUEUED">QUEUED</option>
        </select>
        <button type="button" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md shrink-0 hover:bg-light-primary-container">
          + Schedule Visit
        </button>
      </div>
    </header>

    <main class="p-6 flex flex-col gap-6">
      <section class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md shadow-sm overflow-hidden">
        <div class="overflow-x-auto">
          <table class="w-full text-left border-collapse">
            <thead class="bg-light-surface-container-low border-b border-light-outline-variant">
              <tr>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Patient</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Scheduled (EAT)</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Appointment Status</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Reminder Delivery</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant text-right">Actions</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-light-outline-variant text-body-sm">
              <tr v-for="appt in filteredAppointments" :key="appt.id">
                <td class="px-4 py-3">
                  <strong>{{ appt.patientName }}</strong>
                  <span class="font-mono text-mono-sm text-light-on-surface-variant block">{{ appt.patientCode }}</span>
                </td>
                <td class="px-4 py-3 font-mono text-mono-sm tabular-nums">{{ appt.scheduled }}</td>
                <td class="px-4 py-3">
                  <span class="px-2 py-0.5 rounded-full bg-info-container text-on-info-container font-label text-label-sm">
                    {{ appt.status }}
                  </span>
                </td>
                <td class="px-4 py-3">
                  <span class="px-2 py-0.5 rounded-full font-label text-label-sm" :class="reminderClass(appt.reminderStatus)">
                    {{ appt.reminderStatus }}
                  </span>
                </td>
                <td class="px-4 py-3 text-right">
                  <button v-if="appt.reminderStatus.startsWith('FAILED')" @click="retrySMS(appt)" type="button" class="px-3 py-1 rounded border border-light-primary text-light-primary font-label text-label-sm hover:bg-info-container transition-colors">
                    Retry SMS
                  </button>
                  <button v-else-if="appt.reminderStatus.startsWith('UNKNOWN')" type="button" class="px-3 py-1 rounded border border-light-outline-variant font-label text-label-sm hover:bg-light-surface-container-low">
                    Check Status
                  </button>
                  <button v-else-if="appt.reminderStatus.startsWith('SUBMITTED')" type="button" class="px-3 py-1 rounded border border-light-outline-variant font-label text-label-sm hover:bg-light-surface-container-low">
                    View Queue
                  </button>
                  <button v-else type="button" class="px-3 py-1 rounded border border-light-outline-variant font-label text-label-sm hover:bg-light-surface-container-low">
                    Reschedule
                  </button>
                </td>
              </tr>
              <tr v-if="filteredAppointments.length === 0">
                <td colspan="5" class="px-4 py-8 text-center font-body text-body-sm text-light-on-surface-variant">
                  No appointments match the selected reminder filter.
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { ref, computed } from 'vue';
import AppLayout from '@/layouts/AppLayout.vue';

const reminderFilter = ref('ALL');

const appointments = ref([
  { id: 1, patientName: 'Bereket Alemu', patientCode: 'PAT-2026-004819', scheduled: '2026-12-09 09:30', status: 'SCHEDULED', reminderStatus: 'DELIVERED' },
  { id: 2, patientName: 'Selamawit Tesfaye', patientCode: 'PAT-2026-001942', scheduled: '2026-12-09 10:00', status: 'SCHEDULED', reminderStatus: 'FAILED (Gateway Timeout)' },
  { id: 3, patientName: 'Tigist Kebede', patientCode: 'PAT-2026-005103', scheduled: '2026-12-10 14:15', status: 'SCHEDULED', reminderStatus: 'UNKNOWN (No Provider Receipt)' },
  { id: 4, patientName: 'Yohannes Girma', patientCode: 'PAT-2026-003211', scheduled: '2026-12-11 08:45', status: 'SCHEDULED', reminderStatus: 'SUBMITTED · QUEUED' },
]);

const filteredAppointments = computed(() => {
  if (reminderFilter.value === 'ALL') return appointments.value;
  return appointments.value.filter(a => a.reminderStatus.startsWith(reminderFilter.value));
});

const reminderClass = (status) => {
  if (status === 'DELIVERED') return 'bg-success-container text-on-success-container';
  if (status.startsWith('FAILED')) return 'bg-light-error-container text-light-on-error-container';
  if (status.startsWith('UNKNOWN')) return 'bg-warning-container text-on-warning-container';
  if (status.startsWith('SUBMITTED') || status.startsWith('QUEUED')) return 'bg-light-surface-container text-light-on-surface-variant';
  return 'bg-light-surface-container text-light-on-surface-variant';
};

const retrySMS = async (appt) => {
  appt.reminderStatus = 'SUBMITTED · QUEUED';
  await new Promise(r => setTimeout(r, 1500));
  appt.reminderStatus = 'DELIVERED';
  alert(`SMS successfully re-sent to ${appt.patientName}.`);
};
</script>