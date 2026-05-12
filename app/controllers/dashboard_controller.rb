class DashboardController < ApplicationController
  def index
    @total_tickets = Ticket.count
    @open_tickets = Ticket.where(status: 'open').count
    @in_progress_tickets = Ticket.where(status: 'in_progress').count
    @resolved_tickets = Ticket.where(status: 'resolved').count
    @closed_tickets = Ticket.where(status: 'closed').count

    @critical_count = Ticket.where(priority: 'critical', status: ['open', 'in_progress']).count
    @high_count = Ticket.where(priority: 'high', status: ['open', 'in_progress']).count

    @recent_tickets = Ticket.order(created_at: :desc).limit(5)

    # Stats por categoría
    @category_stats = Ticket.group(:category).count
    @priority_stats = Ticket.group(:priority).count
  end
end
