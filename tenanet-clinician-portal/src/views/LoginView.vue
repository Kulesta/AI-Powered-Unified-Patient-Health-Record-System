<template>
  <div class="min-h-screen bg-light-surface text-light-on-surface font-body flex flex-col">
    <!-- Top Utility Bar -->
    <header class="w-full px-8 py-4 border-b border-light-outline-variant bg-light-surface-container-lowest flex items-center justify-between">
      <div class="flex items-center gap-3">
        <div class="w-9 h-9 rounded bg-light-primary text-light-on-primary flex items-center justify-center">
          <span class="material-symbols-outlined text-title-lg" aria-hidden="true">local_hospital</span>
        </div>
        <div>
          <span class="font-headline text-title-lg text-light-on-surface block">TenaNet EHR</span>
          <span class="font-body text-body-sm text-light-on-surface-variant">Unified Patient Health Record Portal</span>
        </div>
      </div>
      <div class="flex items-center gap-3">
        <span class="px-3 py-1 rounded-full bg-light-surface-container text-light-on-surface-variant font-label text-label-sm">Encrypted Session</span>
      </div>
    </header>

    <!-- Main Centered Auth Workspace -->
    <main class="flex-1 flex items-center justify-center p-8">
      <div class="w-full max-w-4xl grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
        
        <!-- Left: Sign-In & Facility Context Card -->
        <section class="lg:col-span-7 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-8 shadow-sm flex flex-col gap-6">
          <div>
            <h1 class="font-headline text-headline-lg text-light-on-surface mb-1">Staff &amp; Clinician Sign-In</h1>
            <p class="font-body text-body-md text-light-on-surface-variant">
              Authenticate with your institutional phone number and password. Your facility context is supplied by the service.
            </p>
          </div>

          <form @submit.prevent="handleLogin" class="flex flex-col gap-4">
            <p v-if="authStore.logoutError" class="text-amber-800 text-body-sm" role="status">
              {{ authStore.logoutError }}
            </p>
            <label class="flex flex-col gap-1.5">
              <span class="font-label text-label-md text-light-on-surface">Staff Phone Number</span>
              <input
                v-model="form.phoneNumber"
                type="tel"
                autocomplete="username"
                required
                class="w-full px-3 py-2.5 rounded border border-light-outline-variant bg-light-surface-container-lowest text-light-on-surface font-mono text-mono-md focus:border-light-primary focus:ring-1 focus:ring-light-primary"
              >
            </label>

            <label class="flex flex-col gap-1.5">
              <span class="font-label text-label-md text-light-on-surface">Password</span>
              <input 
                v-model="form.password"
                type="password" 
                autocomplete="current-password"
                required
                class="w-full px-3 py-2.5 rounded border border-light-outline-variant bg-light-surface-container-lowest text-light-on-surface font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary"
              >
            </label>

            <p v-if="loginError" class="text-light-error text-body-sm" role="alert">
              {{ loginError.message }}
              <span v-if="loginError.code"> ({{ loginError.code }})</span>
              <span v-if="loginError.requestId" class="block font-mono text-mono-sm">Request ID: {{ loginError.requestId }}</span>
              <ul v-if="loginError.details" class="mt-2 list-disc pl-5 text-xs">
                <li v-for="(messages, field) in loginError.details" :key="field">
                  {{ field }}: {{ Array.isArray(messages) ? messages.join(', ') : messages }}
                </li>
              </ul>
            </p>

            <!-- Action Footer -->
            <div class="pt-2 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
              <span class="font-body text-body-sm text-light-on-surface-variant">5 failed attempts lock account</span>
              <button 
                type="submit" 
                :disabled="isLoading"
                class="inline-flex items-center justify-center gap-2 px-5 py-2.5 rounded bg-light-primary text-light-on-primary font-label text-label-lg hover:bg-light-primary-container transition-colors disabled:opacity-50 shrink-0"
              >
                <span v-if="isLoading" class="material-symbols-outlined text-title-md animate-spin">progress_activity</span>
                <span v-else class="material-symbols-outlined text-title-md">lock_open</span>
                <span>{{ isLoading ? 'Authenticating...' : 'Sign In to Portal' }}</span>
              </button>
            </div>
          </form>
        </section>

        <!-- Right: Security & Role Boundary Card -->
        <aside class="lg:col-span-5 flex flex-col gap-4">
          <article class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
            <div class="flex items-center gap-2.5 text-light-primary">
              <span class="material-symbols-outlined text-title-lg" aria-hidden="true">verified_user</span>
              <h2 class="font-headline text-title-lg text-light-on-surface">Four-Layer Access Control</h2>
            </div>
            <p class="font-body text-body-md text-light-on-surface-variant text-pretty">
              Role assignment alone does not grant patient-record access. Every clinical view is evaluated by your active facility membership, declared purpose, and record category.
            </p>
            <ul class="flex flex-col gap-2.5 text-body-sm text-light-on-surface-variant">
              <li class="flex items-start gap-2">
                <span class="material-symbols-outlined text-success text-title-md shrink-0" aria-hidden="true">check_circle</span>
                <span><strong>Clinicians (OPD/ER):</strong> Permitted longitudinal history, encounter charting, &amp; Clinical-Record AI Assistant.</span>
              </li>
              <li class="flex items-start gap-2">
                <span class="material-symbols-outlined text-success text-title-md shrink-0" aria-hidden="true">check_circle</span>
                <span><strong>Card Room Staff:</strong> Demographics, duplicate review, visit registration, and queue management only.</span>
              </li>
              <li class="flex items-start gap-2">
                <span class="material-symbols-outlined text-light-outline text-title-md shrink-0" aria-hidden="true">shield</span>
                <span><strong>Facility &amp; Super Admins:</strong> Configuration and audit review only — no routine clinical PHI access.</span>
              </li>
            </ul>
          </article>

          <article class="bg-light-surface-container-low border border-light-outline-variant rounded-md p-5 flex flex-col gap-2">
            <span class="font-label text-label-md text-light-on-surface">Audit &amp; Accountability Notice</span>
            <p class="font-body text-body-sm text-light-on-surface-variant">
              All logins, denied attempts, Break-Glass overrides, and AI queries are recorded in an append-only audit log.
            </p>
          </article>
        </aside>
      </div>
    </main>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue';
import { useRouter } from 'vue-router';
import { useAuthStore } from '@/stores/auth'; // Import your Pinia store

const router = useRouter();
const authStore = useAuthStore();

const isLoading = ref(false);
const loginError = ref(null);

const form = reactive({
  phoneNumber: '',
  password: ''
});

const handleLogin = async () => {
  isLoading.value = true;
  loginError.value = null;
  try {
    await authStore.login({
    phoneNumber: form.phoneNumber,
    password: form.password
    });
    router.push('/dashboard');
  } catch (error) {
  loginError.value = {
    message: error.message || 'Login failed. Check your credentials and try again.',
    code: error.code,
    requestId: error.requestId,
    details: error.details,
  };
  } finally {
    isLoading.value = false;
  }
};
</script>