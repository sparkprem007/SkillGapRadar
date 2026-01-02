
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Find Work — Easy Hire</title>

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
      --shadow:0 14px 40px rgba(2,6,23,0.45);
    }

    * { box-sizing: border-box; margin: 0; padding: 0; }
    body {
      min-height: 100vh;
      font-family: 'Inter', system-ui, -apple-system, 'Segoe UI', Roboto, Arial;
      background:
        radial-gradient(900px 400px at 10% 10%, rgba(11,103,255,0.09), transparent 8%),
        radial-gradient(700px 350px at 90% 90%, rgba(111,211,255,0.04), transparent 10%),
        var(--bg-1);
      color: var(--muted);
      padding-bottom: 60px;
    }

    .wrap { max-width: var(--max-width); margin: 0 auto; padding: 28px; }

    /* Header */
    header{
      position: sticky;
      top: 16px;
      z-index: 50;
      backdrop-filter: blur(8px);
      background: linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));
      border-radius: 14px;
      padding: 10px 14px;
      margin: 12px 16px;
      box-shadow: var(--shadow);
    }
    .nav{
      display: flex;
      align-items: center;
      justify-content: space-between;
    }
    .brand{
      display: flex;
      align-items: center;
      gap: 12px;
      text-decoration: none;
      color: var(--muted);
    }
    .logo{
      width: 46px;
      height: 46px;
      border-radius: 10px;
      display: grid;
      place-items: center;
      background: linear-gradient(135deg, var(--accent-start), var(--accent-end));
      box-shadow: 0 8px 28px rgba(0,115,255,0.12);
      font-weight: 800;
      color: #021125;
      font-size: 18px;
    }
    nav ul{ list-style: none; display: flex; gap: 10px; }
    nav a{
      padding: 10px 14px;
      text-decoration: none;
      color: var(--muted);
      font-weight: 600;
      border-radius: 10px;
    }
    nav a:hover{
      background: var(--glass);
      transform: translateY(-4px);
      transition: 0.22s ease;
    }

    /* Content Box */
    .center-box{
      margin: 60px auto;
      max-width: 700px;
      text-align: center;
      background: var(--card);
      padding: 40px;
      border-radius: var(--radius);
      box-shadow: var(--shadow);
    }
    h1{
      color: #fff;
      margin-bottom: 20px;
      font-size: 26px;
    }
    .btn{
      background: linear-gradient(90deg, var(--accent-start), var(--accent-end));
      color: #021125;
      padding: 14px 22px;
      border-radius: 12px;
      text-decoration: none;
      font-weight: 700;
      display: inline-block;
      box-shadow: 0 8px 22px rgba(0,115,255,0.18);
    }
    .btn:hover{
      transform: scale(1.05);
      transition: 0.2s ease;
    }

    footer{
      margin-top: 40px;
      color: var(--muted-2);
      text-align: center;
    }
  </style>
</head>

<body>

<header>
  <div class="wrap nav">
      <a class="brand" href="home.html">
        <div class="logo">EH</div>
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
  <div class="center-box">
      <h1>Browse Available Work Posted by Employers</h1>
      <a href="FindWorkServlet?" class="btn">View All Available Work</a>
  </div>
</main>

<footer>
  © Easy Hire Network • Built for communities
</footer>

</body>
</html>
