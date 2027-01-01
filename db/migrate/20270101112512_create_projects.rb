class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :name, null: false
      t.string :label
      t.text :description
      t.string :url
      t.boolean :featured, default: false, null: false

      t.timestamps
    end
  end
end
