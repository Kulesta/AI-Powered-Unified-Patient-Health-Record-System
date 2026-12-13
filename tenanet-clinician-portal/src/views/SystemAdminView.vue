<template>
  <AppLayout role="system-admin">
    <!-- Top Context Header -->
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex flex-wrap items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">System Admin: RBAC Matrix &amp; External Service Health</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Technical operations, module boundaries, and external interfaces. Clinical PHI is strictly inaccessible.
        </p>
      </div>
      <span class="px-3 py-1 rounded-full bg-success-container text-on-success-container font-label text-label-sm shrink-0">
        Module Boundaries OK
      </span>
    </header>

    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      
      <!-- Left: External Interfaces -->
      <section class="lg:col-span-6 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-3">
        <h2 class="font-headline text-title-lg text-light-on-surface">External Interfaces &amp; Worker Status</h2>
        
        <div class="p-3.5 rounded bg-light-surface-container-low flex items-center justify-between">
          <div>
            <span class="font-label text-label-md block">Ollama Embedding (nomic-embed-text · 768d)</span>
            <span class="font-body text-body-sm text-light-on-surface-variant">PostgreSQL 16 + pgvector</span>
          </div>
          <span class="px-2 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm shrink-0">HEALTHY</span>
        </div>

        <div class="p-3.5 rounded bg-light-surface-container-low flex items-center justify-between">
          <div>
            <span class="font-label text-label-md block">Laravel Queue Worker (rag priority)</span>
            <span class="font-body text-body-sm text-light-on-surface-variant">30s LLM timeout · PII masking active</span>
          </div>
          <span class="px-2 py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-sm shrink-0">ONLINE</span>
        </div>

        <div class="p-3.5 rounded bg-light-surface-container-low flex items-center justify-between">
          <div>
            <span class="font-label text-label-md block">SMS &amp; OTP Notification Gateway</span>
            <span class="font-body text-body-sm text-light-on-surface-variant">Reminder &amp; Staff OTP delivery</span>
          </div>
          <span class="px-2 py-0.5 rounded-full bg-warning-container text-on-warning-container font-label text-label-sm shrink-0">DEGRADED</span>
        </div>
      </section>

      <!-- Right: 9 System Roles + Role Boundary -->
      <section class="lg:col-span-6 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-3">
        <h2 class="font-headline text-title-lg text-light-on-surface">9 System Roles</h2>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Patient, Card Room Staff, Doctor, Lab Technician, Radiologist, Facility Admin, System Admin, Super Admin (proposed), Emergency Responder.
        </p>
        <div class="p-3.5 rounded bg-info-container text-on-info-container text-body-sm">
          Role assignment alone never grants clinical access; facility membership, purpose, and category are always evaluated.
        </div>
        <div class="p-3.5 rounded bg-warning-container text-on-warning-container text-body-sm">
          <strong>Role Boundary:</strong> System Admin manages technical health &amp; integrations; Super Admin manages facility onboarding &amp; global policy (may be unified per deployment).
        </div>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import AppLayout from '@/layouts/AppLayout.vue';
</script>