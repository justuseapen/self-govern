class Comment < ApplicationRecord
  validates :text, presence: true

  belongs_to :prompt, inverse_of: :comments
  belongs_to :user, inverse_of: :comments
end
