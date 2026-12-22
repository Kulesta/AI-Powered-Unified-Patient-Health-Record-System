import { createRouter, createWebHistory } from 'vue-router'
import LoginView from '../views/LoginView.vue'
import DashboardView from '../views/DashboardView.vue'
import RegistrationView from '../views/RegistrationView.vue'
import VisitQueueView from '../views/VisitQueueView.vue'
import TriageView from '../views/TriageView.vue'
import QrLookupView from '../views/QrLookupView.vue'
import PatientSearchView from '../views/PatientSearchView.vue'
import EncounterView from '../views/EncounterView.vue'
import DiagnosticsView from '../views/DiagnosticsView.vue'
import RadiologyView from '../views/RadiologyView.vue'
import ReferralsView from '../views/ReferralsView.vue'
import AIAssistantView from '../views/AIAssistantView.vue'
import BreakGlassView from '../views/BreakGlassView.vue'
import SickLeaveView from '../views/SickLeaveView.vue'
import AppointmentsView from '../views/AppointmentsView.vue'
import PlatformOnboardingView from '../views/PlatformOnboardingView.vue'
import AdminView from '../views/AdminView.vue'
import SystemAdminView from '../views/SystemAdminView.vue'
import GlobalSettingsView from '../views/GlobalSettingsView.vue'
import AuditLogView from '../views/AuditLogView.vue'
import ProfileView from '../views/ProfileView.vue'
import AppLayout from '../layouts/AppLayout.vue'
import { useAuthStore } from '@/stores/auth'

/**
 * Maps a backend role (auth.userRole) to the role key AppLayout expects.
 * Defaults to 'clinician' for any unmapped role — the layout's default nav.
 */
const ROLE_TO_LAYOUT = {
  SUPER_ADMIN: 'super-admin',
  FACILITY_ADMIN: 'facility-admin',
  SYSTEM_ADMIN: 'system-admin',
  DOCTOR: 'clinician',
  NURSE: 'clinician',
  MIDWIFE: 'clinician',
  HEALTH_OFFICER: 'clinician',
  CARD_ROOM_STAFF: 'card-room',
  TRIAGE_NURSE: 'triage',
  QR_LOOKUP_STAFF: 'qr-lookup',
  LAB_TECH: 'diagnostics',
  RADIOLOGY_TECH: 'radiology',
  REFERRAL_COORDINATOR: 'referrals',
  AI_ASSISTANT_USER: 'ai-assistant',
  ER_ACCESS: 'break-glass',
  SICK_LEAVE_APPROVER: 'sick-leave',
  APPOINTMENT_STAFF: 'appointments',
}

const routes = [
  { path: '/login', name: 'login', component: LoginView, meta: { public: true } },

  // Everything below renders inside AppLayout.
  {
    path: '/',
    component: AppLayout,
    props: (route) => ({
      role: route.meta.layoutRole || 'clinician',
    }),
    children: [
      { path: '', redirect: '/dashboard' },

      // Clinician / general
      { path: 'dashboard', name: 'dashboard', component: DashboardView },
      { path: 'registration', name: 'registration', component: RegistrationView },
      { path: 'visit-queue', name: 'visit-queue', component: VisitQueueView },
      { path: 'search', name: 'search', component: PatientSearchView },
      { path: 'encounters', name: 'encounters', component: EncounterView },
      { path: 'diagnostics', name: 'diagnostics', component: DiagnosticsView },
      { path: 'referrals', name: 'referrals', component: ReferralsView },
      { path: 'ai-assistant', name: 'ai-assistant', component: AIAssistantView },
      { path: 'sick-leave', name: 'sick-leave', component: SickLeaveView },

      // Specialized
      { path: 'triage', name: 'triage', component: TriageView, meta: { layoutRole: 'triage' } },
      { path: 'qr-lookup', name: 'qr-lookup', component: QrLookupView, meta: { layoutRole: 'qr-lookup' } },
      { path: 'radiology', name: 'radiology', component: RadiologyView, meta: { layoutRole: 'radiology' } },
      { path: 'break-glass', name: 'break-glass', component: BreakGlassView, meta: { layoutRole: 'break-glass' } },
      { path: 'appointments', name: 'appointments', component: AppointmentsView, meta: { layoutRole: 'appointments' } },

      // Admin
      { path: 'admin', name: 'admin', component: AdminView, meta: { layoutRole: 'facility-admin' } },
      { path: 'platform-onboarding', name: 'platform-onboarding', component: PlatformOnboardingView, meta: { layoutRole: 'super-admin' } },
      { path: 'global-settings', name: 'global-settings', component: GlobalSettingsView, meta: { layoutRole: 'super-admin' } },
      { path: 'audit-log', name: 'audit-log', component: AuditLogView, meta: { layoutRole: 'super-admin' } },
      { path: 'system-admin', name: 'system-admin', component: SystemAdminView, meta: { layoutRole: 'system-admin' } },

      // Profile — one route, role-adaptive view
      { path: 'profile', name: 'profile', component: ProfileView },
    ],
  },

  // Fallback
  { path: '/:pathMatch(.*)*', redirect: '/dashboard' },
]

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes,
})

router.beforeEach(async (to) => {
  const auth = useAuthStore()

  // Public routes (login) bypass the auth check.
  if (to.meta.public || to.name === 'login') {
    return true
  }

  // Unauthenticated → login
  if (!auth.isAuthenticated) {
    return { name: 'login' }
  }

  // Ensure auth context (user, permissions, facilities) is loaded once.
  if (!auth.contextLoaded) {
    await auth.loadContext()
  }

  // Resolve the role for the layout. If the route sets a specific layoutRole,
  // keep it; otherwise use the mapping from the current auth role.
  const computedLayoutRole = ROLE_TO_LAYOUT[auth.userRole] || 'clinician'
  to.meta.layoutRole = to.meta.layoutRole || computedLayoutRole

  return true
})

export default router