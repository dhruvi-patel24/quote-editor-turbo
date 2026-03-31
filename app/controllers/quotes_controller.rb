class QuotesController < ApplicationController

  before_action :set_quote, only: [:create, :edit, :update, :destroy]

  def index
    @quotes = Quote.all
  end

  def new
    @quote = Quote.new
  end

  def create
    if @quote.save
      redirect_to root_path, notice: 'Quote created successfully.'
    else
      redirect_to :new
    end
  end

  def edit
  end

  def update
    if @quote.update(quote_params)
      redirect_to root_path, notice: 'Quote updated succesfully.'
    else
      redirect_to :edit
    end
  end

  def destroy
    @quote.destroy
    redirect_to root_path, notice: 'Quote deleted successfully.'
  end

  private

  def set_quote
    Quote.find(params[:id])
  end

  def quote_params
    params.require(:quote).permit(:name)
  end
end
