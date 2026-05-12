# Seed data for TicketDesk
puts "🌱 Seeding TicketDesk..."

tickets_data = [
  {
    title: "Login page returns 500 error on mobile devices",
    description: "Users on iOS Safari and Android Chrome are getting a 500 Internal Server Error when trying to log in. The issue started after the last deployment on Friday. Desktop browsers work fine.\n\nSteps to reproduce:\n1. Open the app on mobile\n2. Enter valid credentials\n3. Click 'Sign In'\n4. 500 error appears",
    status: "open",
    priority: "critical",
    category: "Bug",
    reporter_email: "qa@company.com",
    assigned_to: "Michel V."
  },
  {
    title: "Add dark mode toggle to user settings",
    description: "Multiple users have requested a dark mode option. We should add a toggle in the user settings page that saves the preference to the database and applies it globally via CSS variables.",
    status: "in_progress",
    priority: "medium",
    category: "Feature Request",
    reporter_email: "product@company.com",
    assigned_to: "Carlos R."
  },
  {
    title: "Database backup script failing on weekends",
    description: "The automated PostgreSQL backup cron job is failing every Saturday and Sunday. The logs show a permission denied error on the backup directory. The backup runs fine on weekdays.",
    status: "open",
    priority: "high",
    category: "Infrastructure",
    reporter_email: "devops@company.com",
    assigned_to: ""
  },
  {
    title: "SSL certificate expiring in 15 days",
    description: "The wildcard SSL certificate for *.company.com expires on May 25th. We need to renew it before expiration to avoid service disruption.",
    status: "open",
    priority: "high",
    category: "Security",
    reporter_email: "security@company.com",
    assigned_to: "Michel V."
  },
  {
    title: "API response time exceeding 2 seconds on /api/reports",
    description: "The reports endpoint is taking over 2 seconds to respond when querying large datasets (>10k records). We need to add pagination and optimize the SQL query with proper indexes.",
    status: "in_progress",
    priority: "high",
    category: "Performance",
    reporter_email: "backend@company.com",
    assigned_to: "Michel V."
  },
  {
    title: "Update API documentation for v2 endpoints",
    description: "The Swagger documentation is outdated. Several v2 endpoints are missing and the authentication section needs to be rewritten to reflect the new JWT flow.",
    status: "resolved",
    priority: "medium",
    category: "Documentation",
    reporter_email: "docs@company.com",
    assigned_to: "Ana P."
  },
  {
    title: "Button alignment broken in checkout page",
    description: "The 'Proceed to Payment' button overlaps with the order summary on screens smaller than 768px. Needs a responsive fix.",
    status: "resolved",
    priority: "low",
    category: "UI/UX",
    reporter_email: "design@company.com",
    assigned_to: "Carlos R."
  },
  {
    title: "Implement rate limiting on public API",
    description: "We need to add rate limiting (100 requests per minute per IP) to our public-facing API to prevent abuse. Consider using Rack::Attack gem.",
    status: "open",
    priority: "medium",
    category: "Security",
    reporter_email: "security@company.com",
    assigned_to: ""
  }
]

tickets_data.each do |data|
  ticket = Ticket.create!(data)
  puts "  ✅ Created Ticket ##{ticket.id}: #{ticket.title}"
end

# Add some comments
t1 = Ticket.first
t1.ticket_comments.create!(author: "Carlos R.", body: "I can reproduce this on iPhone 14 with Safari 17. The error log shows a nil pointer exception in the session controller.")
t1.ticket_comments.create!(author: "Michel V.", body: "Found the root cause: the mobile user-agent triggers a different auth flow that wasn't updated in the last migration. Working on a fix now.")

t5 = Ticket.find(5)
t5.ticket_comments.create!(author: "Michel V.", body: "Added a composite index on (user_id, created_at) and the response time dropped to 340ms. Still need to add pagination.")

puts "\n🎉 Seeding complete! Created #{Ticket.count} tickets and #{TicketComment.count} comments."
