class CreateParagraphs < ActiveRecord::Migration[8.1]
  def change
    create_table :paragraphs do |t|
      t.string :content

      t.timestamps
    end
  end
end
