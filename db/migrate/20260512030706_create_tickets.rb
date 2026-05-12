class CreateTickets < ActiveRecord::Migration[7.1]
  def change
    create_table :tickets do |t|
      t.string :title
      t.text :description
      t.string :status
      t.string :priority
      t.string :category
      t.string :assigned_to
      t.string :reporter_email
      t.datetime :due_date

      t.timestamps
    end
  end
end
