<script setup>
import { computed, ref } from 'vue'
import { useAuthStore } from '@/stores/auth'

const auth = useAuthStore()
const savedBannerVisible = ref(false)

const isAdmin = computed(() => auth.isAdmin)
const isClinician = computed(() => auth.isClinician)
const user = computed(() => auth.user || {})

// Compute initials (e.g., "Dr. Dawit Mekonnen" -> "DM")
const initials = computed(() => {
  const name = user.value.name || 'User'
  const cleanName = name.replace(/^Dr\.\s+/i, '') // strip title
  return cleanName
    .split(' ')
    .map((n) => n[0])
    .filter(Boolean)
    .slice(0, 2)
    .join('')
    .toUpperCase()
})

const roleLabel = computed(() => auth.userRole || 'STAFF')
const facilityName = computed(() => user.value.facilityName || 'Facility')

// Admin Permissions derived from auth.permissions
const adminPermissions = computed(() => {
  const has = (k) => auth.can(k)
  return [
    {
      label: 'Facility Onboarding & Status Control',
      status: has('facility_onboard') ? 'GRANTED' : 'RESTRICTED',
      tone: has('facility_onboard') ? 'success' : 'error',
    },
    {
      label: 'Global Session & Retention Policies',
      status: has('global_policy_manage') ? 'GRANTED' : 'RESTRICTED',
      tone: has('global_policy_manage') ? 'success' : 'error',
    },
    {
      label: 'Immutable Audit Log Review & Export',
      status: has('audit_review_export') ? 'LOGGED' : 'RESTRICTED',
      tone: has('audit_review_export') ? 'info' : 'error',
    },
    {
      label: 'Patient Clinical Encounter & Lab Charts',
      status: 'RESTRICTED',
      tone: 'error',
    },
  ]
})

// Clinician Facility Memberships derived from auth.facilities
const memberships = computed(() =>
  (auth.facilities || []).map((f) => ({
    facility: f.name || f.facility_name || 'Unknown Facility',
    role: f.pivot?.role || f.role || 'STAFF',
    status: f.status || 'ACTIVE',
    tone: f.is_primary ? 'success' : 'info',
  }))
)

// Mocked Recent Activity (wire to a real endpoint later)
const recentActivity = [
  {
    title: 'Portal Sign-In · OPD-RM104-WS02',
    time: 'Dec 21, 2026 · 08:12 EAT',
    badge: 'CURRENT',
    tone: 'success',
  },
  {
    title: 'Digital Signature Verified',
    time: 'Dec 20, 2026 · 16:40 EAT',
    meta: 'ENC-9984',
  },
]

function save() {
  savedBannerVisible.value = true
}
</script>

