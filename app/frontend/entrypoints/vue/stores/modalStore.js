import { defineStore } from 'pinia';

export const useModalStore = defineStore('modalStore', {
  state: () => ({
    modals: {
      shareInvite: { isOpen: false },
      addGuestToInvite: { isOpen: false },
      viewAllGuests: { isOpen: false },
      editInvite: { isOpen: false },
    },
  }),
  getters: {
    isAnyModalOpen: (state) => {
      return Object.values(state.modals).some(modal => modal.isOpen);
    },
  },
  actions: {
    openModal(modalName) {
      if (this.modals[modalName]) {
        this.modals[modalName].isOpen = true;
      }
    },
    closeAllModals() {
      for (const modalName in this.modals) {
        this.modals[modalName].isOpen = false;
      }
    }
  }
});
