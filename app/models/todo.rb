class Todo < ApplicationRecord
    belongs_to :user
    
    validates :todo, presence: true
    validates :due_date, presence: true
end
