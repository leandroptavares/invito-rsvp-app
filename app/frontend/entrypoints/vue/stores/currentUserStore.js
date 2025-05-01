import { defineStore } from 'pinia';
import { useInviteStore } from './inviteStore';

export const useCurrentUserStore = defineStore('currentUserStore', {
  state: () => ({
    currentUser: {
      isHost: false,
      isGuest: false,
      status: null,
    }
  }),
  getters: {
    getCurrentUser: (state) => {
      return state.currentUser;
    },
    isHost: (state) => {
      return state.currentUser.isHost;
    },
    isGuest: (state) => {
      return state.currentUser.isGuest;
    },
    getStatus: (state) => {
      return state.currentUser.status;
    },
  },
  actions: {
    checkCurrentUser(route) {
      const inviteStore = useInviteStore();

      const hostUser = localStorage.getItem(`invito_${route.params.token}_host_id`);
      const guestUser = localStorage.getItem(`invito_${route.params.token}_guest_id`);
      const invite = inviteStore.findInviteByToken(route.params.token);

      if (hostUser && Number(hostUser) === invite.host_id) {
        this.currentUser.isHost = true;
      } else {
        this.currentUser.isHost = false;
      }

      if (guestUser) {
        this.currentUser.isGuest = true;
        this.setCurrentUserStatus(guestUser, invite);
      } else {
        this.currentUser.isGuest = false;
      }
    },

    setCurrentUserStatus(guestUserId, invite) {
      const guest = invite?.guests.find(guest => guest.id === Number(guestUserId));
      this.currentUser.status = guest?.status || null;
    },
    setCurrentUserAsGuest() {
        this.currentUser.isGuest = true;
    },
    addGuestStatus(status) {
        this.currentUser.status = status;
    },
    resetCurrentUser() {
      this.currentUser = {
        isHost: false,
        isGuest: false,
        status: null,
      };
    }
  },
});
