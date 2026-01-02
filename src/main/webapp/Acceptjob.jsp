<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Accept Job - Easy Hire</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800&display=swap" rel="stylesheet">

  <style>
    :root{
      --bg-1: #0f1724; /* deep navy */
      --accent-start: #00b7ff;
      --accent-end: #0072ff;
      --card: rgba(255,255,255,0.04);
      --muted: rgba(230,238,248,0.90);
      --muted-2: rgba(230,238,248,0.75);
      --glass: rgba(255,255,255,0.06);
      --radius: 12px;
      --max-width: 1100px;
      --container-padding: 28px;
      --shadow-1: 0 10px 30px rgba(2,6,23,0.5);
    }

    /* Reset + sensible defaults */
    *,*::before,*::after{box-sizing:border-box;margin:0;padding:0}
    html,body{height:100%}
    body{
      font-family: 'Inter', system-ui, -apple-system, 'Segoe UI', Roboto, Arial;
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

    /* Layout container */
    .wrap{max-width:var(--max-width);margin:0 auto;padding:var(--container-padding)}

    /* Header */
    header{
      position:sticky;top:16px;z-index:50;backdrop-filter: blur(8px);
      background: linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));
      border-radius:14px;padding:10px 14px;margin:12px 16px;box-shadow:var(--shadow-1);
    }

    .nav{display:flex;align-items:center;justify-content:space-between;gap:12px}
    .brand{display:flex;align-items:center;gap:12px;text-decoration:none;color:var(--muted)}
    .logo{
      width:46px;height:46px;border-radius:10px;display:grid;place-items:center;
      background:linear-gradient(135deg,var(--accent-start),var(--accent-end));
      box-shadow:0 8px 28px rgba(0,115,255,0.12);
      font-weight:800;color:#021125;font-size:18px
    }
    .brand h1{font-size:16px;letter-spacing:0.2px}
    .brand p{font-size:12px;color:var(--muted-2);margin-top:2px}

    nav ul{display:flex;gap:8px;list-style:none;align-items:center}
    nav a{display:inline-block;padding:10px 14px;border-radius:10px;text-decoration:none;color:var(--muted);font-weight:600}
    nav a:hover, nav a:focus{background:var(--glass);transform:translateY(-4px);transition:all .22s ease;outline:none}

    /* Accept form card */
    .center-stage{
      display:flex;
      justify-content:center;
      align-items:flex-start;
      margin:40px 16px;
    }

    .card {
      width: 420px;
      background: linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));
      padding: 26px 28px;
      border-radius: var(--radius);
      box-shadow: 0 18px 50px rgba(2,6,23,0.45);
    }

    .card h2{
      color: #fff;
      margin-bottom: 12px;
      font-size: 20px;
    }

    .card p.note{
      color: var(--muted-2);
      margin-bottom: 18px;
      font-size: 14px;
    }

    label {
      font-size: 13px;
      color: var(--muted);
      display:block;
      margin-bottom:6px;
      font-weight:600;
    }

    input[type="text"] {
      width:100%;
      padding:12px 14px;
      border-radius:10px;
      border:1px solid rgba(255,255,255,0.06);
      background: rgba(255,255,255,0.02);
      color:var(--muted);
      font-size:14px;
      margin-bottom:14px;
    }

    input[type="text"]::placeholder{color:rgba(230,238,248,0.55)}
    input[type="text"]:focus{
      outline:none;
      box-shadow: 0 6px 20px rgba(0,115,255,0.10);
      border-color: var(--accent-start);
    }

    .btn {
      width:100%;
      display:inline-flex;
      justify-content:center;
      align-items:center;
      gap:10px;
      padding:12px 16px;
      border-radius:10px;
      border:none;
      cursor:pointer;
      font-weight:700;
      background: linear-gradient(90deg,var(--accent-start),var(--accent-end));
      color:white;
      box-shadow:0 10px 30px rgba(0,115,255,0.18);
      font-size:15px;
    }

    .muted-note { color: var(--muted-2); font-size:13px; margin-top:10px; text-align:center; }

    /* Responsive tweaks */
    @media (max-width:640px){
      .card{width:92%}
      .brand p{display:none}
      header{margin:8px}
    }
  </style>

</head>
<body>
  <header>
    <div class="wrap nav">
      <a class="brand" href="#">
        <div class="logo">EH</div>
        <div>
          <h1>Easy Hire</h1>
          <p>Connect employers & workers — fast</p>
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

  <main class="center-stage wrap">
    <div class="card" role="region" aria-labelledby="accept-heading">
      <h2 id="accept-heading">Accept Job</h2>
      <p class="note">Enter worker details below to accept the job. Mobile should be 10 digits.</p>
     
      
      <form action="AcceptJobServlet" method="post" novalidate>
           <% int jobid=Integer.parseInt(request.getParameter("jobid"));%>
           
          <input type="hidden" name="jobid" value="<%=jobid%>" /> 
          
        <label for="name">Worker Name</label>
        <input id="name" name="name" type="text" required placeholder="e.g., prem wankhade" />

        <label for="mobileno">Worker Mobile</label>
        <input id="mobileno" name="mobileno" type="text" required pattern="[0-9]{10}" placeholder="10 digit mobile" />

        <button type="submit" class="btn">Confirm Accept</button>
      </form>

      <div class="muted-note">You will be notified when the worker is added.</div>
    </div>
  </main>

  <footer class="wrap" style="margin-top:40px;color:var(--muted-2);text-align:center;font-size:13px;">
    © Easy Hire Network • Built for communities
  </footer>
</body>
</html>
