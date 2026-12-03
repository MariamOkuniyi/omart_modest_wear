require "test_helper"

class ProductTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
  test "rejects unsupported image file types" do
  product = Product.first || Product.new

  product.image.attach(
    io: StringIO.new("not an image"),
    filename: "test.txt",
    content_type: "text/plain"
  )

  assert_not product.valid?
  assert_includes product.errors[:image],
                  "must be a JPG, PNG, or WebP image"
  end

  test "rejects images larger than 5 MB" do
  product = Product.first || Product.new

  product.image.attach(
    io: StringIO.new("a" * (5.megabytes + 1)),
    filename: "large_image.jpg",
    content_type: "image/jpeg"
  )

  assert_not product.valid?
  assert_includes product.errors[:image],
                  "must be smaller than 5 MB"
  end

    # Verify that a product cannot be saved without a name.
  test "requires a product name" do
    product = Product.new(
      name: "",
      description: "Comfortable modest clothing",
      price: 49.99,
      stock_quantity: 10,
      on_sale: false,
      category: Category.first
    )

    assert_not product.valid?
    assert_includes product.errors[:name], "can't be blank"
  end

    # Verify that every product must have a description.
  test "requires a product description" do
    product = Product.new(
      name: "Classic Black Abaya",
      description: "",
      price: 79.99,
      stock_quantity: 15,
      on_sale: false,
      category: Category.first
    )

    assert_not product.valid?
    assert_includes product.errors[:description], "can't be blank"
  end

    # Verify that a product cannot have a negative price.
  test "rejects negative product prices" do
    product = Product.new(
      name: "Classic Black Abaya",
      description: "Elegant and comfortable modest clothing",
      price: -10.00,
      stock_quantity: 15,
      on_sale: false,
      category: Category.first
    )

    assert_not product.valid?
    assert_includes product.errors[:price],
                    "must be greater than or equal to 0"
  end

    # Verify that stock quantity cannot be negative.
  test "rejects negative stock quantities" do
    product = Product.new(
      name: "Classic Black Abaya",
      description: "Elegant and comfortable modest clothing",
      price: 79.99,
      stock_quantity: -5,
      on_sale: false,
      category: Category.first
    )

    assert_not product.valid?
    assert_includes product.errors[:stock_quantity],
                    "must be greater than or equal to 0"
  end

    # Verify that sale status must be true or false.
  test "requires a valid sale status" do
    product = Product.new(
      name: "Classic Black Abaya",
      description: "Elegant and comfortable modest clothing",
      price: 79.99,
      stock_quantity: 15,
      on_sale: nil,
      category: Category.first
    )

    assert_not product.valid?
    assert_includes product.errors[:on_sale],
                    "is not included in the list"
  end
end
