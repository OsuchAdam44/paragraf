class AddGameIdsToParagraphs < ActiveRecord::Migration[8.1]
  def change
    add_column :paragraphs, :game_id, :integer
  end
end
