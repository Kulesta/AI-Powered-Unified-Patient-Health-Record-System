<template>
  <AppLayout role="radiology">
    <!-- Top Context Header -->
    <header class="px-6 py-4 bg-light-surface-container-lowest border-b border-light-outline-variant flex flex-wrap items-center justify-between gap-4">
      <div>
        <h1 class="font-headline text-headline-md text-light-on-surface">Radiology Worklist &amp; Textual Report Entry</h1>
        <p class="font-body text-body-sm text-light-on-surface-variant">
          Modalities: X-Ray, Ultrasound, CT, and MRI. Textual diagnostic reports.
        </p>
      </div>
      <span class="px-3 py-1 rounded-full bg-warning-container text-on-warning-container font-label text-label-sm shrink-0">
        {{ pendingCount }} Pending Orders
      </span>
    </header>

    <main class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      
      <!-- Left: Worklist with Priority Filter -->
      <section class="lg:col-span-5 bg-light-surface-container-lowest border border-light-outline-variant rounded-md shadow-sm overflow-hidden">
        <div class="px-4 py-3 border-b border-light-outline-variant flex flex-wrap items-center justify-between gap-2">
          <span class="font-headline text-title-md">Assigned Orders</span>
          <div class="flex items-center gap-1.5">
            <button v-for="filter in ['All', 'STAT', 'URGENT', 'NORMAL']" :key="filter"
              @click="activeFilter = filter"
              :class="['px-2 py-0.5 rounded-full font-label text-label-sm transition-colors',
                activeFilter === filter ? 'bg-light-primary text-light-on-primary' : 'bg-light-surface-container text-light-on-surface-variant hover:bg-light-surface-container-high']">
              {{ filter }}
            </button>
          </div>
        </div>
        <div class="divide-y divide-light-outline-variant">
          <div v-for="order in filteredOrders" :key="order.id"
            :class="['p-4 flex items-center justify-between gap-2 cursor-pointer transition-colors', selectedOrder?.id === order.id ? 'bg-info-container/20' : 'hover:bg-light-surface-container-low']"
            @click="selectedOrder = order">
            <div>
              <span :class="['font-mono text-mono-sm block', selectedOrder?.id === order.id ? 'text-light-primary' : 'text-light-on-surface-variant']">
                #{{ order.code }} · {{ order.modality }}
              </span>
              <span class="font-body text-body-sm text-light-on-surface">{{ order.patientName }} · {{ order.bodyPart }}</span>
            </div>
            <span class="px-2 py-0.5 rounded font-label text-label-sm shrink-0" :class="priorityClass(order.priority)">
              {{ order.priority }}
            </span>
          </div>
          <div v-if="filteredOrders.length === 0" class="p-6 text-center font-body text-body-sm text-light-on-surface-variant">
            No orders match the "{{ activeFilter }}" filter.
          </div>
        </div>
      </section>

      <!-- Right: Report Editor -->
      <section class="lg:col-span-7 bg-light-surface-container-lowest border border-light-outline-variant rounded-md p-6 shadow-sm flex flex-col gap-4">
        <div class="flex flex-wrap items-center justify-between gap-2">
          <h2 class="font-headline text-title-lg text-light-on-surface">
            Report Editor (#{{ selectedOrder?.code || 'N/A' }})
          </h2>
          <span class="px-2.5 py-0.5 rounded-full bg-info-container text-on-info-container font-label text-label-sm shrink-0">IN_PROGRESS</span>
        </div>
        <label class="flex flex-col gap-1.5">
          <span class="font-label text-label-md">Textual Radiology Findings *</span>
          <textarea v-model="report.findings" rows="5" class="px-3 py-2 rounded border border-light-outline-variant font-body text-body-md focus:border-light-primary focus:ring-1 focus:ring-light-primary"></textarea>
        </label>
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-3 pt-2 border-t border-light-outline-variant">
          <span class="font-body text-body-sm text-light-on-surface-variant">Optional attachment: Signed S3 summary PDF</span>
          <button @click="publishReport" type="button" :disabled="isPublishing || !selectedOrder" class="px-4 py-2 rounded bg-light-primary text-light-on-primary font-label text-label-md shrink-0 hover:bg-light-primary-container disabled:opacity-50">
            {{ isPublishing ? 'Publishing...' : 'Publish Report' }}
          </button>
        </div>
      </section>
    </main>
  </AppLayout>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import AppLayout from '@/layouts/AppLayout.vue';

const router = useRouter();

const orders = ref([
  { id: 1, code: 'RAD-3015', modality: 'XRAY', patientName: 'Selamawit Tesfaye', bodyPart: 'Chest PA', priority: 'STAT' },
  { id: 2, code: 'RAD-3016', modality: 'ULTRASOUND', patientName: 'Bereket Alemu', bodyPart: 'Abdominal', priority: 'URGENT' },
  { id: 3, code: 'RAD-3017', modality: 'XRAY', patientName: 'Tigist Kebede', bodyPart: 'Knee AP/Lat', priority: 'NORMAL' },
]);

const activeFilter = ref('All');
const selectedOrder = ref(orders.value[0]);
const isPublishing = ref(false);

const report = reactive({
  findings: 'Right lower lobe patchy consolidation consistent with community-acquired pneumonia. No pleural effusion or pneumothorax. Heart size within normal limits.'
});

const filteredOrders = computed(() => {
  if (activeFilter.value === 'All') return orders.value;
  return orders.value.filter(o => o.priority === activeFilter.value);
});

const pendingCount = computed(() => orders.value.length);

const priorityClass = (priority) => {
  if (priority === 'STAT') return 'bg-light-secondary-container text-light-on-secondary-container';
  if (priority === 'URGENT') return 'bg-warning-container text-on-warning-container';
  return 'bg-light-surface-container text-light-on-surface-variant';
};

const publishReport = async () => {
  if (!selectedOrder.value) return;
  isPublishing.value = true;
  await new Promise(r => setTimeout(r, 1000));
  alert(`Radiology Report #${selectedOrder.value.code} published to the patient record.`);
  // Remove from worklist
  orders.value = orders.value.filter(o => o.id !== selectedOrder.value.id);
  selectedOrder.value = orders.value[0] || null;
  isPublishing.value = false;
  if (orders.value.length === 0) router.push('/dashboard');
};
</script>