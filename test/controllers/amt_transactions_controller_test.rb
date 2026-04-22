require "test_helper"

class AmtTransactionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @amt_transaction = amt_transactions(:one)
  end

  test "should get index" do
    get amt_transactions_url, as: :json
    assert_response :success
  end

  test "should create amt_transaction" do
    assert_difference("AmtTransaction.count") do
      post amt_transactions_url, params: { amt_transaction: { amount: @amt_transaction.amount, category: @amt_transaction.category, description: @amt_transaction.description, status: @amt_transaction.status } }, as: :json
    end

    assert_response :created
  end

  test "should show amt_transaction" do
    get amt_transaction_url(@amt_transaction), as: :json
    assert_response :success
  end

  test "should update amt_transaction" do
    patch amt_transaction_url(@amt_transaction), params: { amt_transaction: { amount: @amt_transaction.amount, category: @amt_transaction.category, description: @amt_transaction.description, status: @amt_transaction.status } }, as: :json
    assert_response :success
  end

  test "should destroy amt_transaction" do
    assert_difference("AmtTransaction.count", -1) do
      delete amt_transaction_url(@amt_transaction), as: :json
    end

    assert_response :no_content
  end
end
