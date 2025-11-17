<%@ include file="header.jsp" %>

<div class="row justify-content-center">
    <div class="col-md-6">
        <div class="card shadow-sm mt-4">
            <div class="card-body">
                <h4 class="card-title mb-3">Create Account</h4>
                <% if (request.getParameter("error") != null) { %>
                    <div class="alert alert-danger">Registration failed. Please try again.</div>
                <% } else if (request.getParameter("registered") != null) { %>
                    <div class="alert alert-success">Registration successful. You may now <a href="login.jsp">login</a>.</div>
                <% } %>
                <form action="RegisterServlet" method="post">
                    <div class="mb-3">
                        <label for="name" class="form-label">Name</label>
                        <input type="text" class="form-control" id="name" name="name" required>
                    </div>
                    <div class="mb-3">
                        <label for="email" class="form-label">Email</label>
                        <input type="email" class="form-control" id="email" name="email" required>
                    </div>
                    <div class="mb-3">
                        <label for="password" class="form-label">Password</label>
                        <input type="password" class="form-control" id="password" name="password" required>
                    </div>
                    <button type="submit" class="btn btn-primary">Register</button>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
