<template>
  <AppLayout role="super-admin">
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex items-center justify-between">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Super Admin Facility Onboarding &amp; Provisioning</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Onboard participating health facilities and provision initial Facility Admins.
        </p>
      </div>
      <span class="px-3 py-1 rounded-full bg-light-surface-container text-light-on-surface font-label text-label-sm">No Clinical PHI Access</span>
    </header>

    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      
      <!-- Left: Onboarding Form -->
      <section class="lg:col-span-6 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <h2 class="font-headline text-title-lg text-light-on-surface">Onboard New Participating Facility</h2>
        
        <label class="flex flex-col gap-1">
          <span class="font-label text-label-md">Facility Name *</span>
          <input v-model="newFacility.name" type="text" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
        </label>

        <div class="grid grid-cols-3 gap-3">
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md">Type</span>
            <select v-model="newFacility.type" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
              <option value="HOSPITAL">HOSPITAL</option>
              <option value="HEALTH_CENTER">HEALTH_CENTER</option>
              <option value="CLINIC">CLINIC</option>
            </select>
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md">Region</span>
            <input v-model="newFacility.region" type="text" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
          <label class="flex flex-col gap-1">
            <span class="font-label text-label-md">City</span>
            <input v-model="newFacility.city" type="text" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </label>
        </div>

        <div class="pt-3 border-t border-light-outline-variant flex flex-col gap-3">
          <h3 class="font-headline text-title-md text-light-on-surface">Initial Facility Admin Provisioning</h3>
          <div class="grid grid-cols-2 gap-3">
            <input v-model="newFacility.adminName" type="text" placeholder="Admin Name" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
            <input v-model="newFacility.adminPhone" type="tel" placeholder="Admin Phone" class="px-3 py-2 rounded border border-light-outline-variant font-mono text-mono-md focus:border-light-primary focus:ring-1 focus:ring-light-primary">
          </div>
          <button @click="onboardFacility" type="button" :disabled="isSubmitting" class="px-4 py-2.5 rounded bg-light-primary text-light-on-primary font-label text-label-md self-end hover:bg-light-primary-container disabled:opacity-50">
            {{ isSubmitting ? 'Registering...' : 'Register Facility & Provision Admin' }}
          </button>
        </div>
      </section>

      <!-- Right: Facility List with Status Management -->
      <section class="lg:col-span-6 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <h2 class="font-headline text-title-lg text-light-on-surface">
          Participating Facilities ({{ activeCount }} Active)
        </h2>
        
        <div class="divide-y divide-light-outline-variant border border-light-outline-variant rounded">
          <div v-for="fac in facilities" :key="fac.id" class="p-3.5 flex items-center justify-between gap-3">
            <div>
              <span class="font-label text-label-md block">{{ fac.name }}</span>
              <span class="font-body text-body-sm text-light-on-surface-variant">{{ fac.type }} · {{ fac.city }} · Admin: {{ fac.adminName }}</span>
            </div>
            <div class="flex items-center gap-2 shrink-0">
              <span :class="['px-2 py-0.5 rounded-full font-label text-label-sm', statusClass(fac.status)]">
                {{ fac.status }}
              </span>
              <button @click="toggleFacilityStatus(fac)" type="button"
                :class="['px-2.5 py-1 rounded font-label text-label-sm transition-colors',
                  fac.status === 'ACTIVE' ? 'border border-light-outline-variant hover:bg-light-surface-container-low' :
                  fac.status === 'PENDING' ? 'bg-light-primary text-light-on-primary hover:bg-light-primary-container' :
                  'border border-light-primary text-light-primary hover:bg-info-container']">
                {{ fac.status === 'ACTIVE' ? 'Suspend' : fac.status === 'PENDING' ? 'Activate' : 'Reactivate' }}
              </button>
            </div>
          </div>
        </div>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { reactive, ref, computed } from 'vue';
import AppLayout from '@/layouts/AppLayout.vue';

const isSubmitting = ref(false);

const newFacility = reactive({
  name: 'Bahir Dar University Poly Campus Clinic',
  type: 'CLINIC',
  region: 'Amhara',
  city: 'Bahir Dar',
  adminName: 'Abiyot Tesfaye',
  adminPhone: '0918001122'
});

const facilities = ref([
  { id: 1, name: 'Felege Hiwot Comprehensive Specialized Hospital', type: 'HOSPITAL', city: 'Bahir Dar', adminName: 'A. Worku', status: 'ACTIVE' },
  { id: 2, name: 'Tibebe Ghion Specialized Hospital', type: 'HOSPITAL', city: 'Bahir Dar', adminName: 'M. Hailu', status: 'ACTIVE' },
  { id: 3, name: 'Bahir Dar University Poly Campus Clinic', type: 'CLINIC', city: 'Bahir Dar', adminName: 'A. Tesfaye', status: 'PENDING' },
  { id: 4, name: 'Siko Tena Tabiya Health Center', type: 'HEALTH_CENTER', city: 'Bahir Dar', adminName: 'T. Alemu', status: 'SUSPENDED' },
]);

const activeCount = computed(() => facilities.value.filter(f => f.status === 'ACTIVE').length);

const statusClass = (status) => {
  if (status === 'ACTIVE') return 'bg-success-container text-on-success-container';
  if (status === 'PENDING') return 'bg-warning-container text-on-warning-container';
  if (status === 'SUSPENDED') return 'bg-light-error-container text-light-on-error-container';
  return 'bg-light-surface-container text-light-on-surface-variant';
};

const toggleFacilityStatus = (fac) => {
  if (fac.status === 'ACTIVE') {
    if (confirm(`Suspend ${fac.name}? All staff at this facility will lose access until reactivated.`)) {
      fac.status = 'SUSPENDED';
    }
  } else {
    fac.status = 'ACTIVE';
  }
};

const onboardFacility = async () => {
  if (!newFacility.name || !newFacility.adminName) {
    alert('Please fill in the facility name and admin name.');
    return;
  }

  isSubmitting.value = true;
  await new Promise(r => setTimeout(r, 1000));

  facilities.value.push({
    id: facilities.value.length + 1,
    name: newFacility.name,
    type: newFacility.type,
    city: newFacility.city,
    adminName: newFacility.adminName,
    status: 'PENDING'
  });

  alert(`Facility "${newFacility.name}" registered.\nInitial Facility Admin provisioned: ${newFacility.adminName} (${newFacility.adminPhone})\n\nStatus: PENDING — Activate to allow staff access.`);

  newFacility.name = '';
  newFacility.adminName = '';
  newFacility.adminPhone = '';
  isSubmitting.value = false;
};
</script>