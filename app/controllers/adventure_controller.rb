class AdventureController < ActionController::Base
    def start
        @start = 1
        @games = Game.pluck(:name)
    end

    def step
        # todo some of those are only for debugging
        @params = params
        @game_name = params[:adventure]
        @game = Game.find_by(name: params[:adventure])
        @paragraph = Paragraph.find(params.key?(:next_paragraph) ? params[:next_paragraph] : @game.first_paragraph_id)
        @directions = Direction.where("previous_paragraph = ?", @paragraph[:id])
    end
end
