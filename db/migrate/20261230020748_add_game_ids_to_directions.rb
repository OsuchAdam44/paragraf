class AddGameIdsToDirections < ActiveRecord::Migration[8.1]
  def change
    add_column :directions, :game_id, :integer
  end
end
