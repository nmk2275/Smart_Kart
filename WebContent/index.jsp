<%@ include file="header.jsp" %>

<div class="p-5 mb-4 bg-light rounded-3">
  <div class="container-fluid py-5">
    <h1 class="display-5 fw-bold">Welcome to MyShop</h1>
    <p class="col-md-8 fs-4">
      A minimal e-commerce demo with product browsing, cart, and simple
      checkout.
    </p>
    <a
      class="btn btn-primary btn-lg"
      href="products.jsp"
      role="button"
    >
      Shop Now
    </a>
  </div>
</div>

<div class="row g-4">
  <div class="col-md-4">
    <div class="card p-3 shadow-sm">
      <h5>Fast Checkout</h5>
      <p>
        Simple flow to add products to cart and checkout quickly.
      </p>
    </div>
  </div>
  <div class="col-md-4">
    <div class="card p-3 shadow-sm">
      <h5>Secure Login</h5>
      <p>
        Register or login to see personalized options and profile.
      </p>
    </div>
  </div>
  <div class="col-md-4">
    <div class="card p-3 shadow-sm">
      <h5>Easy Management</h5>
      <p>
        Minimal, clear interfaces to manage products and cart items.
      </p>
    </div>
  </div>
</div>

<%@ include file="footer.jsp" %>
