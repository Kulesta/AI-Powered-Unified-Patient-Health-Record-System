<template>
  <AppLayout role="card-room">
    <!-- Top Context Header -->
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex flex-wrap items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Visit Registration &amp; Queue Ticket Assignment</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Assign service, room, and optional doctor. Ticket sequence locked per room and date.
        </p>
      </div>
      <span class="px-3 py-1 rounded-full bg-info-container text-on-info-container font-label text-label-sm shrink-0">
        Workflow: Card Room → Triage → OPD
      </span>
    </header>

    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      
      <!-- Left: Form Section -->
      <section class="lg:col-span-7 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-5">
        <h2 class="font-headline text-title-lg text-light-on-surface">Register Visit &amp; Issue Queue Ticket</h2>

        <!-- Selected Patient Banner -->
        <div class="p-3.5 rounded bg-light-surface-container-low border border-light-outline-variant flex items-center justify-between">
          <div>
            <span class="font-label text-label-md text-light-on-surface block">Selected Patient: Tigist Kebede</span>
            <span class="font-mono text-mono-sm text-light-on-surface-variant">PAT-2026-005103 · 28F · Card Fee / Tena Medhan: Verified</span>
          </div>
          <span class="px-2.5 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm">
            NO ACTIVE TICKET
          </span>
        </div>

        <form @submit.prevent="issueTicket" class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <!-- Department -->
          <label class="flex flex-col gap-1.5">
            <span class="font-label text-label-md">Department / Service *</span>
            <select v-model="form.department" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="IM_OPD">Internal Medicine OPD</option>
              <option value="PEDS_OPD">Pediatrics OPD</option>
              <option value="ER_TRIAGE">Emergency Triage (ER)</option>
            </select>
          </label>

          <!-- Room -->
          <label class="flex flex-col gap-1.5">
            <span class="font-label text-label-md">Assigned Consultation Room *</span>
            <select v-model="form.room" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="104">Room 104 (Internal Medicine)</option>
              <option value="105">Room 105 (Internal Medicine)</option>
              <option value="Triage_A">Triage Bay A</option>
            </select>
          </label>

          <!-- Doctor -->
          <label class="flex flex-col gap-1.5">
            <span class="font-label text-label-md">Assigned Doctor (Optional)</span>
            <select v-model="form.doctor" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="dawit">Dr. Dawit Mekonnen</option>
              <option value="any">Any Available Clinician</option>
            </select>
          </label>

          <!-- Priority -->
          <label class="flex flex-col gap-1.5">
            <span class="font-label text-label-md">Queue Priority</span>
            <select v-model="form.priority" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="NORMAL">NORMAL</option>
              <option value="URGENT">URGENT</option>
              <option value="EMERGENCY">EMERGENCY</option>
            </select>
          </label>
        </form>

        <!-- Footer Actions -->
        <div class="pt-3 border-t border-light-outline-variant flex flex-col sm:flex-row sm:items-center justify-between gap-3">
          <span class="font-mono text-mono-sm text-light-on-surface-variant">Next Sequence: {{ nextSequence }} (Room {{ form.room }})</span>
          <button @click="issueTicket" type="button" :disabled="isSubmitting" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md shrink-0 hover:bg-light-primary-container disabled:opacity-50">
            {{ isSubmitting ? 'Issuing...' : 'Issue Queue Ticket' }}
          </button>
        </div>
      </section>

      <!-- Right: Duplicate Guard & Room Load -->
      <aside class="lg:col-span-5 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <h2 class="font-headline text-title-lg text-light-on-surface">Duplicate-Ticket &amp; Room Load Guard</h2>
        
        <div class="p-3.5 rounded bg-warning-container text-on-warning-container text-body-sm">
          <strong>Duplicate Ticket Rule:</strong> System warns if a patient already holds an active ticket for the same service context.
        </div>

        <div class="divide-y divide-light-outline-variant border border-light-outline-variant rounded">
          <!-- Room 104 Load -->
          <div class="p-3 flex items-center justify-between text-body-sm">
            <span>Room 104 · Dr. Dawit Mekonnen</span>
            <span class="font-mono text-mono-sm text-light-primary font-semibold">7 Waiting</span>
          </div>
          <!-- Room 105 Load -->
          <div class="p-3 flex items-center justify-between text-body-sm">
            <span>Room 105 · Dr. Liya Bekele</span>
            <span class="font-mono text-mono-sm text-success font-semibold">3 Waiting</span>
          </div>
        </div>
      </aside>
      
    </main>
  </AppLayout>
</template>

<script setup>
import { reactive, ref } from 'vue';
import AppLayout from '@/layouts/AppLayout.vue';

// Form state
const form = reactive({
  department: 'IM_OPD',
  room: '104',
  doctor: 'dawit',
  priority: 'NORMAL'
});

const nextSequence = ref('OPD-016');
const isSubmitting = ref(false);

const issueTicket = async () => {
  isSubmitting.value = true;
  
  // Simulate a backend API call delay
  await new Promise(resolve => setTimeout(resolve, 800));
  
  // Simulate success
  alert(`Queue Ticket Issued Successfully!\n\nPatient: Tigist Kebede\nTicket: ${nextSequence.value}\nRoom: ${form.room}\nPriority: ${form.priority}`);
  
  // Increment sequence (simulating database logic)
  const currentNum = parseInt(nextSequence.value.split('-')[1]);
  nextSequence.value = `OPD-${String(currentNum + 1).padStart(3, '0')}`;
  
  isSubmitting.value = false;
};
</script>