class CreateMembers < ActiveRecord::Migration[8.1]
  def change
    create_table :members do |t|
      t.string :name, null: false
      t.text :bio
      t.string :slug, null: false
      t.string :website
      t.string :github
      t.string :x
      t.string :linkedin
      t.string :instagram
      t.string :youtube
      t.string :email

      t.timestamps
    end
    add_index :members, :slug, unique: true
  end
end
