class ChoicesController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]

  def index
    @choice = Choice.new
  end

  def vote
    @choice = Choice.find(params[:choice_id])
    @prompt = @choice.prompt
    vote = Vote.new(voter_type: "User", voter_id: current_user.id,
                    votable_type: "Choice", votable_id: @choice.id)
    vote.save
    @prompt.choices.each do |choice|
      if choice != @choice
        existing = Vote.where(voter_type: "User", voter_id: current_user.id,
                              votable_type: "Choice", votable_id: choice.id).first
        existing&.destroy
      end
    end
    redirect_to prompt_path(@choice.prompt)
  end

  def unvote
    @choice = Choice.find(params[:choice_id])
    Vote.where(voter_type: "User", voter_id: current_user.id,
               votable_type: "Choice", votable_id: @choice.id).first&.destroy
    redirect_to prompt_path(@choice.prompt)
  end

  def create
    @prompt = Prompt.find(params[:prompt_id])
    @choice = @prompt.choices.build(choice_params)
    @choice.user = current_user
    if @choice.save
      redirect_to prompt_path(@prompt), notice: 'Choice added!'
    else
      render template: "prompts/show", status: :unprocessable_entity
    end
  end

  private

  def choice_params
    params.require(:choice).permit(:text)
  end
end
