module Api
  class InvitesController < ApplicationController
    skip_before_action :verify_authenticity_token

    def index
      @invites = Invite.order(created_at: :desc).includes(:guests, :host)

      @invites.each { |invite| invite.check_status }

      render json: @invites.as_json(
        include: {
          guests: { only: [ :id, :name, :email, :status ] },
          host: { only: [ :name, :email ] }
        }
      )
    end

    def show
      @invite = Invite.find_by!(token: params[:token])
      if @invite
        @invite.check_status

        render json: @invite.as_json(
          include: { guests: { only: [ :id, :name, :email, :status ] } }
        ).merge(
          host_name: @invite.host.name,
          host_email: @invite.host.email
        )
      else
        render json: { error: "Invite not found" }, status: 404
      end
    end

    def create
      @host = Host.new(invite_params[:host])
      @host.save!
      @invite = Invite.new(invite_params.except(:host, :guests))
      @invite.host = @host

      if @invite.save
        @host.invites << @invite
        render json: @invite, status: :created
      else
        render json: { errors: @invite.errors.full_messages }, status: :unprocessable_entity
      end
    end

    def update
      @invite = Invite.find_by!(token: params[:token])

      if invite_params[:guest].include?(:id)
        @guest = Guest.find(invite_params[:guest][:id])
        @guest.update!(invite_params[:guest])
      else
        @guest = Guest.new(invite_params[:guest])
        @guest.invite = @invite
        @guest.save!
        @invite.guests << @guest
      end

      render json: @guest, status: :ok
    end

    private

    def invite_params
      params.require(:invite).permit(
        :title, :details, :start_date, :end_date, :location_name, :location_address, :theme,
        host: [ :name, :email ],
        guest: [ :id, :name, :email, :status ]
      )
    end
  end
end
