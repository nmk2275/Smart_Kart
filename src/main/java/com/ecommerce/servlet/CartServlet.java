package com.ecommerce.servlet;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Cart;
import com.ecommerce.model.Product;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        String action = request.getParameter("action");
        ProductDAO dao = new ProductDAO();

        // ADD ITEM TO CART
        if ("add".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Product p = dao.getProductById(id);

            if (p != null) {
                cart.addItem(p);
            }

            response.sendRedirect("cart.jsp");
            return;
        }

        // REMOVE ITEM
        if ("remove".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            cart.removeItem(id);

            response.sendRedirect("cart.jsp");
            return;
        }

        // UPDATE QUANTITY
        if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            int qty = Integer.parseInt(request.getParameter("quantity"));

            cart.updateItemQuantity(id, qty);

            response.sendRedirect("cart.jsp");
            return;
        }

        // CHECKOUT
        if ("checkout".equals(action)) {
            session.setAttribute("orderMessage", "Order placed successfully!");

            cart.getItems().clear(); // because your Cart class has no clear()

            response.sendRedirect("cart.jsp");
            return;
        }

        // DEFAULT
        response.sendRedirect("cart.jsp");
    }
}
