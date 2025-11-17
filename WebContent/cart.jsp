<%@ page import="com.ecommerce.model.Cart" %>
<%@ page import="com.ecommerce.model.CartItem" %>

<%
    // Rename variable to avoid conflicts
    Cart cartData = (Cart) session.getAttribute("cart");
    String orderMessage = (String) session.getAttribute("orderMessage");

    if (orderMessage != null) {
        session.removeAttribute("orderMessage");
    }
%>

<%@ include file="header.jsp" %>

<h2>Your Shopping Cart</h2>

<% if (orderMessage != null) { %>
    <div class="alert alert-success"><%= orderMessage %></div>
<% } %>

<% if (cartData == null || cartData.getItems().isEmpty()) { %>
    <div class="alert alert-info">
        Your cart is empty. <a href="products.jsp">Browse products</a>
    </div>
<% } else { %>

    <div class="table-responsive">
        <table class="table align-middle">
            <thead>
                <tr>
                    <th>Product</th>
                    <th>Price</th>
                    <th>Qty</th>
                    <th>Subtotal</th>
                    <th></th>
                </tr>
            </thead>
            <tbody>

            <% for (CartItem item : cartData.getItems()) { 
                   com.ecommerce.model.Product p = item.getProduct();
            %>
                <tr>
                    <td>
                        <div class="d-flex align-items-center">
                            <img src="<%= (p.getImageUrl() != null && !p.getImageUrl().isEmpty()) 
                                        ? p.getImageUrl() 
                                        : "https://via.placeholder.com/80" %>" 
                                 width="80" height="80" class="rounded me-3">

                            <div>
                                <a href="product.jsp?id=<%= p.getId() %>"><%= p.getName() %></a>
                            </div>
                        </div>
                    </td>

                    <td>Rs.<%= p.getPrice() %></td>

                    <td>
                        <form action="CartServlet" method="get" class="d-flex align-items-center">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="id" value="<%= p.getId() %>">
                            <input type="number" name="quantity" min="0"
                                   value="<%= item.getQuantity() %>" 
                                   class="form-control" style="width:80px;">
                            <button class="btn btn-sm btn-outline-primary ms-2" type="submit">
                                Update
                            </button>
                        </form>
                    </td>

                    <td>Rs.<%= item.getTotalPrice() %></td>

                    <td>
                        <a href="CartServlet?action=remove&id=<%= p.getId() %>" 
                           class="btn btn-sm btn-danger">
                           Remove
                        </a>
                    </td>
                </tr>
            <% } %>

            </tbody>
        </table>
    </div>

    <div class="d-flex justify-content-between align-items-center mt-4">
        <a href="products.jsp" class="btn btn-outline-secondary">Continue shopping</a>
        <div class="text-end">
            <h4>Total: Rs.<%= cartData.getTotal() %></h4>
            <a href="CartServlet?action=checkout" class="btn btn-success">Checkout</a>
        </div>
    </div>

<% } %>

<%@ include file="footer.jsp" %>
