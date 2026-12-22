class Game < ApplicationRecord
  belongs_to :first_paragraph, class_name:"Paragraph"
end
