import { defineStore } from 'pinia';
import api from '@/api/axios';

export const useQueueStore = defineStore('queue', {
  state: () => ({
    // These are the exact 4 patients from your HTML design
    tickets: [
      { 
        id: '1', 
        sequence_number: 'OPD-012', 
        patient_name: 'Selamawit Tesfaye', 
        patient_code: 'PAT-2026-001942', 
        demographics: '34F', 
        priority: 'URGENT', 
        vitals: 'BP 148/92 · Temp 38.4°C', 
        status: 'IN_SERVICE' 
      },
      { 
        id: '2', 
        sequence_number: 'OPD-013', 
        patient_name: 'Bereket Alemu', 
        patient_code: 'PAT-2026-004819', 
        demographics: '52M', 
        priority: 'EMERGENCY', 
        vitals: 'BP 165/104 · SpO2 91%', 
        status: 'CALLED' 
      },
      { 
        id: '3', 
        sequence_number: 'OPD-014', 
        patient_name: 'Tigist Kebede', 
        patient_code: 'PAT-2026-005103', 
        demographics: '28F', 
        priority: 'NORMAL', 
        vitals: 'BP 118/76 · Temp 36.8°C', 
        status: 'WAITING' 
      },
      { 
        id: '4', 
        sequence_number: 'OPD-015', 
        patient_name: 'Yohannes Girma', 
        patient_code: 'PAT-2026-003211', 
        demographics: '41M', 
        priority: 'NORMAL', 
        vitals: 'Direct OPD (No Triage)', 
        status: 'CREATED' 
      },
    ],
    isLoading: false,
  }),
  
  getters: {
    waitingCount: (state) => state.tickets.filter(t => t.status === 'WAITING').length,
    inServiceTicket: (state) => state.tickets.find(t => t.status === 'IN_SERVICE'),
    urgentCount: (state) => state.tickets.filter(t => t.priority === 'URGENT' && t.status !== 'IN_SERVICE').length,
  },

  actions: {
    async fetchQueue() {
      // When Laravel is ready, uncomment this:
      // this.isLoading = true;
      // const response = await api.get('/queue?room=104');
      // this.tickets = response.data;
      // this.isLoading = false;
      
      console.log("Queue loaded from local state.");
    },
    
    async advanceStatus(ticketId, newStatus) {
      const ticket = this.tickets.find(t => t.id === ticketId);
      if (ticket) {
        ticket.status = newStatus;
      }
      // When Laravel is ready:
      // await api.patch(`/queue/${ticketId}`, { status: newStatus });
    }
  }
});