import { defineStore } from 'pinia'

export const useInviteStore = defineStore('inviteStore', {
  state: () => ({
    invites: [],
    currentUserInvites: {
      all: [],
      asHost: [],
      asGuest: []
    }
  }),
  getters: {
    getInvites: (state) => {
      return state.invites;
    },
    findInviteByToken: (state) => {
      return (token) => state.invites.find(invite => invite.token === token);
    },
    getGuestsByToken: (state) => {
      return (token) => {
        const invite = state.invites.find(invite => invite.token === token);
        return invite ? invite.guests : [];
      };
    },
    getCurrentUserAllInvites: (state) => {
      return state.currentUserInvites.all;
    },
    getCurrentUserInvitesAsHost: (state) => {
      return state.currentUserInvites.asHost;
    },
    getCurrentUserInvitesAsGuest: (state) => {
      return state.currentUserInvites.asGuest;
    },
  },
  actions: {
    async fetchInvites() {
      try {
        const response = await fetch('/api/invites');
        if (!response.ok) {
          throw new Error('Failed to fetch invites');
        }
        const data = await response.json();
        this.invites = data;
        this.getCurrentUserInvitesPerTokens();
      } catch (error) {
        console.error('Error fetching invites:', error);
      }
    },
    addInvite(newInvite) {
      // this.invites.push(newInvite);
      this.invites = [...this.invites, newInvite];
    },
    addNewGuestToInvite(token, guest) {
      const invite = this.findInviteByToken(token);
      if (invite) {
        if (!invite.guests) {
          invite.guests = [];
        }

        invite.guests.push(guest);
        // invite.guests = [...invite.guests, guest];

        // console.log('Updated invite:', invite);
      } else {
        console.log('Invite not found for token:', token);
      }
    },
    getCurrentUserInvitesPerTokens() {
      Object.keys(localStorage).forEach(key => {
        if (key.startsWith('invito_')) {
          if (key.endsWith('_host_id')) {
            const token = key.split('_')[1];
            const invite = this.findInviteByToken(token);
            if (invite) {
              this.currentUserInvites.all.push(invite);
              this.currentUserInvites.asHost.push(invite);
            }
          } else if (key.endsWith('_guest_id')) {
            const token = key.split('_')[1];
            const invite = this.findInviteByToken(token);
            if (invite) {
              this.currentUserInvites.all.push(invite);
              this.currentUserInvites.asGuest.push(invite);
            }
          }
        }
      }
      );
    }
  }
});
