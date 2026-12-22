class CreateDirections < ActiveRecord::Migration[8.1]
  def change
    create_table :directions do |t|
      t.integer :previous_paragraph
      t.integer :next_paragraph
      t.text :content

      t.timestamps
    end
  end
end
