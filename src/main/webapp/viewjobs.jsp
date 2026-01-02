<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Job Requests</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>

    <style>
     
:root{
  --bg-1:#0f1724;
  --accent-start:#00b7ff;
  --accent-end:#0072ff;
  --card:rgba(255,255,255,0.05);
  --text:#e6eef8;
  --muted:rgba(230,238,248,0.7);
  --danger:#ff4d4d;
  --radius:14px;
}

/* Base */
body{
  font-family:'Inter',system-ui,sans-serif;
  background:
    radial-gradient(800px 400px at 10% 10%, rgba(0,183,255,.12), transparent 8%),
    radial-gradient(600px 300px at 90% 90%, rgba(0,114,255,.10), transparent 10%),
    var(--bg-1);
  color:var(--text);
  min-height:100vh;
}

/* Layout */
.container{
  margin-top:60px;
}

/* Heading */
h2{
  text-align:center;
  margin-bottom:30px;
  font-weight:800;
  color:#ffffff;
  letter-spacing:.3px;
}

/* Table */
table{
  width:100%;
  border-collapse:separate;
  border-spacing:0;
  border-radius:var(--radius);
  overflow:hidden;
  background:linear-gradient(180deg,rgba(255,255,255,0.04),rgba(255,255,255,0.02));
  box-shadow:0 18px 45px rgba(2,6,23,.6);
}

th,td{
  padding:14px 16px;
  text-align:center;
}

th{
  background:linear-gradient(90deg,var(--accent-start),var(--accent-end));
  color:#021125;
  font-weight:800;
}

tbody tr{
  background:rgba(255,255,255,0.03);
  transition:.25s ease;
}

tbody tr:hover{
  background:rgba(0,183,255,0.08);
  transform:scale(1.004);
}

/* Status */
.status-open{
  background:rgba(0,183,255,0.15);
  color:#7dd3fc;
  padding:6px 14px;
  border-radius:999px;
  font-weight:700;
  font-size:.9rem;
}

.status-closed{
  background:rgba(255,77,77,0.15);
  color:#ff8080;
  padding:6px 14px;
  border-radius:999px;
  font-weight:700;
  font-size:.9rem;
}

/* Buttons */
.btn-delete{
  background:rgba(255,77,77,0.15);
  color:#ff8080;
  border:1px solid rgba(255,77,77,0.35);
  padding:6px 14px;
  border-radius:10px;
  font-weight:700;
  cursor:pointer;
  transition:.25s ease;
}

.btn-delete:hover{
  background:#ff4d4d;
  color:white;
}

.btn-back{
  display:inline-block;
  margin-top:25px;
  background:linear-gradient(90deg,var(--accent-start),var(--accent-end));
  padding:12px 28px;
  border-radius:14px;
  color:white;
  font-weight:800;
  text-decoration:none;
  box-shadow:0 10px 28px rgba(0,115,255,.25);
  transition:.25s ease;
}

.btn-back:hover{
  transform:translateY(-3px);
  box-shadow:0 18px 45px rgba(0,115,255,.35);
}

/* Responsive */
@media(max-width:768px){
  th,td{
    padding:9px 10px;
    font-size:.85rem;
  }
}
</style>

    
</head>
<body>

<div class="container">

<h2>All Job Requests</h2>

<table>
    <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Mobile</th>
            <th>Work</th>
            <th>Location</th>
            <th>Budget</th>
            <th>Date</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
    </thead>
    <tbody>
        <%
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/sparkdb","root","root");

            PreparedStatement pst = con.prepareStatement("SELECT * FROM employer ORDER BY id DESC");
            ResultSet rs = pst.executeQuery();

            while(rs.next()){
                int id = rs.getInt("id");
                String status = rs.getString("status");
        %>
        <tr>
            <td><%= id %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("mobileno") %></td>
            <td><%= rs.getString("worktype") %></td>
            <td><%= rs.getString("location") %></td>
            <td><%= rs.getString("budget") %></td>
            <td><%= rs.getString("date") %></td>
            <td>
                <span class="<%= status.equals("open") ? "status-open" : "status-closed" %>">
                    <%= status.substring(0,1).toUpperCase() + status.substring(1) %>
                </span>
            </td>
            <td>
                <form action="DeleteJobServlet" method="post" onsubmit="return confirm('Are you sure you want to delete this job?');">
                    <input type="hidden" name="id" value="<%= id %>"/>
                    <button type="submit" class="btn-delete">Delete</button>
                </form>
            </td>
        </tr>
        <%
            }
            con.close();
        } catch(Exception e) { e.printStackTrace(); }
        %>
    </tbody>
</table>

<div class="text-center">
    <a href="AdminPanel.jsp" class="btn-back">Back To Dashboard</a>
</div>

</div>

</body>
</html>