package com.travel.dao;

import com.travel.model.Booking;
import java.sql.*;

public class BookingDAO {

    public boolean createBooking(Booking booking) {

        Connection conn = null;

        try {

            conn = DBConnection.getConnection();

            String sql = "INSERT INTO bookings(user_id, package_id, travel_date, num_people) VALUES (?, ?, ?, ?)";

            PreparedStatement pstmt = conn.prepareStatement(sql);

            pstmt.setInt(1, booking.getUserId());
            pstmt.setInt(2, booking.getPackageId());
            pstmt.setString(3, booking.getTravelDate());
            pstmt.setInt(4, booking.getNumPeople());

            return pstmt.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();
            return false;

        } finally {

            DBConnection.closeConnection(conn);
        }
    }
}