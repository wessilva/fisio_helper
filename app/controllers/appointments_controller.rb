class AppointmentsController < ApplicationController
  before_action :set_appointment, only: %i[ show edit update destroy toggle_paid ]

  # GET /appointments or /appointments.json
  def index
    @appointments = Appointment.all
  end

  # GET /appointments/1 or /appointments/1.json
  def show
  end

  # GET /appointments/new
  def new
    @appointment = Appointment.new
    # Pré-seleciona o cliente se vier da página do cliente
    # DESAFIO: De onde vem esse params[:client_id]? Dica: olhe o link "Novo" na view show do cliente
    @appointment.client_id = params[:client_id] if params[:client_id].present?
  end

  # GET /appointments/1/edit
  def edit
  end

  # POST /appointments or /appointments.json
  def create
    @appointment = Appointment.new(appointment_params)

    respond_to do |format|
      if @appointment.save
        format.html { redirect_to @appointment, notice: "Atendimento registrado com sucesso!" }
        format.json { render :show, status: :created, location: @appointment }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @appointment.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /appointments/1 or /appointments/1.json
  def update
    respond_to do |format|
      if @appointment.update(appointment_params)
        format.html { redirect_to @appointment, notice: "Atendimento atualizado com sucesso!", status: :see_other }
        format.json { render :show, status: :ok, location: @appointment }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @appointment.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /appointments/1 or /appointments/1.json
  def destroy
    @appointment.destroy!

    respond_to do |format|
      format.html { redirect_to appointments_path, notice: "Atendimento removido com sucesso!", status: :see_other }
      format.json { head :no_content }
    end
  end

  # PATCH /appointments/1/toggle_paid
  # ============================================
  # CONCEITO: Actions customizadas + Turbo Frames
  # ============================================
  # Esta action alterna o status de pagamento.
  # Como usamos turbo_frame_tag na view, o Rails automaticamente
  # renderiza apenas o partial, atualizando só aquele item!
  #
  # DESAFIO: Por que usamos PATCH e não POST ou GET?
  # Dica: GET não deve modificar dados, POST é para criar, PATCH para atualizar parcialmente
  def toggle_paid
    @appointment.update(paid: !@appointment.paid)
    
    respond_to do |format|
      # Para requisições Turbo (AJAX), renderiza apenas o partial
      format.turbo_stream do
        render turbo_stream: turbo_stream.replace(
          helpers.dom_id(@appointment, :history),
          partial: "appointments/appointment_history_item",
          locals: { appointment: @appointment }
        )
      end
      # Fallback para requisições normais (sem JS)
      format.html { redirect_back fallback_location: @appointment.client }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_appointment
      @appointment = Appointment.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def appointment_params
      params.expect(appointment: [ :client_id, :appointment_date, :price, :paid ])
    end
end
