
describe("Omart Modest Wear - Storefront", () => {
  // Test that customers can access the storefront.
  it("displays the storefront homepage", () => {
    // Open the Rails application homepage.
    cy.visit("/");

    // Verify that the store name appears on the page.
    cy.contains("Omart Modest Wear").should("be.visible");

    // Verify that the shopping cart link is available.
    cy.contains("Cart").should("be.visible");
  });


  // Test that customers can browse the product collection.
  it("displays products and category filters", () => {
    // Visit the storefront homepage.
    cy.visit("/");

    // Verify that the collection heading is visible.
    cy.contains("Shop Our Collection").should("be.visible");

    // Verify that category filters are available.
    cy.contains("All Products").should("be.visible");
    cy.contains("Abayas").should("be.visible");
    cy.contains("Hijabs").should("be.visible");

    // Verify that the product search field is available.
    cy.get('input[placeholder="Search products..."]')
      .should("be.visible");
  });


  // Test that customers can search for products.
  it("allows customers to search for products", () => {
    // Open the storefront homepage.
    cy.visit("/");

    // Enter a product search term.
    cy.get('input[placeholder="Search products..."]')
      .type("Abaya");

    // Submit the search form.
    cy.get('input[type="submit"][value="Search Products"]').click();

    // Verify that the search term appears in the URL.
    cy.url().should("include", "Abaya");

    // Verify that matching products appear.
    cy.contains("Abaya", { matchCase: false })
      .should("be.visible");
  });


  // Test that customers can navigate to their shopping cart.
  it("allows customers to open the shopping cart", () => {
    // Open the storefront homepage.
    cy.visit("/");

    // Click the Cart link in the navigation bar.
    cy.contains("a", "Cart").click();

    // Verify that the customer is taken to the cart page.
    cy.url().should("include", "/cart");
  });


  // Test that customers can add a product to their cart.
  it("allows customers to add a product to the shopping cart", () => {
    // Open the storefront.
    cy.visit("/");

    // Click the Add to Cart button for the first product.
    cy.contains("button", "Add to Cart").first().click();

    // Open the shopping cart.
    cy.contains("a", "Cart").click();

    // Verify that the cart is no longer empty.
    cy.contains("Your shopping cart is empty.")
      .should("not.exist");
  });


  // Test that customers can remove a product from their cart.
  it("allows customers to remove a product from the shopping cart", () => {
    // Open the storefront.
    cy.visit("/");

    // Add the first available product to the cart.
    cy.contains("button", "Add to Cart").first().click();

    // Navigate to the shopping cart.
    cy.contains("a", "Cart").click();

    // Verify that the cart contains a product.
    cy.contains("Your shopping cart is empty.")
      .should("not.exist");

    // Remove the product from the cart.
    cy.contains("button, input[type='submit']", "Remove").first().click();

    // Verify that the shopping cart is empty again.
    cy.contains("Your shopping cart is empty.")
      .should("be.visible");
  });


  // Test that customers can update a product quantity.
  it("allows customers to update the cart quantity", () => {
    // Open the storefront.
    cy.visit("/");

    // Add a product to the cart.
    cy.contains("button", "Add to Cart").first().click();

    // Navigate to the shopping cart.
    cy.contains("a", "Cart").click();

    // Change the quantity to 2.
    cy.get('input[type="number"]').first().clear().type("2");

    // Save the updated quantity.
    cy.contains("button, input[type='submit']", "Update")
      .first()
      .click();

    // Verify that the updated quantity is displayed.
    cy.get('input[type="number"]').first()
      .should("have.value", "2");
  });




});
