<template>
  <AppLayout role="card-room">
    <!-- Top Context Header -->
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex items-center justify-between">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Patient Registration &amp; Duplicate Review</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Generates a unique internal Patient ID. Potential matches require manual review before creating a new profile.
        </p>
      </div>
      <span class="px-3 py-1 rounded-full bg-light-surface-container text-light-on-surface font-mono text-mono-sm">
        Next ID: {{ nextPatientId }}
      </span>
    </header>

    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      
      <!-- Registration Form -->
      <section class="lg:col-span-7 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-5">
        <h2 class="font-headline text-title-lg text-light-on-surface">Demographic &amp; Contact Information</h2>
        
        <form @submit.prevent="handleSubmit" class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <label class="flex flex-col gap-1.5">
            <span class="font-label text-label-md text-light-on-surface">First Name *</span>
            <input v-model="form.firstName" type="text" required class="w-full px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-lowest font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
          <label class="flex flex-col gap-1.5">
            <span class="font-label text-label-md text-light-on-surface">Last Name (Father's Name) *</span>
            <input v-model="form.lastName" type="text" required class="w-full px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-lowest font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
          <label class="flex flex-col gap-1.5">
            <span class="font-label text-label-md text-light-on-surface">Date of Birth *</span>
            <input v-model="form.dob" type="date" required class="w-full px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-lowest font-body text-body-md tabular-nums focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
          <label class="flex flex-col gap-1.5">
            <span class="font-label text-label-md text-light-on-surface">Gender *</span>
            <select v-model="form.gender" class="w-full px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-lowest font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="MALE">MALE</option>
              <option value="FEMALE">FEMALE</option>
              <option value="OTHER">OTHER</option>
            </select>
          </label>
          <label class="flex flex-col gap-1.5">
            <span class="font-label text-label-md text-light-on-surface">Phone Number *</span>
            <input v-model="form.phone" type="tel" required class="w-full px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-lowest font-mono text-mono-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
          <label class="flex flex-col gap-1.5">
            <span class="font-label text-label-md text-light-on-surface">Preferred Mobile Language</span>
            <select v-model="form.language" class="w-full px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-lowest font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="am">Amharic (am)</option>
              <option value="en">English (en)</option>
            </select>
          </label>
          <label class="flex flex-col gap-1.5">
            <span class="font-label text-label-md text-light-on-surface">Emergency Contact Phone</span>
            <input v-model="form.emergencyPhone" type="tel" class="w-full px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-lowest font-mono text-mono-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
          <label class="flex flex-col gap-1.5">
            <span class="font-label text-label-md text-light-on-surface-variant">Fayda National ID (Reserved Future)</span>
            <input type="text" disabled placeholder="Pending authorized integration" class="w-full px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container font-mono text-mono-sm text-light-outline cursor-not-allowed">
          </label>
        </form>

        <div class="pt-3 border-t border-light-outline-variant flex flex-col sm:flex-row sm:items-center justify-between gap-3">
          <span class="font-body text-body-sm text-light-on-surface-variant">Card Room Staff: clinical history remains hidden.</span>
          <div class="flex flex-wrap items-center gap-3 shrink-0">
            <button @click="checkDuplicates" type="button" class="px-4 py-2 rounded border border-light-outline-variant text-light-on-surface font-label text-label-md shrink-0 hover:bg-light-surface-container-low">
              Check Duplicates
            </button>
            <button @click="handleSubmit" type="button" :disabled="hasUnreviewedDuplicate" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md shrink-0 disabled:opacity-50 disabled:cursor-not-allowed">
              Create Profile
            </button>
          </div>
        </div>
      </section>

      <!-- Duplicate Review Panel -->
      <aside class="lg:col-span-5 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        
        <div v-if="duplicateFound" class="p-3.5 rounded bg-warning-container text-on-warning-container flex items-start gap-3">
          <span class="material-symbols-outlined text-title-lg shrink-0" aria-hidden="true">warning</span>
          <div>
            <span class="font-label text-label-md block">1 Potential Duplicate Found</span>
            <span class="font-body text-body-sm">Review before finalizing a new profile. Shared family phone numbers are common; never auto-merge.</span>
          </div>
        </div>

        <div v-else class="p-3.5 rounded bg-success-container text-on-success-container flex items-start gap-3">
          <span class="material-symbols-outlined text-title-lg shrink-0" aria-hidden="true">check_circle</span>
          <div>
            <span class="font-label text-label-md block">No Duplicates Found</span>
            <span class="font-body text-body-sm">You can safely create a new profile.</span>
          </div>
        </div>

        <!-- Duplicate Card with Side-by-Side Comparison -->
        <article v-if="duplicateFound" class="border border-light-outline-variant rounded p-4 bg-light-surface-container-low flex flex-col gap-3">
          <div class="flex items-center justify-between">
            <span class="font-mono text-mono-md font-semibold text-light-primary">PAT-2025-000812</span>
            <span class="px-2 py-0.5 rounded-full bg-info-container text-on-info-container font-label text-label-sm">Phone + Name Match</span>
          </div>

          <div class="border border-light-outline-variant rounded bg-light-surface-container-lowest overflow-hidden">
            <table class="w-full text-left border-collapse text-body-sm">
              <thead class="bg-light-surface-container-low border-b border-light-outline-variant">
                <tr>
                  <th class="px-2.5 py-1.5 font-label text-label-sm text-light-on-surface-variant">Field</th>
                  <th class="px-2.5 py-1.5 font-label text-label-sm text-light-on-surface-variant">New Entry</th>
                  <th class="px-2.5 py-1.5 font-label text-label-sm text-light-on-surface-variant">Existing</th>
                </tr>
              </thead>
              <tbody class="divide-y divide-light-outline-variant">
                <tr>
                  <td class="px-2.5 py-1.5 text-light-on-surface-variant">Name</td>
                  <td class="px-2.5 py-1.5 font-medium">{{ form.firstName }} {{ form.lastName }}</td>
                  <td class="px-2.5 py-1.5 font-medium">Abebe Bikila</td>
                </tr>
                <tr>
                  <td class="px-2.5 py-1.5 text-light-on-surface-variant">DOB</td>
                  <td class="px-2.5 py-1.5 font-mono text-mono-sm tabular-nums">{{ form.dob }}</td>
                  <td class="px-2.5 py-1.5 font-mono text-mono-sm tabular-nums">1984-05-14</td>
                </tr>
                <tr>
                  <td class="px-2.5 py-1.5 text-light-on-surface-variant">Phone</td>
                  <td class="px-2.5 py-1.5 font-mono text-mono-sm tabular-nums">{{ form.phone }}</td>
                  <td class="px-2.5 py-1.5 font-mono text-mono-sm tabular-nums text-warning">{{ form.phone }} (Shared)</td>
                </tr>
              </tbody>
            </table>
          </div>
          <p class="font-body text-body-sm text-light-on-surface-variant">Registered at Siko Tena Tabiya Health Center · Decision logged for audit.</p>
          <div class="pt-1 flex items-center gap-2">
            <button @click="useExistingProfile" type="button" class="flex-1 px-3 py-1.5 rounded bg-light-primary text-light-on-primary font-label text-label-sm">
              Use Existing Profile
            </button>
            <button @click="ignoreDuplicate" type="button" class="px-3 py-1.5 rounded border border-light-outline-variant bg-light-surface-container-lowest text-light-on-surface font-label text-label-sm hover:bg-light-surface-container">
              Not Same Person
            </button>
          </div>
        </article>

        <!-- Digital Patient Card Issuance -->
        <div class="p-4 rounded border border-light-outline-variant bg-light-surface-container-low flex items-center justify-between gap-3">
          <div>
            <span class="font-label text-label-md text-light-on-surface block">Patient ID &amp; QR Card</span>
            <span class="font-body text-body-sm text-light-on-surface-variant">Issue printable card after registration</span>
          </div>
          <button @click="isQrModalOpen = true" type="button" class="px-3 py-1.5 rounded border border-light-primary text-light-primary font-label text-label-sm shrink-0 hover:bg-light-surface-container">
            Print / Download QR
          </button>
        </div>
      </aside>
    </main>

    <!-- Printable Patient ID & QR Card Modal -->
    <div v-if="isQrModalOpen" class="fixed inset-0 z-50 bg-light-on-surface/50 flex items-center justify-center p-4">
      <div class="w-full max-w-md bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-md flex flex-col gap-4">
        
        <div class="flex items-center justify-between">
          <h2 class="font-headline text-title-lg text-light-on-surface">Patient ID &amp; QR Card</h2>
          <button @click="isQrModalOpen = false" type="button" class="p-1 rounded text-light-on-surface-variant hover:bg-light-surface-container">
            <span class="material-symbols-outlined text-title-md" aria-hidden="true">close</span>
          </button>
        </div>

        <div class="rounded-md border border-light-outline-variant bg-light-surface-container-low p-5 flex items-center gap-4">
          <div class="w-24 h-24 rounded bg-light-surface-container-lowest border border-light-outline-variant flex items-center justify-center shrink-0">
            <span class="material-symbols-outlined text-5xl text-light-on-surface" aria-hidden="true">qr_code_2</span>
          </div>
          <div class="flex flex-col gap-1 min-w-0">
            <span class="font-mono text-mono-md font-semibold text-light-primary">{{ nextPatientId }}</span>
            <span class="font-headline text-title-md text-light-on-surface">{{ form.firstName }} {{ form.lastName }}</span>
            <span class="font-body text-body-sm text-light-on-surface-variant">DOB: {{ form.dob }} · {{ form.gender }}</span>
            <span class="font-mono text-mono-sm text-light-on-surface-variant">Felege Hiwot Hospital</span>
          </div>
        </div>

        <p class="font-body text-body-sm text-light-on-surface-variant">
          Permanent digital and printed patient identifier for cross-facility check-in.
        </p>

        <div class="flex items-center justify-end gap-2 pt-2 border-t border-light-outline-variant">
          <button @click="isQrModalOpen = false" type="button" class="px-4 py-2 rounded border border-light-outline-variant font-label text-label-md hover:bg-light-surface-container-low">
            Close
          </button>
          <button @click="printCard" type="button" class="inline-flex items-center gap-1.5 px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md hover:bg-light-primary-container">
            <span class="material-symbols-outlined text-title-md" aria-hidden="true">print</span>
            <span>Print Card</span>
          </button>
        </div>
      </div>
    </div>
  </AppLayout>
</template>

<script setup>
import { ref, reactive } from 'vue';
import { useRouter } from 'vue-router';
import AppLayout from '@/layouts/AppLayout.vue';

const router = useRouter();

const nextPatientId = ref('PAT-2026-005104');
const isQrModalOpen = ref(false);

const form = reactive({
  firstName: 'Abebe',
  lastName: 'Bikila',
  dob: '1984-05-14',
  gender: 'MALE',
  phone: '0918442910',
  language: 'am',
  emergencyPhone: '0911782014'
});

const duplicateFound = ref(true);
const hasUnreviewedDuplicate = ref(true);

const checkDuplicates = () => {
  if (form.firstName === 'Abebe' && form.lastName === 'Bikila' && form.phone === '0918442910') {
    duplicateFound.value = true;
    hasUnreviewedDuplicate.value = true;
  } else {
    duplicateFound.value = false;
    hasUnreviewedDuplicate.value = false;
  }
};

const ignoreDuplicate = () => {
  duplicateFound.value = false;
  hasUnreviewedDuplicate.value = false;
};

const useExistingProfile = () => {
  router.push('/search');
};

const handleSubmit = () => {
  if (hasUnreviewedDuplicate.value) {
    alert('You must resolve the potential duplicate before creating a new profile.');
    return;
  }
  isQrModalOpen.value = true;
};

const printCard = () => {
  alert(`Printing Patient Card for ${form.firstName} ${form.lastName} (${nextPatientId.value}).`);
  isQrModalOpen.value = false;
};
</script>