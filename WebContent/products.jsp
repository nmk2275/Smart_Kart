<%@ page import="java.util.*, com.ecommerce.dao.ProductDAO, com.ecommerce.model.Product" %>
<%
    ProductDAO dao = new ProductDAO();
    String search = request.getParameter("search");
    List<Product> products;
    if (search != null && !search.trim().isEmpty()) {
        products = dao.searchProductsByName(search.trim());
    } else {
        products = dao.getAllProducts();
    }
%>
<%@ include file="header.jsp" %>

<h2 class="mb-4">Available Products</h2>

<% if (products == null || products.isEmpty()) { %>
    <div class="alert alert-info">No products found. Try another search or <a href="register_clean.jsp">register</a> to add products.</div>
<% } else { %>
    <div class="row">
    <% for (Product p : products) { %>
        <div class="col-md-4 mb-4">
            <div class="card h-100 shadow-sm">
                <img class="card-img-top" style="height:200px; object-fit:cover;" src="<%= (p.getImageUrl() != null && !p.getImageUrl().isEmpty()) ? p.getImageUrl() : "https://via.placeholder.com/400x300" %>" alt="<%= p.getName() %>">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title"><%= p.getName() %></h5>
                    <p class="card-text flex-grow-1"><%= (p.getDescription() != null && p.getDescription().length() > 140) ? p.getDescription().substring(0, 140) + "..." : p.getDescription() %></p>
                    <div class="d-flex justify-content-between align-items-center mt-3">
                        <div class="price h5">Rs.<%= p.getPrice() %></div>
                        <div>
                            <a href="product.jsp?id=<%= p.getId() %>" class="btn btn-outline-primary btn-sm">View</a>
                            <a href="CartServlet?action=add&id=<%= p.getId() %>" class="btn btn-success btn-sm ms-2">Add to Cart</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    <% } %>
    </div>
<% } %>

<%@ include file="footer.jsp" %>
