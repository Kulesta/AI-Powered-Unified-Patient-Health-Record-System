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

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    { path: '/', redirect: '/login' },
    { path: '/login', name: 'login', component: LoginView },
    { path: '/dashboard', name: 'dashboard', component: DashboardView },
    { path: '/registration', name: 'registration', component: RegistrationView },
    { path: '/visit-queue', name: 'visit-queue', component: VisitQueueView },
    { path: '/triage', name: 'triage', component: TriageView },
    { path: '/qr-lookup', name: 'qr-lookup', component: QrLookupView },
    { path: '/search', name: 'search', component: PatientSearchView },
    { path: '/encounters', name: 'encounters', component: EncounterView },
    { path: '/diagnostics', name: 'diagnostics', component: DiagnosticsView },
    { path: '/radiology', name: 'radiology', component: RadiologyView },
    { path: '/referrals', name: 'referrals', component: ReferralsView },
    { path: '/ai-assistant', name: 'ai-assistant', component: AIAssistantView },
    { path: '/break-glass', name: 'break-glass', component: BreakGlassView },
    { path: '/sick-leave', name: 'sick-leave', component: SickLeaveView },
    { path: '/appointments', name: 'appointments', component: AppointmentsView },
    { path: '/platform-onboarding', name: 'platform-onboarding', component: PlatformOnboardingView },
    { path: '/admin', name: 'admin', component: AdminView },
    { path: '/system-admin', name: 'system-admin', component: SystemAdminView },
    { path: '/global-settings', name: 'global-settings', component: GlobalSettingsView },
    { path: '/audit-log', name: 'audit-log', component: AuditLogView }
  ]
})

export default router