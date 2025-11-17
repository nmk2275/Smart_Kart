package com.ecommerce.dao;

import java.sql.*;
import com.ecommerce.connection.DBConnection;
import com.ecommerce.model.User;

public class UserDAO {

    Connection conn = null;
    PreparedStatement pst = null;
    ResultSet rs = null;

    public boolean registerUser(User user) {
        try {
            conn = DBConnection.getConnection();
            String sql = "INSERT INTO users(name, email, password) VALUES (?, ?, ?)";
            pst = conn.prepareStatement(sql);
            pst.setString(1, user.getName());
            pst.setString(2, user.getEmail());
            pst.setString(3, user.getPassword());
            pst.executeUpdate();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public User login(String email, String password) {
        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT * FROM users WHERE email=? AND password=?";
            pst = conn.prepareStatement(sql);
            pst.setString(1, email);
            pst.setString(2, password);
            rs = pst.executeQuery();

            if (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                return user;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}