<template>
  <main class="p-6 flex flex-col gap-6">
    <!-- Saved Banner -->
    <div
      v-if="savedBannerVisible"
      class="p-3.5 rounded bg-success-container text-on-success-container flex items-center justify-between gap-3"
    >
      <div class="flex items-center gap-2">
        <span class="material-symbols-outlined text-title-md shrink-0" aria-hidden="true">check_circle</span>
        <span class="font-body text-body-sm">
          {{ isAdmin ? 'Administrator profile & security preferences updated in audit trail.' : 'Profile contact preferences updated and logged.' }}
        </span>
      </div>
      <button type="button" @click="savedBannerVisible = false" class="p-1 rounded">
        <span class="material-symbols-outlined text-title-md" aria-hidden="true">close</span>
      </button>
    </div>

    <!-- Header -->
    <header class="flex flex-wrap items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">
          {{ isAdmin ? 'Admin Profile & Security Settings' : 'Clinician & Staff Profile' }}
        </h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          {{ isAdmin
            ? 'Platform governance identity, hardware MFA, and session controls. Clinical patient charts remain restricted.'
            : `${facilityName} · License #${user.licenseNo || 'ETH-MD-4481'} · ${roleLabel}` }}
        </p>
      </div>
      <button
        type="button"
        @click="save"
        class="inline-flex items-center gap-2 px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md hover:bg-light-primary-container shrink-0"
      >
        <span class="material-symbols-outlined text-title-md" aria-hidden="true">save</span>
        <span>{{ isAdmin ? 'Save Security Settings' : 'Save Changes' }}</span>
      </button>
    </header>

    <!-- Main Grid -->
    <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      <!-- LEFT COLUMN: Identity & Role-Specific Content -->
      <div class="lg:col-span-7 flex flex-col gap-6">
        <!-- Identity Card (Shared) -->
        <section class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-5">
          <div class="flex items-center gap-4">
            <div
              class="w-16 h-16 rounded-full flex items-center justify-center font-headline text-title-lg shrink-0"
              :class="isAdmin ? 'bg-light-primary text-light-on-primary' : 'bg-info-container text-on-info-container'"
            >
              {{ initials }}
            </div>
            <div class="min-w-0">
              <div class="flex flex-wrap items-center gap-2">
                <h2 class="font-headline text-title-lg text-light-on-surface">{{ user.name || 'Loading...' }}</h2>
                <span
                  class="px-2.5 py-0.5 rounded-full font-label text-label-sm"
                  :class="isAdmin ? 'bg-info-container text-on-info-container' : 'bg-success-container text-on-success-container'"
                >
                  {{ isAdmin ? roleLabel : 'VERIFIED CLINICIAN' }}
                </span>
              </div>
              <p class="font-body text-body-sm text-light-on-surface-variant">
                {{ isAdmin ? 'National Platform Governance · 5 Participating Facilities' : (user.department || 'Internal Medicine · Outpatient Room 104') }}
              </p>
            </div>
          </div>

          <div class="grid grid-cols-1 md:grid-cols-2 gap-4 pt-2 border-t border-light-outline-variant">
            <label class="flex flex-col gap-1.5">
              <span class="font-label text-label-md">Name</span>
              <input type="text" readonly :value="user.name"
                class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-low font-body text-body-md" />
            </label>
            <label class="flex flex-col gap-1.5">
              <span class="font-label text-label-md">{{ isAdmin ? 'Governance Email' : 'Official Email' }}</span>
              <input type="email" :value="user.email"
                class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md" />
            </label>
            <label class="flex flex-col gap-1.5">
              <span class="font-label text-label-md">{{ isAdmin ? 'Recovery Phone' : 'Work Phone' }}</span>
              <input type="tel" :value="user.phone"
                class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-md" />
            </label>
            <label class="flex flex-col gap-1.5">
              <span class="font-label text-label-md">{{ isAdmin ? 'Clinical Data Boundary' : 'Department & Room' }}</span>
              <input type="text" readonly :value="isAdmin ? 'Metadata & Audit Only' : (user.department || 'Internal Medicine · Room 104')"
                class="px-3 py-2 rounded border border-light-outline-variant bg-light-surface-container-low font-mono text-mono-sm" />
            </label>
          </div>
        </section>

        <!-- Admin-Only: Permissions & Boundaries -->
        <section v-if="isAdmin" class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-3">
          <h2 class="font-headline text-title-lg text-light-on-surface">Assigned Permissions &amp; Boundaries</h2>
          <div class="divide-y divide-light-outline-variant border border-light-outline-variant rounded">
            <div v-for="p in adminPermissions" :key="p.label" class="p-3.5 flex items-center justify-between">
              <span class="font-body text-body-md">{{ p.label }}</span>
              <span class="px-2.5 py-0.5 rounded-full font-label text-label-sm"
                :class="{
                  'bg-success-container text-on-success-container': p.tone === 'success',
                  'bg-info-container text-on-info-container': p.tone === 'info',
                  'bg-light-error-container text-light-on-error-container': p.tone === 'error',
                }">
                {{ p.status }}
              </span>
            </div>
          </div>
        </section>

        <!-- Clinician-Only: Facility Memberships -->
        <section v-if="isClinician" class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md shadow-sm overflow-hidden">
          <div class="px-5 py-4 border-b border-light-outline-variant flex items-center justify-between">
            <h2 class="font-headline text-title-lg text-light-on-surface">Active Facility Memberships</h2>
            <span class="font-mono text-mono-sm text-light-on-surface-variant">{{ memberships.length }} Facilities</span>
          </div>
          <table class="w-full text-left border-collapse">
            <thead class="bg-light-surface-container-low border-b border-light-outline-variant">
              <tr>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Facility</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Role</th>
                <th class="px-4 py-3 font-label text-label-md text-light-on-surface-variant">Status</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-light-outline-variant">
              <tr v-for="m in memberships" :key="m.facility">
                <td class="px-4 py-3 font-body text-body-md font-medium">{{ m.facility }}</td>
                <td class="px-4 py-3 font-mono text-mono-sm text-light-on-surface-variant">{{ m.role }}</td>
                <td class="px-4 py-3">
                  <span class="px-2.5 py-0.5 rounded-full font-label text-label-sm"
                    :class="m.tone === 'success' ? 'bg-success-container text-on-success-container' : 'bg-info-container text-on-info-container'">
                    {{ m.status }}
                  </span>
                </td>
              </tr>
            </tbody>
          </table>
        </section>
      </div>

      <!-- RIGHT COLUMN: Role-Specific Security & Activity -->
      <div class="lg:col-span-5 flex flex-col gap-6">
        <!-- Admin MFA -->
        <section v-if="isAdmin" class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
          <h2 class="font-headline text-title-lg text-light-on-surface">Multi-Factor Authentication</h2>
          <div class="p-3.5 rounded bg-light-surface-container-low border border-light-outline-variant flex items-center justify-between gap-3">
            <div>
              <span class="font-label text-label-md block">Hardware Security Key + TOTP</span>
              <span class="font-body text-body-sm text-light-on-surface-variant">Required on every privileged session</span>
            </div>
            <span class="px-2.5 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm shrink-0">VERIFIED</span>
          </div>
          <div class="p-3.5 rounded bg-light-surface-container-low border border-light-outline-variant flex items-center justify-between gap-3">
            <div>
              <span class="font-label text-label-md block">Backup Recovery Codes</span>
              <span class="font-body text-body-sm text-light-on-surface-variant">4 of 8 single-use codes remaining</span>
            </div>
            <button type="button" class="px-3 py-1 rounded border border-light-outline-variant font-label text-label-sm shrink-0">Regenerate</button>
          </div>
          <button type="button" class="px-4 py-2 rounded border border-light-outline-variant text-light-on-surface font-label text-label-md self-start hover:bg-light-surface-container-low">Update Admin Password</button>
        </section>

        <!-- Clinician Security -->
        <section v-if="isClinician" class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
          <h2 class="font-headline text-title-lg text-light-on-surface">Security &amp; Session Controls</h2>
          <div class="p-3.5 rounded bg-light-surface-container-low border border-light-outline-variant flex items-center justify-between gap-3">
            <div>
              <span class="font-label text-label-md block">Multi-Factor Authentication</span>
              <span class="font-body text-body-sm text-light-on-surface-variant">SMS OTP to {{ user.phone || '+251 911 ••• 819' }}</span>
            </div>
            <span class="px-2.5 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm shrink-0">ENABLED</span>
          </div>
          <div class="p-3.5 rounded bg-light-surface-container-low border border-light-outline-variant flex items-center justify-between gap-3">
            <div>
              <span class="font-label text-label-md block">Inactivity Session Lock</span>
              <span class="font-body text-body-sm text-light-on-surface-variant">Auto-locks clinical charts after 2 minutes</span>
            </div>
            <span class="font-mono text-mono-sm text-light-on-surface-variant shrink-0">02:00</span>
          </div>
          <div class="flex flex-wrap items-center gap-2 pt-2 border-t border-light-outline-variant">
            <button type="button" class="px-3.5 py-2 rounded border border-light-outline-variant text-light-on-surface font-label text-label-md hover:bg-light-surface-container-low">Change Password</button>
            <button type="button" class="px-3.5 py-2 rounded border border-light-error text-light-error font-label text-label-md hover:bg-light-error-container/30">Sign Out Other Sessions</button>
          </div>
        </section>

        <!-- Shared Recent Activity (Clinician only per HTML, but safe to show both) -->
        <section v-if="!isAdmin" class="bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-3">
          <h2 class="font-headline text-title-lg text-light-on-surface">Recent Account Activity</h2>
          <div
            v-for="(a, i) in recentActivity"
            :key="a.title"
            class="flex items-center justify-between text-body-sm py-2"
            :class="i < recentActivity.length - 1 ? 'border-b border-light-outline-variant' : ''"
          >
            <div>
              <span class="font-medium text-light-on-surface block">{{ a.title }}</span>
              <span class="font-mono text-mono-sm text-light-on-surface-variant">{{ a.time }}</span>
            </div>
            <span v-if="a.badge" class="px-2 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm">
              {{ a.badge }}
            </span>
            <span v-else class="font-mono text-mono-sm text-light-on-surface-variant">{{ a.meta }}</span>
          </div>
        </section>
      </div>
    </div>
  </main>
</template>