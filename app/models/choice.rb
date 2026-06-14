class Choice < ApplicationRecord
  acts_as_votable

  validates :text, presence: true

  belongs_to :prompt, inverse_of: :choices
  belongs_to :user, inverse_of: :choices

  def vote_count
    self.votes.size
  end
end
