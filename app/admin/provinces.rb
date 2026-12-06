# ActiveAdmin configuration for managing provincial tax rates.
ActiveAdmin.register Province do
  permit_params :name, :code, :tax_rate

  # Only allow searching by province information.
  # Exclude the users association from automatic filters.
  remove_filter :users

  # Display provinces alphabetically.
  config.sort_order = "name_asc"

  # Province listing.
  index do
    selectable_column
    id_column

    column :name
    column :code
    column :tax_rate

    actions
  end

  # Form for creating and editing provinces.
  form do |f|
    f.inputs "Province Information" do
      f.input :name
      f.input :code
      f.input :tax_rate,
              label: "Tax Rate (e.g. 0.12 for 12%)"
    end

    f.actions
  end

  # Province details.
  show do
    attributes_table do
      row :name
      row :code
      row :tax_rate
    end
  end
end
