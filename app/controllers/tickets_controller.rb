class TicketsController < ApplicationController
  before_action :set_ticket, only: %i[show edit update destroy change_status]

  # GET /tickets
  def index
    @tickets = Ticket.all
    @tickets = @tickets.by_status(params[:status]) if params[:status].present?
    @tickets = @tickets.by_priority(params[:priority]) if params[:priority].present?
    @tickets = @tickets.search(params[:q]) if params[:q].present?
    @tickets = @tickets.order(created_at: :desc)
  end

  # GET /tickets/1
  def show
    @comment = TicketComment.new
    @comments = @ticket.ticket_comments.order(created_at: :desc)
  end

  # GET /tickets/new
  def new
    @ticket = Ticket.new
  end

  # GET /tickets/1/edit
  def edit
  end

  # POST /tickets
  def create
    @ticket = Ticket.new(ticket_params)

    if @ticket.save
      redirect_to @ticket, notice: "Ticket ##{@ticket.id} was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /tickets/1
  def update
    if @ticket.update(ticket_params)
      redirect_to @ticket, notice: "Ticket ##{@ticket.id} was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /tickets/1
  def destroy
    @ticket.destroy!
    redirect_to tickets_url, notice: "Ticket was successfully deleted."
  end

  # PATCH /tickets/1/change_status
  def change_status
    new_status = params[:status]
    if %w[open in_progress resolved closed].include?(new_status)
      @ticket.update!(status: new_status)
      redirect_to @ticket, notice: "Status changed to #{new_status.humanize}."
    else
      redirect_to @ticket, alert: "Invalid status."
    end
  end

  private

  def set_ticket
    @ticket = Ticket.find(params[:id])
  end

  def ticket_params
    params.require(:ticket).permit(:title, :description, :status, :priority, :category, :assigned_to, :reporter_email, :due_date)
  end
end
