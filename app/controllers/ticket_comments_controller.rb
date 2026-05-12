class TicketCommentsController < ApplicationController
  before_action :set_ticket

  def create
    @comment = @ticket.ticket_comments.build(comment_params)

    if @comment.save
      redirect_to @ticket, notice: "Comment added successfully."
    else
      redirect_to @ticket, alert: "Could not add comment."
    end
  end

  def destroy
    @comment = @ticket.ticket_comments.find(params[:id])
    @comment.destroy
    redirect_to @ticket, notice: "Comment deleted."
  end

  private

  def set_ticket
    @ticket = Ticket.find(params[:ticket_id])
  end

  def comment_params
    params.require(:ticket_comment).permit(:body, :author)
  end
end
