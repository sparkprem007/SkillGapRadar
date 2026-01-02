<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Post Work — Easy Hire</title>

  <!-- Inter font (same as home) -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800&display=swap" rel="stylesheet">

  <style>
    :root{
      --bg-1: #0f1724;
      --accent-start: #00b7ff;
      --accent-end: #0072ff;
      --card: rgba(255,255,255,0.04);
      --muted: rgba(230,238,248,0.9);
      --muted-2: rgba(230,238,248,0.75);
      --glass: rgba(255,255,255,0.06);
      --radius: 12px;
      --max-width: 1100px;
      --pad: 20px;
      --shadow: 0 14px 40px rgba(2,6,23,0.45);
    }

    /* Reset */
    *,*::before,*::after{box-sizing:border-box;margin:0;padding:0}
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

    /* Header (same look as home) */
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

    /* Page layout */
    .page {
      display:grid;
      grid-template-columns: 1fr 360px;
      gap:28px;
      margin:36px 16px;
      align-items:start;
    }

    /* Form card */
    .form-card{
      background:linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));
      padding:28px;border-radius:14px;box-shadow:var(--shadow);
    }
    .form-card h1{
      font-size:22px;color:#fff;margin-bottom:8px;
    }
    .form-card p.lead{color:var(--muted-2);margin-bottom:20px}

    form .row{display:flex;gap:12px;flex-wrap:wrap}
    label{
      display:block;font-weight:600;margin-bottom:8px;color:var(--muted-2);font-size:14px
    }

    /* Inputs */
    input[type="text"], input[type="tel"], input[type="date"], select, textarea {
      width:100%;
      padding:12px 14px;border-radius:10px;border:1px solid rgba(255,255,255,0.06);
      background:rgba(255,255,255,0.02);color:var(--muted);font-size:14px;
      outline:none;transition:box-shadow .15s ease,transform .08s ease;
    }
    input:focus, select:focus, textarea:focus{
      box-shadow:0 6px 20px rgba(0,115,255,0.12);
      transform:translateY(-1px);
      border-color: rgba(0,183,255,0.18);
    }

    .field{margin-bottom:16px}
    .two-col{display:grid;grid-template-columns:1fr 1fr;gap:12px}
    .full{grid-column:1/-1}

    /* Worktype checkboxes styled */
    .worktype-box{display:flex;flex-wrap:wrap;gap:10px}
    .chip{
      display:inline-flex;align-items:center;gap:10px;padding:10px 12px;border-radius:999px;
      background:rgba(255,255,255,0.02);border:1px solid rgba(255,255,255,0.04);
      cursor:pointer;font-weight:600;color:var(--muted-2);user-select:none;
      transition:transform .12s ease,box-shadow .12s ease,background .12s ease;
    }
    .chip input{appearance:none;position:absolute;opacity:0;pointer-events:none}
    .chip:active{transform:translateY(1px)}
    /* checked style via :has for modern browsers - fallback uses .checked class via JS below */
    .chip:has(input:checked), .chip.checked {
      background:linear-gradient(90deg,var(--accent-start),var(--accent-end));
      color:#001a33;box-shadow:0 10px 30px rgba(0,115,255,0.14);
      border:1px solid rgba(0,0,0,0.06);
    }

    /* Submit button */
    .actions{display:flex;gap:12px;align-items:center;margin-top:8px}
    .btn{display:inline-flex;align-items:center;gap:10px;padding:12px 18px;border-radius:12px;font-weight:700;text-decoration:none;cursor:pointer}
    .btn-primary{background:linear-gradient(90deg,var(--accent-start),var(--accent-end));color:#021125;box-shadow:0 10px 30px rgba(0,115,255,0.18);border:none}
    .btn-ghost{background:transparent;border:1px solid rgba(255,255,255,0.06);color:var(--muted)}

    /* Right panel (quick actions) */
    .panel{background:var(--card);padding:20px;border-radius:12px}
    .panel h3{font-size:16px;margin-bottom:12px;color:#fff}
    .quick-links{display:flex;flex-direction:column;gap:10px}
    .quick-links a{padding:10px;border-radius:10px;text-decoration:none;background:linear-gradient(180deg, rgba(255,255,255,0.02), transparent);color:var(--muted);font-weight:600}

    .note{font-size:13px;color:var(--muted-2);margin-top:8px}

    /* tiny validation hint */
    .hint{font-size:13px;color:rgba(255,125,125,0.95);display:none;margin-top:6px}

    /* responsive */
    @media (max-width:980px){
      .page{grid-template-columns:1fr}
    }
    @media (max-width:640px){
      .two-col{grid-template-columns:1fr}
      .logo{width:40px;height:40px}
      header{margin:8px}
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

  <main class="wrap page">
    <!-- left: form -->
    <section class="form-card" aria-labelledby="postwork-heading">
      <h1 id="postwork-heading">Employer — Post a Work</h1>
      <p class="lead">Share job details clearly to get faster responses. All fields are validated before sending.</p>

      <!-- The form submits to the servlet's doPost -->
      <form action="PostWorkServlet" method="post" accept-charset="UTF-8" onsubmit="return result(event)" novalidate>
        <div class="row">
          <div class="field full">
            <label for="name">Full name</label>
            <input type="text" id="name" name="name" autocomplete="name" placeholder="e.g. Rahul Patil" />
            <div class="hint" id="hint-name">Name can't be blank</div>
          </div>

          <div class="field two-col full">
            <div>
              <label for="mobileno">Mobile number</label>
              <input type="tel" id="mobileno" name="mobileno" pattern="\d{10}" inputmode="numeric" placeholder="10 digit mobile" />
              <div class="hint" id="hint-mobile">Enter a valid 10-digit number</div>
            </div>

            <div>
              <label for="location">Location</label>
              <select id="location" name="location" required>
                <option value="">-- Select --</option>
                <option>Amravati</option>
                <option>Yavatmal</option>
                <option>Nagpur</option>
                <option>Wardha</option>
              </select>
              <div class="hint" id="hint-location">Please select a location</div>
            </div>
          </div>

          <div class="field full">
            <label>Work type</label>
            <div class="worktype-box" id="worktype-box" role="group" aria-label="Work types">
              <label class="chip"><input type="checkbox" name="worktype" value="Plumbing" /> Plumbing</label>
              <label class="chip"><input type="checkbox" name="worktype" value="Painting" /> Painting</label>
              <label class="chip"><input type="checkbox" name="worktype" value="Cleaning" /> Cleaning</label>
              <label class="chip"><input type="checkbox" name="worktype" value="Carpenter" /> Carpenter</label>
              <label class="chip"><input type="checkbox" name="worktype" value="Other" /> Other</label>
            </div>
            <div class="hint" id="hint-worktype">Select at least one work type</div>
          </div>

          <div class="field full">
            <label for="budget">Budget / Estimated Pay</label>
            <input type="text" id="budget" name="budget" placeholder="e.g. 1500 (per day) or 5000 (project)" />
            <div class="hint" id="hint-budget">Budget is required</div>
          </div>

          <div class="field full">
            <label for="date">Date</label>
            <input type="date" id="date" name="date" />
            <div class="hint" id="hint-date">Please select a date</div>
          </div>

          <div class="actions full">
            <button type="submit" class="btn btn-primary">Submit job</button>
            <button type="reset" class="btn btn-ghost" onclick="clearHints()">Reset</button>
            <div class="note">Tip: Clear details + fair budget = more responses.</div>
          </div>
        </div>
      </form>
    </section>

    <!-- right: quick panel -->
    <aside class="panel" aria-labelledby="quick-actions">
      <h3 id="quick-actions">Quick actions</h3>
      <div class="quick-links">
        <a href="PostWork.jsp">Create a new job posting</a>
        <a href="FindWork.jsp">Browse available work</a>
      </div>

      <div style="margin-top:18px;font-size:13px;color:var(--muted-2)">
        <strong>Note:</strong> We recommend adding an expected budget to attract more workers.
      </div>
    </aside>
  </main>

  <script>
    // small helper to toggle .checked class on chip labels for browsers that don't support :has
    document.querySelectorAll('.chip').forEach(function(chip){
      const cb = chip.querySelector('input[type="checkbox"]');
      cb.addEventListener('change', function(){
        if(cb.checked) chip.classList.add('checked'); else chip.classList.remove('checked');
      });
      // initialize if pre-checked
      if(cb.checked) chip.classList.add('checked');
    });

    function clearHints() {
      document.querySelectorAll('.hint').forEach(h=>h.style.display='none');
      document.querySelectorAll('.chip').forEach(c=>c.classList.remove('checked'));
    }

    function showHint(id, show=true){
      const el = document.getElementById(id);
      if(!el) return;
      el.style.display = show ? 'block' : 'none';
    }

    function result(e){
      // client-side validation
      // If called onsubmit, e may be the event. If validation fails, prevent submit.
      let name = document.getElementById('name').value.trim();
      let mobileno = document.getElementById('mobileno').value.trim();
      let worktype = document.querySelectorAll('input[name="worktype"]:checked');
      let location = document.getElementById('location').value;
      let budget = document.getElementById('budget').value.trim();
      let date = document.getElementById('date').value;

      // hide all hints first
      clearHints();

      if(name === ""){
        showHint('hint-name', true);
        document.getElementById('name').focus();
        if(e) e.preventDefault();
        return false;
      }
      if(mobileno === "" || !/^\d{10}$/.test(mobileno)){
        showHint('hint-mobile', true);
        document.getElementById('mobileno').focus();
        if(e) e.preventDefault();
        return false;
      }
      if(worktype.length === 0){
        showHint('hint-worktype', true);
        if(e) e.preventDefault();
        return false;
      }
      if(location === ""){
        showHint('hint-location', true);
        document.getElementById('location').focus();
        if(e) e.preventDefault();
        return false;
      }
      if(budget === ""){
        showHint('hint-budget', true);
        document.getElementById('budget').focus();
        if(e) e.preventDefault();
        return false;
      }
      if(date === ""){
        showHint('hint-date', true);
        document.getElementById('date').focus();
        if(e) e.preventDefault();
        return false;
      }

      // passed — allow submit
      return true;
    }
  </script>
</body>
</html>
