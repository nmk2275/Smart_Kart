<%@ page import="com.ecommerce.dao.ProductDAO, com.ecommerce.model.Product" %>
<%
    ProductDAO dao = new ProductDAO();
    int prodId = request.getParameter("id") != null ? Integer.parseInt(request.getParameter("id")) : -1;
    Product p = null;
    if (prodId != -1) {
        p = dao.getProductById(prodId);
    }
%>
<%@ include file="header.jsp" %>

<% if (p == null) { %>
    <div class="alert alert-warning">Product not found. <a href="products.jsp">See all products</a></div>
<% } else { %>
    <div class="row">
        <div class="col-md-6">
            <img src="<%= (p.getImageUrl() != null && !p.getImageUrl().isEmpty()) ? p.getImageUrl() : "https://via.placeholder.com/600x400" %>" class="img-fluid rounded shadow-sm" alt="<%= p.getName() %>">
        </div>
        <div class="col-md-6">
            <h2><%= p.getName() %></h2>
            <p class="lead">Rs.<%= p.getPrice() %></p>
            <p><%= p.getDescription() %></p>
            <form action="CartServlet" method="get" class="d-flex gap-2">
                <input type="hidden" name="action" value="add">
                <input type="hidden" name="id" value="<%= p.getId() %>">
                <input type="number" name="quantity" value="1" min="1" class="form-control" style="width:100px;">
                <button class="btn btn-success" type="submit">Add to Cart</button>
            </form>
        </div>
    </div>
<% } %>

<%@ include file="footer.jsp" %>
