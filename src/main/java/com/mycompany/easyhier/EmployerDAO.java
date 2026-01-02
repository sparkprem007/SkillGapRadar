package com.mycompany.easyhier;
import com.mycompany.easyhier.Employer;
import java.sql.*;
import java.util.*;

/**
 * Minimal corrected EmployerDAO — column names match your DB schema (lowercase).
 * No changes to Employer model.
 */
public class EmployerDAO {
    private static final String URL = "jdbc:mysql://localhost:3306/sparkdb";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "root";

    private static Connection getConnection(){
        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);
        }catch(Exception e){
            e.printStackTrace();
        }
        return conn;
    }

    public static boolean insertEmployer(Employer emp) {
        // use lowercase column names to match your table: name, mobileno, worktype, location, budget, date
        String query = "INSERT INTO employer(name, mobileno, worktype, location, budget, date) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, emp.getName());
            ps.setString(2, emp.getMobileNo());
            ps.setString(3, emp.getWorkType());
            ps.setString(4, emp.getLocation());
            ps.setString(5, emp.getBudget());
            ps.setString(6, emp.getJobDate());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Database Error in insertEmployer: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    

    public static List<Employer> getAllEmployer() {
        List<Employer> WorkList = new ArrayList<>();
        String sql = "SELECT id, name, mobileno, worktype, location, budget, date FROM employer ORDER BY id DESC";
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                // use the constructor that includes id (your Employer has that constructor)
                WorkList.add(new Employer(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("mobileno"),
                        rs.getString("worktype"),
                        rs.getString("location"),
                        rs.getString("budget"),
                        rs.getString("date")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return WorkList;
    }
    
public static void updateEmployer(int jobid){
try{
Connection con=getConnection();

PreparedStatement rs = con.prepareStatement("UPDATE employer SET status='accepted' WHERE id=?");
rs.setInt(1,jobid);
rs.executeUpdate();

}
catch(Exception e){
    e.printStackTrace();
}


}

  
   

}
