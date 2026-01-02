<%-- 
    Document   : WorkList
    Created on : 09-Dec-2025
    Author     : spark
--%>

<%@ page import="java.util.List" %>
<%@ page import="com.mycompany.easyhier.Employer" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Work List — Easy Hire</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800&display=swap" rel="stylesheet">
  <style>
    :root{
      --bg-1:#0f1724;
      --accent-start:#00b7ff;
      --accent-end:#0072ff;
      --card:rgba(255,255,255,0.04);
      --muted:rgba(230,238,248,0.9);
      --muted-2:rgba(230,238,248,0.75);
      --glass:rgba(255,255,255,0.06);
      --radius:12px;
      --max-width:1100px;
      --pad:20px;
      --shadow:0 14px 40px rgba(2,6,23,0.45);
    }

    *{box-sizing:border-box;margin:0;padding:0}
    html,body{height:100%}
    body{
      min-height:100vh;
      font-family:'Inter',system-ui,-apple-system,'Segoe UI',Roboto,Arial;
      background:
        radial-gradient(900px 400px at 10% 10%, rgba(11,103,255,0.09), transparent 8%),
        radial-gradient(700px 350px at 90% 90%, rgba(111,211,255,0.04), transparent 10%),
        var(--bg-1);
      color:var(--muted);
      -webkit-font-smoothing:antialiased;
      -moz-osx-font-smoothing:grayscale;
      line-height:1.45;
      padding-bottom:60px;
    }

    .wrap{max-width:var(--max-width);margin:0 auto;padding:28px}

    /* Header */
    header{
      position:sticky;top:16px;z-index:50;backdrop-filter: blur(8px);
      background: linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));
      border-radius:14px;padding:10px 14px;margin:12px 16px;box-shadow:var(--shadow);
    }
    .nav{display:flex;align-items:center;justify-content:space-between;gap:12px}
    .brand{display:flex;align-items:center;gap:12px;text-decoration:none;color:var(--muted)}
    .logo{
      width:46px;height:46px;border-radius:10px;display:grid;place-items:center;
      background:linear-gradient(135deg,var(--accent-start),var(--accent-end));
      box-shadow:0 8px 28px rgba(0,115,255,0.12);
      font-weight:800;color:#021125;font-size:18px
    }
    nav ul{display:flex;gap:8px;list-style:none;align-items:center}
    nav a{display:inline-block;padding:10px 14px;border-radius:10px;text-decoration:none;color:var(--muted);font-weight:600}
    nav a:hover{background:var(--glass);transform:translateY(-4px);transition:all .22s ease}

    /* Page heading */
    .heading{
      margin:28px 16px;
      display:flex;
      justify-content:space-between;
      align-items:center;
      gap:12px;
    }
    .heading h2{color:#fff;font-size:22px}
    .sub{color:var(--muted-2)}

    /* cards grid */
    .grid{
      display:grid;
      grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
      gap:18px;
      margin:18px 16px;
    }

    .card{
      background: linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));
      padding:18px;border-radius:12px;box-shadow:0 12px 30px rgba(2,6,23,0.45);
      display:flex;flex-direction:column;gap:10px;
      transition:transform .14s ease, box-shadow .14s ease;
    }
    .card:hover{transform:translateY(-6px);box-shadow:0 22px 46px rgba(2,6,23,0.55)}

    .card .top{
      display:flex;justify-content:space-between;align-items:start;gap:12px;
    }
    .badge{
      padding:8px 12px;border-radius:999px;font-weight:700;font-size:13px;
      background: linear-gradient(90deg,var(--accent-start),var(--accent-end));
      color:#021125;
      box-shadow:0 8px 20px rgba(0,115,255,0.12);
    }
    .name{font-weight:700;color:#fff;font-size:16px}
    .meta{color:var(--muted-2);font-size:14px}

    .details{display:flex;flex-direction:column;gap:6px;margin-top:6px}
    .row{display:flex;gap:10px;align-items:center;flex-wrap:wrap}
    .label{font-weight:700;color:var(--muted-2);min-width:88px}
    .value{color:var(--muted);font-weight:600}

    .actions{margin-top:12px;display:flex;gap:10px;align-items:center}
    .btn{display:inline-flex;align-items:center;gap:8px;padding:10px 14px;border-radius:10px;font-weight:700;text-decoration:none;cursor:pointer}
    .btn-accept{background:linear-gradient(90deg,var(--accent-start),var(--accent-end));color:#021125}
    .btn-view{background:transparent;border:1px solid rgba(255,255,255,0.06);color:var(--muted)}

    /* empty state */
    .empty{
      margin:36px 16px;padding:28px;border-radius:12px;background:var(--card);text-align:center;color:var(--muted-2);
      box-shadow:var(--shadow);
    }

    @media (max-width:640px){
      .heading{flex-direction:column;align-items:flex-start;gap:8px}
      .logo{width:40px;height:40px}
    }

  </style>
</head>
<body>
  <header>
    <div class="wrap nav">
      <a class="brand" href="home.html" style="display:flex;align-items:center;gap:12px;text-decoration:none;color:inherit">
        <div class="logo" aria-hidden="true">EH</div>
        <div>
          <div style="font-weight:700;color:#fff">Easy Hire</div>
          <div style="font-size:12px;color:var(--muted-2)">Connect employers & workers — fast</div>
        </div>
      </a>

      <nav>
        <ul>
          <li><a href="home.html">Home</a></li>
          <li><a href="PostWork.jsp">Post Work</a></li>
          <li><a href="FindWork.jsp">Find Work</a></li>
        </ul>
      </nav>
    </div>
  </header>

  <main class="wrap">
    <div class="heading">
      <div>
        <h2>Work List</h2>
        <div class="sub">Available job requests posted by employers</div>
      </div>
      <div>
        <a href="PostWork.jsp" class="btn btn-accept" style="text-decoration:none">Post a new job</a>
      </div>
    </div>

    <div class="grid">
      <% 
         List<Employer> WorkList = (List<Employer>) request.getAttribute("WorkList");
         if (WorkList != null && !WorkList.isEmpty()) {
             for (Employer emp : WorkList) {
      %>
      <article class="card" role="article" aria-labelledby="job-<%= emp.getId() %>">
        <div class="top">
          <div>
            <div class="name"><%= emp.getWorkType() %></div>
            <div class="meta">Posted by <strong><%= emp.getName() %></strong> — <span class="meta"><%= emp.getLocation() %></span></div>
          </div>
          <div class="badge">₹ <%= emp.getBudget() %></div>
        </div>

        <div class="details">
          <div class="row"><span class="label">Mobile</span><span class="value"><%= emp.getMobileNo() %></span></div>
          <div class="row"><span class="label">Date</span><span class="value"><%= emp.getJobDate() %></span></div>
          <div class="row"><span class="label">Job ID</span><span class="value"><%= emp.getId() %></span></div>
        </div>

        <div class="actions">
          <%-- Acceptjob.jsp receives id param; you can change to AcceptJobServlet if needed --%>
          <a class="btn btn-accept" href="Acceptjob.jsp?jobid=<%= emp.getId() %>">Accept Job</a>
         
        </div>
      </article>
      <% 
             } // end for
         } else {
      %>
      </div> <%-- close grid to avoid empty grid spacing --%>
      <div class="empty">
        <h3 style="color:#fff;margin-bottom:8px">No work found</h3>
        <p>There are currently no job requests. Try posting a job or check back later.</p>
        <div style="margin-top:14px">
          <a class="btn btn-accept" href="PostWork.jsp" style="text-decoration:none">Post a job</a>
          <a class="btn btn-view" href="home.html" style="text-decoration:none;margin-left:8px">Return home</a>
        </div>
      </div>
      <% } %>
  </main>

  <footer class="wrap" style="margin-top:36px;color:var(--muted-2);">
    <div style="display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap">
      <div>© Easy Hire Network • Built for communities</div>
      <div style="display:flex;gap:12px">
        <a href="home.html" style="color:var(--muted-2);text-decoration:none">Home</a>
        <a href="FindWork.jsp" style="color:var(--muted-2);text-decoration:none">Find Work</a>
      </div>
    </div>
  </footer>
</body>
</html>
