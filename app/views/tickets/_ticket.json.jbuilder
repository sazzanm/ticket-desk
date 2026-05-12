json.extract! ticket, :id, :title, :description, :status, :priority, :category, :assigned_to, :reporter_email, :due_date, :created_at, :updated_at
json.url ticket_url(ticket, format: :json)
