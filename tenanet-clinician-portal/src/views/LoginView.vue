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
              Authenticate with your institutional credentials, active facility context, and SMS OTP verification.
            </p>
          </div>

          <!-- Session Expiration Notice -->
          <div class="p-3.5 rounded bg-warning-container text-on-warning-container flex items-start gap-3">
            <span class="material-symbols-outlined text-title-lg shrink-0 mt-0.5" aria-hidden="true">schedule</span>
            <div class="flex flex-col gap-0.5">
              <span class="font-label text-label-md">Previous session expired (15-minute JWT timeout)</span>
              <span class="font-body text-body-sm">
                For patient-record protection, inactive portal sessions expire automatically. Re-authenticate to resume your OPD workflow.
              </span>
            </div>
          </div>

          <form @submit.prevent="handleLogin" class="flex flex-col gap-4">
            <!-- Facility Context (Requirement: FREQ-09) -->
            <label class="flex flex-col gap-1.5">
              <span class="font-label text-label-md text-light-on-surface">Active Participating Facility</span>
              <select 
                v-model="form.facilityId"
                class="w-full px-3 py-2.5 rounded border border-light-outline-variant bg-light-surface-container-lowest text-light-on-surface font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary"
              >
                <option value="felege_hiwot">Felege Hiwot Comprehensive Specialized Hospital (Bahir Dar)</option>
                <option value="tibebe_ghion">Tibebe Ghion Specialized Hospital (Bahir Dar)</option>
                <option value="gambi">Gambi Hospital (Bahir Dar)</option>
                <option value="poly_campus">Bahir Dar University Poly Campus Clinic</option>
                <option value="siko_tena">Siko Tena Tabiya Health Center</option>
              </select>
            </label>

            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <!-- Identifier -->
              <label class="flex flex-col gap-1.5">
                <span class="font-label text-label-md text-light-on-surface">Staff Phone or Username</span>
                <input 
                  v-model="form.identifier"
                  type="tel" 
                  class="w-full px-3 py-2.5 rounded border border-light-outline-variant bg-light-surface-container-lowest text-light-on-surface font-mono text-mono-md focus:border-light-primary focus:ring-1 focus:ring-light-primary"
                >
              </label>

              <!-- Purpose of Use (Requirement: BR-06) -->
              <label class="flex flex-col gap-1.5">
                <span class="font-label text-label-md text-light-on-surface">Declared Access Purpose</span>
                <select 
                  v-model="form.purpose"
                  class="w-full px-3 py-2.5 rounded border border-light-outline-variant bg-light-surface-container-lowest text-light-on-surface font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary"
                >
                  <option value="OPD_CONSULTATION">OPD Consultation &amp; Treatment</option>
                  <option value="ER_EMERGENCY">ER Emergency Care</option>
                  <option value="REGISTRATION">Card Room Registration &amp; Queue</option>
                  <option value="DIAGNOSTIC">Diagnostic Processing (Lab / Radiology)</option>
                  <option value="ADMIN_AUDIT">Facility Administration &amp; Audit</option>
                </select>
              </label>
            </div>

            <label class="flex flex-col gap-1.5">
              <span class="font-label text-label-md text-light-on-surface">Password</span>
              <input 
                v-model="form.password"
                type="password" 
                class="w-full px-3 py-2.5 rounded border border-light-outline-variant bg-light-surface-container-lowest text-light-on-surface font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary"
              >
            </label>

            <!-- SMS OTP / MFA Verification (Requirement: 3.4.2) -->
            <div class="p-4 rounded bg-light-surface-container-low border border-light-outline-variant flex flex-col gap-3">
              <div class="flex items-center justify-between">
                <span class="font-label text-label-md text-light-on-surface">Staff SMS OTP / MFA Code</span>
                <span class="font-mono text-mono-sm text-light-primary tabular-nums">Code sent to +251 918 ••• 109</span>
              </div>
              <div class="flex items-center gap-3">
                <input 
                  v-model="form.otp"
                  type="text" 
                  maxlength="6" 
                  class="w-40 px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-lowest font-mono text-mono-md tracking-widest text-center text-light-on-surface focus:border-light-primary focus:ring-1 focus:ring-light-primary"
                >
                <button 
                  type="button" 
                  @click="resendOtp"
                  :disabled="otpTimer > 0"
                  class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-lowest text-light-primary font-label text-label-md hover:bg-light-surface-container disabled:opacity-50"
                >
                  Resend OTP <span v-if="otpTimer > 0">({{ otpTimer }}s)</span>
                </button>
              </div>
            </div>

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
import { ref, reactive, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { useAuthStore } from '@/stores/auth'; // Import your Pinia store

const router = useRouter();
const authStore = useAuthStore();

const isLoading = ref(false);
const otpTimer = ref(42); // Countdown for OTP resend

const form = reactive({
  facilityId: 'felege_hiwot',
  identifier: '0918245109',
  purpose: 'OPD_CONSULTATION',
  password: '',
  otp: ''
});

// OTP Timer Logic
onMounted(() => {
  const interval = setInterval(() => {
    if (otpTimer.value > 0) otpTimer.value--;
    else clearInterval(interval);
  }, 1000);
});

const resendOtp = () => {
  otpTimer.value = 42;
  // TODO: Call API to resend OTP
  console.log('Resending OTP...');
};

const handleLogin = async () => {
  isLoading.value = true;
  try {
    // Call Laravel API via Pinia Store
    await authStore.login({
      facilityId: form.facilityId,
      identifier: form.identifier,
      purpose: form.purpose,
      password: form.password,
      otp: form.otp
    });

    // Route based on role (e.g., Doctor -> Dashboard, Admin -> Admin Panel)
    router.push('/dashboard');
  } catch (error) {
    alert('Login failed. Please check your credentials and OTP.');
    console.error(error);
  } finally {
    isLoading.value = false;
  }
};
</script>