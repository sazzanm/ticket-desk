class CreateTicketComments < ActiveRecord::Migration[7.1]
  def change
    create_table :ticket_comments do |t|
      t.text :body
      t.string :author
      t.references :ticket, null: false, foreign_key: true

      t.timestamps
    end
  end
end
