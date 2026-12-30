class GraphController < ActionController::Base
  def show
    @game = Game.find(params.expect(:id))
    @paragraphs = Paragraph.where(game_id: @game.id)
    @directions = Direction.where(game_id: @game.id)
  end
end
