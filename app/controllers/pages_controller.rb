class PagesController < ApplicationController
  def home
    @prompts = Prompt.where(archive: false, to_do: false)
  end

  def archives_index
    @prompts = Prompt.where(archive: true, to_do: false)
  end

  def to_do_index
    @prompts = Prompt.where(to_do: true, archive: false)
  end

  def analytics
    @count = User.where.not(confirmed_at: nil).count
  end
end
