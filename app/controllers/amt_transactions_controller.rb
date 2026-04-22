class AmtTransactionsController < ApplicationController
  before_action :set_amt_transaction, only: %i[ show update destroy ]

  # GET /amt_transactions
  def index
    @amt_transactions = if param[:category]
      AmtTransaction.where(category: params[:category])
    else
      AmtTransaction.all
    end

    render json: @amt_transactions
  end

  # GET /amt_transactions/1
  def show
    render json: @amt_transaction
  end

  # POST /amt_transactions
  def create
    @amt_transaction = AmtTransaction.new(amt_transaction_params)

    if @amt_transaction.save
      render json: @amt_transaction, status: :created, location: @amt_transaction
    else
      render json: @amt_transaction.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /amt_transactions/1
  def update
    if @amt_transaction.update(amt_transaction_params)
      render json: @amt_transaction
    else
      render json: @amt_transaction.errors, status: :unprocessable_content
    end
  end

  # DELETE /amt_transactions/1
  def destroy
    @amt_transaction.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_amt_transaction
      @amt_transaction = AmtTransaction.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def amt_transaction_params
      params.expect(amt_transaction: [ :description, :amount, :category, :status ])
    end
end