<%-- View.jsp
     Shows a single job and provides Accept action.
     Assumptions:
       - EmployerDAO.findById(int) returns com.mycompany.easyhier.Employer
       - AcceptJobServlet exists and accepts POST with param "id"
       - Session attribute "workerId" stores the logged-in worker's integer ID (optional)
--%>

<%@ page import="com.mycompany.easyhier.Employer, com.mycompany.easyhier.EmployerDAO" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // defensive parse of id parameter
    String idParam = request.getParameter("id");
    Integer jobId = null;
    try {
        if (idParam != null && !idParam.trim().isEmpty()) jobId = Integer.parseInt(idParam.trim());
    } catch (NumberFormatException e) {
        jobId = null;
    }

    Employer job = null;
    if (jobId != null) {
        try {
            job = EmployerDAO.findById(jobId);
        } catch (Exception ex) {
            ex.printStackTrace();
            job = null;
        }
    }
%>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>View Job — Easy Hire</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800&display=swap" rel="stylesheet">
  <style>
    :root{
      --bg-1:#0f1724;--accent-start:#00b7ff;--accent-end:#0072ff;
      --card:rgba(255,255,255,0.04);--muted:rgba(230,238,248,0.9);
      --muted-2:rgba(230,238,248,0.75);--glass:rgba(255,255,255,0.06);
      --radius:12px;--max-width:1100px;--shadow:0 14px 40px rgba(2,6,23,0.45);
    }
    *{box-sizing:border-box;margin:0;padding:0}
    html,body{height:100%}
    body{
      min-height:100vh;font-family:'Inter',system-ui,-apple-system,'Segoe UI',Roboto,Arial;
      background:
        radial-gradient(900px 400px at 10% 10%, rgba(11,103,255,0.09), transparent 8%),
        radial-gradient(700px 350px at 90% 90%, rgba(111,211,255,0.04), transparent 10%),
        var(--bg-1);
      color:var(--muted);-webkit-font-smoothing:antialiased;-moz-osx-font-smoothing:grayscale;
      line-height:1.45;padding-bottom:60px;
    }
    .wrap{max-width:var(--max-width);margin:0 auto;padding:28px}
    header{position:sticky;top:16px;z-index:50;backdrop-filter: blur(8px);
           background: linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));
           border-radius:14px;padding:10px 14px;margin:12px 16px;box-shadow:var(--shadow);}
    .nav{display:flex;align-items:center;justify-content:space-between;gap:12px}
    .brand{display:flex;align-items:center;gap:12px;text-decoration:none;color:var(--muted)}
    .logo{width:46px;height:46px;border-radius:10px;display:grid;place-items:center;
      background:linear-gradient(135deg,var(--accent-start),var(--accent-end));
      box-shadow:0 8px 28px rgba(0,115,255,0.12);font-weight:800;color:#021125;font-size:18px}
    nav ul{display:flex;gap:8px;list-style:none;align-items:center}
    nav a{display:inline-block;padding:10px 14px;border-radius:10px;text-decoration:none;color:var(--muted);font-weight:600}
    nav a:hover{background:var(--glass);transform:translateY(-4px);transition:all .22s ease}

    .card{background:linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));padding:22px;border-radius:12px;box-shadow:var(--shadow);margin:24px 16px}
    .title{font-size:22px;color:#fff;margin-bottom:6px}
    .meta{color:var(--muted-2);margin-bottom:12px}
    .row{display:flex;gap:12px;align-items:center;flex-wrap:wrap;margin-top:8px}
    .label{font-weight:700;color:var(--muted-2);min-width:100px}
    .value{font-weight:600;color:var(--muted)}

    .actions{margin-top:16px;display:flex;gap:12px;align-items:center}
    .btn{display:inline-flex;align-items:center;gap:8px;padding:10px 14px;border-radius:10px;font-weight:700;text-decoration:none;cursor:pointer}
    .btn-accept{background:linear-gradient(90deg,var(--accent-start),var(--accent-end));color:#021125;border:none}
    .btn-ghost{background:transparent;border:1px solid rgba(255,255,255,0.06);color:var(--muted)}

    .message{padding:12px;border-radius:10px;margin:12px 16px}
    .message.info{background:var(--card);color:var(--muted-2)}
    .message.success{background:linear-gradient(90deg, rgba(0,215,150,0.06), rgba(0,215,150,0.02));color:#dffaf0}
    .message.error{background:linear-gradient(90deg, rgba(255,112,112,0.06), rgba(255,112,112,0.02));color:#fff5f5}

    .note{font-size:13px;color:var(--muted-2);margin-top:8px}
    .test-login input{padding:8px;border-radius:8px;border:1px solid rgba(255,255,255,0.06);background:rgba(255,255,255,0.02);color:var(--muted);}

    @media (max-width:640px){ .logo{width:40px;height:40px} }
  </style>
</head>
<body>
  <header>
    <div class="wrap nav">
      <a class="brand" href="home.jsp" style="display:flex;align-items:center;gap:12px;text-decoration:none;color:inherit">
        <div class="logo" aria-hidden="true">EH</div>
        <div>
          <div style="font-weight:700;color:#fff">Easy Hire</div>
          <div style="font-size:12px;color:var(--muted-2)">Connect employers & workers — fast</div>
        </div>
      </a>
      <nav>
        <ul>
          <li><a href="home.jsp">Home</a></li>
          <li><a href="PostWork.jsp">Post Work</a></li>
          <li><a href="FindWork.jsp">Find Work</a></li>
        </ul>
      </nav>
    </div>
  </header>

  <main class="wrap">
    <% if (job == null) { %>
      <div class="card">
        <div class="title">Job not found</div>
        <div class="meta">Job ID is missing or invalid, or the job was removed.</div>
        <div class="actions">
          <a class="btn btn-ghost" href="WorkList.jsp">Back to listings</a>
          <a class="btn btn-ghost" href="PostWork.jsp">Post a job</a>
        </div>
      </div>

    <% } else { %>
      <div class="card" role="article" aria-labelledby="job-<%= job.getId() %>">
        <div class="title" id="job-<%= job.getId() %>"><%= job.getWorkType() %></div>
        <div class="meta">Posted by <strong><%= job.getName() %></strong> — <%= job.getLocation() %></div>

        <div class="row"><div class="label">Mobile</div><div class="value"><%= job.getMobileNo() %></div></div>
        <div class="row"><div class="label">Budget</div><div class="value">₹ <%= job.getBudget() %></div></div>
        <div class="row"><div class="label">Date</div><div class="value"><%= job.getJobDate() %></div></div>
        <div class="row"><div class="label">Status</div><div class="value"><%= job.getStatus() == null ? "OPEN" : job.getStatus() %></div></div>
        <div class="row"><div class="label">Job ID</div><div class="value"><%= job.getId() %></div></div>

        <div class="actions">
          <% String status = job.getStatus() == null ? "OPEN" : job.getStatus(); %>

          <% if ("OPEN".equalsIgnoreCase(status)) { %>
            <%-- Accept via servlet POST (recommended) --%>
            <form action="AcceptJobServlet" method="post" style="display:inline;">
              <input type="hidden" name="id" value="<%= job.getId() %>" />
              <button type="submit" class="btn btn-accept" onclick="return confirm('Accept this job?');">Accept Job</button>
            </form>

            <%-- Quick test input if no session workerId is present --%>
            <%
               Object wid = session.getAttribute("workerId");
               if (wid == null) {
            %>
              <form action="AcceptJobServlet" method="post" style="display:inline;margin-left:8px;">
                <input type="hidden" name="id" value="<%= job.getId() %>" />
                <span class="test-login">Test worker id:
                  <input name="testWorkerId" placeholder="enter worker id" />
                </span>
                <button type="submit" class="btn btn-ghost" style="margin-left:8px">Accept (test)</button>
              </form>
            <% } %>

            <a class="btn btn-ghost" href="WorkList.jsp">Back to listings</a>

          <% } else { %>
            <div style="display:flex;flex-direction:column;gap:8px">
              <div class="value"><strong>This job is <%= status %></strong></div>
              <div class="note">Accepted by worker id: <%= job.getAcceptedBy() == 0 ? "N/A" : job.getAcceptedBy() %>
                <% if (job.getAcceptedAt() != null) { %> — at <%= job.getAcceptedAt() %><% } %>
              </div>
              <div>
                <a class="btn btn-ghost" href="WorkList.jsp">Back to listings</a>
              </div>
            </div>
          <% } %>
        </div>
      </div>
    <% } %>
  </main>

  <footer class="wrap" style="margin-top:36px;color:var(--muted-2);">
    <div style="display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap">
      <div>© Easy Hire Network • Built for communities</div>
      <div style="display:flex;gap:12px">
        <a href="home.jsp" style="color:var(--muted-2);text-decoration:none">Home</a>
        <a href="FindWork.jsp" style="color:var(--muted-2);text-decoration:none">Find Work</a>
      </div>
    </div>
  </footer>
</body>
</html>
