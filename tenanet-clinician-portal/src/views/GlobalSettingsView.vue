<template>
  <AppLayout role="super-admin">
    <!-- Top Context Header -->
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Super Admin General Settings</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Configure platform-wide security policies, external integrations, and audit retention.
        </p>
      </div>
      <span class="px-3 py-1 rounded-full bg-light-surface-container text-light-on-surface font-label text-label-sm shrink-0">
        No Clinical PHI Access
      </span>
    </header>

    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      
      <!-- Security & Session Policy -->
      <section class="lg:col-span-6 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <h2 class="font-headline text-title-lg text-light-on-surface">Authentication &amp; Session Policy</h2>
        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md text-light-on-surface">Failed Login Lockout</span>
            <select v-model="settings.lockout" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="5_15">5 attempts (15 min lock)</option>
              <option value="3_30">3 attempts (30 min lock)</option>
            </select>
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md text-light-on-surface">Portal Idle Timeout</span>
            <select v-model="settings.idleTimeout" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="15">15 minutes</option>
              <option value="30">30 minutes</option>
            </select>
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md text-light-on-surface">Emergency Break-Glass Grant</span>
            <select v-model="settings.breakGlass" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="4">4 hours (auto-expire)</option>
              <option value="2">2 hours (auto-expire)</option>
            </select>
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md text-light-on-surface">Admin MFA Enforcement</span>
            <select v-model="settings.mfa" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="admins">Required for all Admins</option>
              <option value="staff">Required for all Staff</option>
            </select>
          </label>
        </div>
        <div class="p-3.5 rounded bg-info-container text-on-info-container text-body-sm">
          Changes apply to new sessions immediately across all participating facilities.
        </div>
      </section>

      <!-- External Integrations & Feature Controls -->
      <section class="lg:col-span-6 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <h2 class="font-headline text-title-lg text-light-on-surface">External Integrations &amp; AI Guardrails</h2>
        <div class="divide-y divide-light-outline-variant border border-light-outline-variant rounded">
          <label class="p-3.5 flex items-center justify-between gap-4 cursor-pointer">
            <div>
              <span class="font-label text-label-md text-light-on-surface block">Fayda National ID Sign-Up</span>
              <span class="font-body text-body-sm text-light-on-surface-variant">Allow patient identity verification via Fayda</span>
            </div>
            <input v-model="settings.faydaEnabled" type="checkbox" class="w-5 h-5 rounded border-light-outline-variant text-light-primary focus:ring-light-primary">
          </label>
          <label class="p-3.5 flex items-center justify-between gap-4 cursor-pointer">
            <div>
              <span class="font-label text-label-md text-light-on-surface block">SMS &amp; Push Appointment Reminders</span>
              <span class="font-body text-body-sm text-light-on-surface-variant">Automated 24h &amp; 2h reminders via gateway</span>
            </div>
            <input v-model="settings.remindersEnabled" type="checkbox" class="w-5 h-5 rounded border-light-outline-variant text-light-primary focus:ring-light-primary">
          </label>
          <label class="p-3.5 flex items-center justify-between gap-4 cursor-pointer">
            <div>
              <span class="font-label text-label-md text-light-on-surface block">Clinical-Record AI Assistant</span>
              <span class="font-body text-body-sm text-light-on-surface-variant">Strict PII masking &amp; citation guardrail</span>
            </div>
            <input v-model="settings.aiAssistantEnabled" type="checkbox" class="w-5 h-5 rounded border-light-outline-variant text-light-primary focus:ring-light-primary">
          </label>
        </div>
      </section>

      <!-- Audit Retention & Maintenance -->
      <section class="lg:col-span-12 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <h2 class="font-headline text-title-lg text-light-on-surface">Audit Retention &amp; Platform Maintenance</h2>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md text-light-on-surface">Default Language</span>
            <select v-model="settings.language" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="am_en">Amharic (አማርኛ) &amp; English</option>
              <option value="en">English only</option>
            </select>
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md text-light-on-surface">Immutable Audit Retention</span>
            <select v-model="settings.auditRetention" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="7">7 Years (Immutable Ledger)</option>
              <option value="10">10 Years (Immutable Ledger)</option>
            </select>
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md text-light-on-surface">Automated Backup Window</span>
            <input v-model="settings.backupWindow" type="text" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-md tabular-nums focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
        </div>
        <div class="pt-3 border-t border-light-outline-variant flex items-center justify-between gap-4">
          <span class="font-body text-body-sm text-light-on-surface-variant">All configuration updates are recorded in System Audit Logs.</span>
          <button @click="saveSettings" type="button" :disabled="isSaving" class="px-5 py-2.5 rounded bg-light-primary text-light-on-primary font-label text-label-md shrink-0 hover:bg-light-primary-container disabled:opacity-50">
            {{ isSaving ? 'Saving...' : 'Save Global Settings' }}
          </button>
        </div>
      </section>

      <!-- Participating Facilities Status Control -->
      <section class="lg:col-span-12 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <div class="flex items-center justify-between gap-4">
          <div>
            <h2 class="font-headline text-title-lg text-light-on-surface">Participating Facilities Status</h2>
            <p class="font-body text-body-sm text-light-on-surface-variant">Activate pending facilities or suspend access globally.</p>
          </div>
          <span class="px-2.5 py-0.5 rounded-full bg-info-container text-on-info-container font-label text-label-sm shrink-0">
            {{ facilities.length }} Facilities
          </span>
        </div>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-3">
          <div v-for="fac in facilities" :key="fac.id" class="p-3.5 rounded border border-light-outline-variant flex items-center justify-between gap-3">
            <div>
              <span class="font-label text-label-md block">{{ fac.name }}</span>
              <span class="font-body text-body-sm text-light-on-surface-variant">{{ fac.city }} · {{ fac.type }}</span>
            </div>
            <div class="flex items-center gap-2 shrink-0">
              <span class="px-2 py-0.5 rounded-full font-label text-label-sm" :class="statusClass(fac.status)">
                {{ fac.status }}
              </span>
              <button @click="toggleStatus(fac)" type="button"
                :class="['px-2.5 py-1 rounded font-label text-label-sm transition-colors', fac.status === 'ACTIVE' ? 'border border-light-outline-variant hover:bg-light-surface-container-low' : 'bg-light-primary text-light-on-primary hover:bg-light-primary-container']">
                {{ fac.status === 'ACTIVE' ? 'Suspend' : 'Activate' }}
              </button>
            </div>
          </div>
        </div>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { reactive, ref } from 'vue';
