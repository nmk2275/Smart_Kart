<%@ page import="com.ecommerce.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<%@ include file="header.jsp" %>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow-sm mt-4">
                <div class="card-body">
                    <h3 class="card-title">Welcome, <%= user.getName() %>!</h3>
                    <p class="card-text">Email: <%= user.getEmail() %></p>
                    <a href="products.jsp" class="btn btn-primary">Shop Products</a>
                    <a href="cart.jsp" class="btn btn-outline-success ms-2">View Cart</a>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
