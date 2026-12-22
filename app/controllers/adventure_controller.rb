class AdventureController < ActionController::Base
    def start
        @start = 1
        @games = Game.pluck(:name)
    end

    def step
        # if no params[paragraph] get first one from game, if there is one - display that one
        # alternatively, just send first param from the start form, maybe

        # todo some of those are only for debugging
        @params = params
        @game_name = params["adventure"]
        @game = Game.find_by(name: params["adventure"])
        @paragraph = Paragraph.find(@game.first_paragraph_id)
        @directions = Direction.where("previous_paragraph = ?", @paragraph["id"])
    end
end