import AppLayout from '@/layouts/AppLayout.vue';

const isSaving = ref(false);

const settings = reactive({
  lockout: '5_15',
  idleTimeout: '15',
  breakGlass: '4',
  mfa: 'admins',
  faydaEnabled: true,
  remindersEnabled: true,
  aiAssistantEnabled: true,
  language: 'am_en',
  auditRetention: '7',
  backupWindow: '02:00 EAT Daily'
});

const facilities = ref([
  { id: 1, name: 'Felege Hiwot Comprehensive Hospital', city: 'Bahir Dar', type: 'HOSPITAL', status: 'ACTIVE' },
  { id: 2, name: 'Bahir Dar University Poly Clinic', city: 'Bahir Dar', type: 'CLINIC', status: 'PENDING' },
  { id: 3, name: 'Tibebe Ghion Specialized Hospital', city: 'Bahir Dar', type: 'HOSPITAL', status: 'ACTIVE' },
  { id: 4, name: 'Gambi Hospital', city: 'Bahir Dar', type: 'HOSPITAL', status: 'ACTIVE' },
]);

const statusClass = (status) => {
  if (status === 'ACTIVE') return 'bg-success-container text-on-success-container';
  if (status === 'PENDING') return 'bg-warning-container text-on-warning-container';
  if (status === 'SUSPENDED') return 'bg-light-error-container text-light-on-error-container';
  return 'bg-light-surface-container text-light-on-surface-variant';
};

const toggleStatus = (fac) => {
  fac.status = fac.status === 'ACTIVE' ? 'SUSPENDED' : 'ACTIVE';
};

const saveSettings = async () => {
  isSaving.value = true;
  await new Promise(r => setTimeout(r, 1000));
  alert(`Global settings saved.\n\nSecurity: Lockout ${settings.lockout}, Idle ${settings.idleTimeout}m, Break-Glass ${settings.breakGlass}h\nIntegrations: Fayda ${settings.faydaEnabled ? 'ON' : 'OFF'}, Reminders ${settings.remindersEnabled ? 'ON' : 'OFF'}, AI ${settings.aiAssistantEnabled ? 'ON' : 'OFF'}\nAudit: ${settings.auditRetention}-year retention · Backup ${settings.backupWindow}\n\nThe update has been recorded in System Audit Logs.`);
  isSaving.value = false;
};
</script>