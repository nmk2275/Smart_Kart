<%@ include file="header.jsp" %>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm mt-4">
                <div class="card-body">
                    <h4 class="card-title mb-3">User Login</h4>
                    <% if (request.getParameter("error") != null) { %>
                        <div class="alert alert-danger">Invalid email or password.</div>
                    <% } %>
                    <form action="LoginServlet" method="post">
                        <div class="mb-3">
                            <label for="email" class="form-label">Email</label>
                            <input type="email" class="form-control" id="email" name="email" required>
                        </div>
                        <div class="mb-3">
                            <label for="password" class="form-label">Password</label>
                            <input type="password" class="form-control" id="password" name="password" required>
                        </div>
                        <button type="submit" class="btn btn-primary">Login</button>
                        <a class="btn btn-link" href="register_clean.jsp">Create account</a>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
