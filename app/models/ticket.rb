class Ticket < ApplicationRecord
  has_many :ticket_comments, dependent: :destroy

  # Validaciones
  validates :title, presence: true, length: { minimum: 5, maximum: 200 }
  validates :description, presence: true
  validates :status, presence: true, inclusion: { in: %w[open in_progress resolved closed] }
  validates :priority, presence: true, inclusion: { in: %w[low medium high critical] }
  validates :category, presence: true
  validates :reporter_email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }

  # Valores por defecto
  after_initialize :set_defaults, if: :new_record?

  # Scopes útiles
  scope :open_tickets, -> { where(status: 'open') }
  scope :critical, -> { where(priority: 'critical') }
  scope :by_status, ->(status) { where(status: status) if status.present? }
  scope :by_priority, ->(priority) { where(priority: priority) if priority.present? }
  scope :search, ->(query) { where("title LIKE ? OR description LIKE ?", "%#{query}%", "%#{query}%") if query.present? }

  # Helpers
  def status_badge_class
    case status
    when 'open' then 'bg-primary'
    when 'in_progress' then 'bg-warning text-dark'
    when 'resolved' then 'bg-success'
    when 'closed' then 'bg-secondary'
    else 'bg-light'
    end
  end

  def priority_badge_class
    case priority
    when 'low' then 'bg-info text-dark'
    when 'medium' then 'bg-primary'
    when 'high' then 'bg-warning text-dark'
    when 'critical' then 'bg-danger'
    else 'bg-light'
    end
  end

  def time_since_created
    seconds = (Time.current - created_at).to_i
    if seconds < 3600
      "#{seconds / 60}m ago"
    elsif seconds < 86400
      "#{seconds / 3600}h ago"
    else
      "#{seconds / 86400}d ago"
    end
  end

  private

  def set_defaults
    self.status ||= 'open'
    self.priority ||= 'medium'
    self.category ||= 'General'
  end
end
