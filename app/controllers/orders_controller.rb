class OrdersController < ApplicationController
  before_action :authenticate_user!

  # Display all orders belonging to the logged-in customer
  def index
    @orders = current_user.orders.order(created_at: :desc)
  end

  # Display the details of a specific customer order
  def show
    @order = current_user.orders
                         .includes(order_items: :product)
                         .find(params[:id])
  end
end
