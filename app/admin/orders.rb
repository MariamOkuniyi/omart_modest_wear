ActiveAdmin.register Order do
  config.filters = false

  menu priority: 3

  actions :index, :show

  includes :user, order_items: :product

  index do
    selectable_column
    id_column

    column "Customer", :full_name
    column :email
    column :province
    column :status
    column :subtotal
    column :tax
    column :total
    column :created_at

    actions defaults: false do |order|
      item "View", resource_path(order)
    end
  end

  show do
    attributes_table do
      row :id
      row :full_name
      row :email
      row :street_address
      row :city
      row :province
      row :postal_code
      row :status
      row :created_at
    end

    panel "Purchased Products" do
      table_for order.order_items do
        column("Product") { |item| item.product.name }
        column :quantity
        column :unit_price
        column("Line Total") do |item|
          item.quantity * item.unit_price
        end
      end
    end

    panel "Order Summary" do
      attributes_table_for order do
        row :subtotal
        row :tax
        row :total
      end
    end
  end
end
