/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.easyhier;

import static com.mycompany.easyhier.WorkerDAO.getConnection;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

/**
 *
 * @author spark
 */
@WebServlet(name = "AcceptJobServlet", urlPatterns = {"/AcceptJobServlet"})
public class AcceptJobServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        try (PrintWriter out = response.getWriter()) {
            int jobid = Integer.parseInt(request.getParameter("jobid")); 
            String name = request.getParameter("name");
            String mobileno = request.getParameter("mobileno");

            Worker worker = new Worker(jobid,name, mobileno);

            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Accept Job</title>");

            // ---- CSS START ----
            out.println("<style>");
            out.println("body {"
                    + "font-family: 'Inter', sans-serif;"
                    + "background:#0f1724;"
                    + "color:#e6eef8;"
                    + "display:flex;"
                    + "justify-content:center;"
                    + "align-items:center;"
                    + "height:100vh;"
                    + "margin:0;"
                    + "}");
            out.println(".card {"
                    + "background: rgba(255,255,255,0.04);"
                    + "padding: 30px 35px;"
                    + "border-radius: 12px;"
                    + "box-shadow: 0 10px 30px rgba(2,6,23,0.5);"
                    + "text-align: center;"
                    + "width: 400px;"
                    + "}");
            out.println(".success {"
                    + "font-size: 20px;"
                    + "font-weight: 700;"
                    + "color: #00b7ff;"
                    + "margin-bottom: 15px;"
                    + "}");
            out.println(".error {"
                    + "font-size: 20px;"
                    + "font-weight: 700;"
                    + "color: #ff4b4b;"
                    + "margin-bottom: 15px;"
                    + "}");
            out.println(".btn {"
                    + "display:inline-block;"
                    + "margin-top:15px;"
                    + "padding:12px 20px;"
                    + "background: linear-gradient(90deg,#00b7ff,#0072ff);"
                    + "color:white;"
                    + "font-weight:600;"
                    + "border-radius:10px;"
                    + "text-decoration:none;"
                    + "}");
            out.println("</style>");
            // ---- CSS END ----

            out.println("</head>");
         
            
            
            
            out.println("<body>");
            out.println("<div class='card'>");

            // SUCCESS / ERROR MESSAGE
            if (WorkerDAO.insertWorker(worker)) {
             


                out.println("<div class='success'>Worker Accepted Successfully!</div>");
                EmployerDAO.updateEmployer(jobid);
            } else {
                out.println("<div class='error'>Error Accepting Job.</div>");
            }

            out.println("<a href='home.html' class='btn'>Back to Home</a>");
            out.println("</div>"); // end card
            out.println("</body>");
            out.println("</html>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}
