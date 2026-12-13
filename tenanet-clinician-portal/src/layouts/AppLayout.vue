<template>
  <div class="bg-light-surface text-light-on-surface font-body min-h-screen flex">
    <aside class="w-60 bg-light-surface-container-lowest border-r border-light-outline-variant flex flex-col justify-between shrink-0">
      <div class="p-4 flex flex-col gap-6">
        <div class="flex items-center gap-2.5 px-2">
          <div :class="[
            'w-8 h-8 rounded flex items-center justify-center',
            role === 'break-glass' ? 'bg-light-secondary text-light-on-secondary' : 'bg-light-primary text-light-on-primary'
          ]">
            <span class="material-symbols-outlined text-title-md">
              {{ role === 'triage' ? 'monitor_heart' : role === 'qr-lookup' ? 'qr_code_scanner' : role === 'diagnostics' ? 'biotech' : role === 'radiology' ? 'radiology' : role === 'break-glass' ? 'emergency' : role === 'appointments' ? 'event' : role === 'super-admin' ? 'domain_add' : role === 'system-admin' ? 'dns' : 'local_hospital' }}
            </span>
          </div>
          <div>
            <span class="font-headline text-title-md text-light-on-surface block">
              {{ role === 'super-admin' ? 'TenaNet Platform' : role === 'system-admin' ? 'TenaNet Tech' : 'TenaNet EHR' }}
            </span>
            <span :class="['font-mono text-mono-sm', role === 'break-glass' ? 'text-light-secondary' : 'text-light-on-surface-variant']">
              {{ role === 'card-room' ? 'CARD ROOM' : role === 'triage' ? 'TRIAGE BAY' : role === 'qr-lookup' ? 'QR LOOKUP' : role === 'diagnostics' ? 'DIAGNOSTICS' : role === 'radiology' ? 'RADIOLOGY' : role === 'ai-assistant' ? 'OPD / ER AI' : role === 'break-glass' ? 'ER BREAK-GLASS' : role === 'appointments' ? 'APPOINTMENTS' : role === 'super-admin' ? 'SUPER ADMIN' : role === 'facility-admin' ? 'FACILITY ADMIN' : role === 'system-admin' ? 'SYSTEM ADMIN' : 'OPD PORTAL' }}
            </span>
          </div>
        </div>

        <nav class="flex flex-col gap-1" aria-label="Primary Navigation">
          
          <!-- ============ SUPER ADMIN ============ -->
          <template v-if="role === 'super-admin'">
            <router-link to="/platform-onboarding" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">domain</span>
              <span>Facility Onboarding</span>
            </router-link>
            <router-link to="/global-settings" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">settings</span>
              <span>Global Settings</span>
            </router-link>
            <router-link to="/audit-log" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">policy</span>
              <span>System Audit Logs</span>
            </router-link>
          </template>

          <!-- ============ FACILITY ADMIN ============ -->
          <template v-else-if="role === 'facility-admin'">
            <router-link to="/admin" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">admin_panel_settings</span>
              <span>Facility &amp; Audit</span>
            </router-link>
          </template>

          <!-- ============ SYSTEM ADMIN ============ -->
          <template v-else-if="role === 'system-admin'">
            <router-link to="/system-admin" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">dns</span>
              <span>Services &amp; RBAC</span>
            </router-link>
          </template>

          <!-- ============ QR LOOKUP ============ -->
          <template v-else-if="role === 'qr-lookup'">
            <router-link to="/qr-lookup" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">qr_code_scanner</span>
              <span>QR Check-In Lookup</span>
            </router-link>
            <router-link to="/dashboard" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">dashboard</span>
              <span>Dashboard &amp; Queue</span>
            </router-link>
          </template>

          <!-- ============ TRIAGE ============ -->
          <template v-else-if="role === 'triage'">
            <router-link to="/triage" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">monitor_heart</span>
              <span>Triage &amp; Vitals</span>
            </router-link>
            <router-link to="/dashboard" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">dashboard</span>
              <span>OPD Queue</span>
            </router-link>
          </template>

          <!-- ============ CARD ROOM ============ -->
          <template v-else-if="role === 'card-room'">
            <router-link to="/registration" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">person_add</span>
              <span>Registration</span>
            </router-link>
            <router-link to="/visit-queue" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">confirmation_number</span>
              <span>Visit &amp; Queue</span>
            </router-link>
          </template>

          <!-- ============ DIAGNOSTICS ============ -->
          <template v-else-if="role === 'diagnostics'">
            <router-link to="/dashboard" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">dashboard</span>
              <span>Dashboard &amp; Queue</span>
            </router-link>
            <router-link to="/diagnostics" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">biotech</span>
              <span>Lab &amp; Radiology</span>
            </router-link>
          </template>

          <!-- ============ RADIOLOGY ============ -->
          <template v-else-if="role === 'radiology'">
            <router-link to="/radiology" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">radiology</span>
              <span>Imaging Worklist</span>
            </router-link>
          </template>

          <!-- ============ REFERRALS ============ -->
          <template v-else-if="role === 'referrals'">
            <router-link to="/dashboard" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">dashboard</span>
              <span>Dashboard &amp; Queue</span>
            </router-link>
            <router-link to="/referrals" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">send</span>
              <span>Referrals</span>
            </router-link>
          </template>

          <!-- ============ AI ASSISTANT ============ -->
          <template v-else-if="role === 'ai-assistant'">
            <router-link to="/dashboard" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">dashboard</span>
              <span>Dashboard &amp; Queue</span>
            </router-link>
            <router-link to="/ai-assistant" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">smart_toy</span>
              <span>Clinical AI Assistant</span>
            </router-link>
          </template>

          <!-- ============ BREAK-GLASS ============ -->
          <template v-else-if="role === 'break-glass'">
            <router-link to="/dashboard" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">dashboard</span>
              <span>ER Queue</span>
            </router-link>
            <router-link to="/break-glass" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-light-secondary-container text-light-on-secondary-container">
              <span class="material-symbols-outlined text-title-md">emergency</span>
              <span>Break-Glass Access</span>
            </router-link>
          </template>

          <!-- ============ SICK LEAVE ============ -->
          <template v-else-if="role === 'sick-leave'">
            <router-link to="/encounters" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">clinical_notes</span>
              <span>Encounters</span>
            </router-link>
            <router-link to="/sick-leave" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">description</span>
              <span>Sick-Leave Certs</span>
            </router-link>
          </template>

          <!-- ============ APPOINTMENTS ============ -->
          <template v-else-if="role === 'appointments'">
            <router-link to="/appointments" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">event</span>
              <span>Appointments</span>
            </router-link>
            <router-link to="/dashboard" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">dashboard</span>
              <span>Dashboard &amp; Queue</span>
            </router-link>
          </template>

          <!-- ============ CLINICIAN (DEFAULT) ============ -->
          <template v-else>
            <router-link to="/dashboard" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">dashboard</span>
              <span>Dashboard &amp; Queue</span>
            </router-link>
            <router-link to="/registration" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">person_add</span>
              <span>Registration</span>
            </router-link>
            <router-link to="/visit-queue" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">confirmation_number</span>
              <span>Visit &amp; Queue</span>
            </router-link>
            <router-link to="/search" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">search</span>
              <span>Patient Search</span>
            </router-link>
            <router-link to="/encounters" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">clinical_notes</span>
              <span>Encounters</span>
            </router-link>
            <router-link to="/diagnostics" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">biotech</span>
              <span>Lab &amp; Radiology</span>
            </router-link>
            <router-link to="/referrals" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">send</span>
              <span>Referrals</span>
            </router-link>
            <router-link to="/ai-assistant" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">smart_toy</span>
              <span>Clinical AI Assistant</span>
            </router-link>
            <router-link to="/sick-leave" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">description</span>
              <span>Sick-Leave Certs</span>
            </router-link>
            <router-link to="/admin" class="flex items-center gap-3 px-3 py-2 rounded text-light-on-surface-variant hover:bg-light-surface-container-low font-label text-label-md" active-class="bg-info-container text-on-info-container">
              <span class="material-symbols-outlined text-title-md">admin_panel_settings</span>
              <span>Facility &amp; Audit</span>
            </router-link>
          </template>
        </nav>
      </div>

      <div class="p-4 border-t border-light-outline-variant flex flex-col gap-3">
        <button v-if="role === 'clinician'" type="button" @click="$router.push('/break-glass')" class="w-full inline-flex items-center justify-center gap-2 px-3 py-2 rounded bg-light-secondary text-light-on-secondary font-label text-label-md hover:bg-light-error transition-colors">
          <span class="material-symbols-outlined text-title-md">emergency</span>
          <span>Break-Glass Access</span>
        </button>
        
        <div class="px-2">
          <span v-if="role === 'triage'" class="font-label text-label-sm text-light-on-surface block">Sr. Almaz Tadesse</span>
          <span v-else-if="role === 'card-room'" class="font-label text-label-sm text-light-on-surface block">Meron Tadesse</span>
          <span v-else-if="role === 'qr-lookup'" class="font-label text-label-sm text-light-on-surface block">Protected Server Lookup</span>
          <span v-else-if="role === 'diagnostics'" class="font-label text-label-sm text-light-on-surface block">Hana Girma</span>
          <span v-else-if="role === 'radiology'" class="font-label text-label-sm text-light-on-surface block">Dr. Kidist Bekele</span>
          <span v-else-if="role === 'ai-assistant'" class="font-label text-label-sm text-light-on-surface block">Dr. Dawit Mekonnen</span>
          <span v-else-if="role === 'break-glass'" class="font-label text-label-sm text-light-on-surface block">Dr. Solomon Hailu</span>
          <span v-else-if="role === 'sick-leave'" class="font-label text-label-sm text-light-on-surface block">Dr. Dawit Mekonnen</span>
          <span v-else-if="role === 'appointments'" class="font-label text-label-sm text-light-on-surface block">Felege Hiwot Hospital</span>
          <span v-else-if="role === 'super-admin'" class="font-label text-label-sm text-light-on-surface block">Platform Owner</span>
          <span v-else-if="role === 'facility-admin'" class="font-label text-label-sm text-light-on-surface block">Amanuel Worku</span>
          <span v-else-if="role === 'system-admin'" class="font-label text-label-sm text-light-on-surface block">System Admin</span>
          <span v-else class="font-label text-label-sm text-light-on-surface block">Dr. Dawit Mekonnen</span>
          
          <span v-if="role === 'triage'" class="font-body text-body-sm text-light-on-surface-variant">Triage Nurse · Felege Hiwot</span>
          <span v-else-if="role === 'card-room'" class="font-body text-body-sm text-light-on-surface-variant">Card Room Staff · Demographics Only</span>
          <span v-else-if="role === 'qr-lookup'" class="font-body text-body-sm text-light-on-surface-variant">Protected Lookup</span>
          <span v-else-if="role === 'diagnostics'" class="font-body text-body-sm text-light-on-surface-variant">Lab Technician · Assigned Scope</span>
          <span v-else-if="role === 'radiology'" class="font-body text-body-sm text-light-on-surface-variant">Radiologist · Assigned Scope</span>
          <span v-else-if="role === 'ai-assistant'" class="font-body text-body-sm text-light-on-surface-variant">OPD Consultation Portal</span>
          <span v-else-if="role === 'break-glass'" class="font-body text-body-sm text-light-on-surface-variant">Emergency Dept · Felege Hiwot</span>
          <span v-else-if="role === 'sick-leave'" class="font-body text-body-sm text-light-on-surface-variant">Felege Hiwot Hospital</span>
          <span v-else-if="role === 'appointments'" class="font-body text-body-sm text-light-on-surface-variant">Timezone: Africa/Addis_Ababa</span>
          <span v-else-if="role === 'super-admin'" class="font-body text-body-sm text-light-on-surface-variant">MFA Active · No Clinical PHI</span>
          <span v-else-if="role === 'facility-admin'" class="font-body text-body-sm text-light-on-surface-variant">Facility Admin · Felege Hiwot</span>
          <span v-else-if="role === 'system-admin'" class="font-body text-body-sm text-light-on-surface-variant">No Clinical PHI Access</span>
          <span v-else class="font-body text-body-sm text-light-on-surface-variant">Internal Medicine · Room 104</span>
        </div>
      </div>
    </aside>

    <div class="flex-1 flex flex-col min-w-0">
      <slot />
    </div>
  </div>
</template>

<script setup>
defineProps({
  role: {
    type: String,
    default: 'clinician',
    validator: (value) => ['clinician', 'card-room', 'triage', 'qr-lookup', 'diagnostics', 'radiology', 'referrals', 'ai-assistant', 'break-glass', 'sick-leave', 'appointments', 'super-admin', 'facility-admin', 'system-admin'].includes(value)
  }
});
</script>