<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Gamers Arena Dashboard</title>
<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

@keyframes gradientShift {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

@keyframes neonPulse {
  0%, 100% { box-shadow: 0 0 20px rgba(0, 255, 136, 0.3); }
  50% { box-shadow: 0 0 40px rgba(0, 255, 136, 0.6), 0 0 60px rgba(255, 0, 255, 0.3); }
}

@keyframes float {
  0%, 100% { transform: translateY(0px); }
  50% { transform: translateY(-5px); }
}

body {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  background: linear-gradient(-45deg, #0a0e27, #1a1a2e, #16213e, #0f3460);
  background-size: 400% 400%;
  animation: gradientShift 15s ease infinite;
  min-height: 100vh;
}

.container {
  display: flex;
  min-height: 100vh;
}

/* Sidebar Styles */
.sidebar {
  width: 260px;
  background: rgba(20, 20, 40, 0.95);
  padding: 30px 0;
  box-shadow: 2px 0 20px rgba(0, 255, 136, 0.2);
  position: fixed;
  height: 100vh;
  overflow-y: auto;
  border-right: 2px solid rgba(0, 255, 136, 0.3);
}

.sidebar h2 {
  color: #00ff88;
  text-align: center;
  margin-bottom: 10px;
  font-size: 24px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 3px;
  text-shadow: 0 0 20px rgba(0, 255, 136, 0.5);
}

.sidebar .subtitle {
  text-align: center;
  color: #ff00ff;
  font-size: 12px;
  margin-bottom: 30px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 2px;
}

.nav {
  list-style: none;
}

.nav li {
  margin: 5px 0;
}

.nav a {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 14px 30px;
  color: rgba(255, 255, 255, 0.7);
  text-decoration: none;
  transition: all 0.3s ease;
  font-size: 15px;
  border-left: 4px solid transparent;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.nav a:hover,
.nav a.active {
  background: linear-gradient(90deg, rgba(0, 255, 136, 0.2) 0%, transparent 100%);
  color: #00ff88;
  border-left-color: #00ff88;
  text-shadow: 0 0 10px rgba(0, 255, 136, 0.5);
}

/* Main Content */
.main-content {
  flex: 1;
  margin-left: 260px;
  padding: 30px;
}

/* Topbar */
.topbar {
  background: rgba(20, 20, 40, 0.95);
  padding: 25px 30px;
  border-radius: 15px;
  margin-bottom: 30px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.3);
  border: 2px solid rgba(0, 255, 136, 0.3);
  animation: neonPulse 3s ease-in-out infinite;
}

.topbar h1 {
  color: #00ff88;
  font-size: 28px;
  margin-bottom: 15px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 2px;
  text-shadow: 0 0 20px rgba(0, 255, 136, 0.6);
}

.player-info {
  display: flex;
  gap: 20px;
  flex-wrap: wrap;
  font-size: 14px;
}

.info-item {
  display: flex;
  align-items: center;
  gap: 8px;
  color: rgba(255, 255, 255, 0.8);
  background: rgba(0, 255, 136, 0.1);
  padding: 10px 16px;
  border-radius: 8px;
  border: 1px solid rgba(0, 255, 136, 0.3);
  font-weight: 600;
}

.info-label {
  color: #00ff88;
  text-transform: uppercase;
  letter-spacing: 1px;
}

/* Dashboard Cards */
.cards {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
  gap: 20px;
  margin-bottom: 30px;
}

.card {
  background: rgba(20, 20, 40, 0.95);
  padding: 25px;
  border-radius: 15px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.2);
  transition: all 0.3s ease;
  position: relative;
  border: 2px solid rgba(0, 255, 136, 0.3);
  overflow: hidden;
}

.card::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 4px;
  background: linear-gradient(90deg, #00ff88, #ff00ff);
}

.card:hover {
  transform: translateY(-5px);
  box-shadow: 0 0 40px rgba(0, 255, 136, 0.4), 0 0 60px rgba(255, 0, 255, 0.2);
  border-color: #00ff88;
  animation: float 2s ease-in-out infinite;
}

.card h3 {
  color: #00ff88;
  font-size: 14px;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 2px;
  margin-bottom: 15px;
}

.card p {
  color: #ffffff;
  font-size: 32px;
  font-weight: 700;
  margin-top: 10px;
  text-shadow: 0 0 10px rgba(255, 255, 255, 0.3);
}

.card-subtitle {
  color: #ff00ff;
  font-size: 12px;
  margin-top: 8px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
}

/* Activity Section */
.activity {
  background: rgba(20, 20, 40, 0.95);
  padding: 30px;
  border-radius: 15px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.2);
  margin-bottom: 30px;
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.activity h2 {
  color: #00ff88;
  margin-bottom: 20px;
  font-size: 20px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 2px;
  text-shadow: 0 0 15px rgba(0, 255, 136, 0.5);
}

.activity ul {
  list-style: none;
}

.activity li {
  padding: 15px 20px;
  margin: 10px 0;
  background: rgba(0, 255, 136, 0.05);
  border-radius: 8px;
  color: rgba(255, 255, 255, 0.8);
  font-size: 14px;
  border-left: 4px solid #00ff88;
  transition: all 0.3s ease;
  font-weight: 600;
}

.activity li:hover {
  background: rgba(0, 255, 136, 0.15);
  transform: translateX(10px);
  border-left-color: #ff00ff;
  box-shadow: 0 0 20px rgba(0, 255, 136, 0.3);
}

/* Stats Section */
.stats-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 20px;
  margin-bottom: 30px;
}

.stat-card {
  background: rgba(20, 20, 40, 0.95);
  padding: 25px;
  border-radius: 15px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.2);
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.stat-card h3 {
  color: #00ff88;
  margin-bottom: 20px;
  font-size: 18px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 2px;
  text-shadow: 0 0 15px rgba(0, 255, 136, 0.5);
}

.stat-item {
  display: flex;
  justify-content: space-between;
  padding: 12px 0;
  border-bottom: 1px solid rgba(0, 255, 136, 0.2);
  font-size: 14px;
}

.stat-item:last-child {
  border-bottom: none;
}

.stat-label {
  color: rgba(255, 255, 255, 0.7);
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.stat-value {
  font-weight: 700;
  color: #ff00ff;
  font-size: 16px;
  text-shadow: 0 0 10px rgba(255, 0, 255, 0.5);
}

/* Responsive */
@media (max-width: 768px) {
  .sidebar {
    width: 70px;
    padding: 20px 0;
  }

  .sidebar h2,
  .sidebar .subtitle,
  .nav span {
    display: none;
  }

  .nav a {
    justify-content: center;
    padding: 14px;
  }

  .main-content {
    margin-left: 70px;
    padding: 20px;
  }

  .cards {
    grid-template-columns: 1fr;
  }
}
</style>
</head>
<body>

<div class="container">

  <!-- Sidebar -->
  <aside class="sidebar">
    <h2>Gamers Arena</h2>
    <p class="subtitle">Level Up Your Game</p>
    <ul class="nav">
      <li>
        <a href="dashboard.jsp" class="active">
          <span>Dashboard</span>
        </a>
      </li>
      <li>
        <a href="profile.jsp">
          <span>Profi   le</span>
        </a>
      </li>
      <li>
        <a href="performance.jsp">
          <span>Stats</span>
        </a>
      </li>
      <li>
        <a href="schedule.jsp">
          <span>Tournaments</span>
        </a>
      </li>
      <li>
        <a href="matches.jsp">
          <span>Matches</span>
        </a>
      </li>
      <li>
        <a href="messages.jsp">
          <span>Messages</span>
        </a>
      </li>
      <li>
        <a href="logout.jsp">
          <span>Logout</span>
        </a>
      </li>
    </ul>
  </aside>

  <!-- Main Content -->
  <main class="main-content">

    <!-- Topbar -->
    <header class="topbar">
      <%
        String mob, pass, playerName = "", playerAddr = "";
        int wins = 0, matches = 0, kills = 0;
        double kd = 0.0;

        mob = (String) session.getAttribute("smob");
        pass = (String) session.getAttribute("spass");

        String url = "jdbc:mysql://localhost:3306/aimlb";
        String user = "root";
        String password = "admin";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(url, user, password);
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM student WHERE mobile='" + mob + "'");

            if(rs.next()) {
                playerName = rs.getString("name");
                playerAddr = rs.getString("address");

                wins = 45;
                matches = 120;
                kills = 856;
                kd = 2.8;
            }
            conn.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
      %>

      <h1>Welcome, <%= playerName %></h1>

      <div class="player-info">
        <div class="info-item">
          <span class="info-label">Mobile:</span>
          <span><%= mob %></span>
        </div>
        <div class="info-item">
          <span class="info-label">Location:</span>
          <span><%= playerAddr %></span>
        </div>
        <div class="info-item">
          <span class="info-label">Rank:</span>
          <span>Diamond III</span>
        </div>
        <div class="info-item">
          <span class="info-label">K/D Ratio:</span>
          <span><%= kd %></span>
        </div>
      </div>
    </header>

    <!-- Dashboard Cards -->
    <section class="cards">
      <div class="card">
        <h3>Total Wins</h3>
        <p><%= wins %></p>
        <p class="card-subtitle">This Season</p>
      </div>

      <div class="card">
        <h3>Matches Played</h3>
        <p><%= matches %></p>
        <p class="card-subtitle">Total Games</p>
      </div>

      <div class="card">
        <h3>Total Kills</h3>
        <p><%= kills %></p>
        <p class="card-subtitle">All Time</p>
      </div>

      <div class="card">
        <h3>Next Tournament</h3>
        <p style="font-size: 16px;">Cyber Showdown</p>
        <p class="card-subtitle">26th Nov, 6:00 PM</p>
      </div>
    </section>

    <!-- Stats Grid -->
    <section class="stats-grid">
      <div class="stat-card">
        <h3>Season Stats</h3>
        <div class="stat-item">
          <span class="stat-label">Wins</span>
          <span class="stat-value"><%= wins %></span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Losses</span>
          <span class="stat-value"><%= matches - wins %></span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Win Rate</span>
          <span class="stat-value"><%= String.format("%.1f", (double)wins/matches*100) %>%</span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Total Kills</span>
          <span class="stat-value"><%= kills %></span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Hours Played</span>
          <span class="stat-value">342</span>
        </div>
      </div>

      <div class="stat-card">
        <h3>Leaderboard</h3>
        <div class="stat-item">
          <span class="stat-label">Global Rank</span>
          <span class="stat-value">#1,247</span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Regional Rank</span>
          <span class="stat-value">#89</span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Arena Points</span>
          <span class="stat-value">8,450</span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Win Streak</span>
          <span class="stat-value">7</span>
        </div>
        <div class="stat-item">
          <span class="stat-label">MVP Awards</span>
          <span class="stat-value">23</span>
        </div>
      </div>
    </section>

    <!-- Recent Activity -->
    <section class="activity">
      <h2>Recent Activity</h2>
      <ul>
        <li>Victory Royale! Dominated in Battle Royale with <%= kills > 0 ? "12" : "0" %> eliminations</li>
        <li>Tournament registration: Cyber Showdown Finals opens tomorrow</li>
        <li>Achievement unlocked: Diamond III rank reached!</li>
        <li>New gaming gear available in shop - Check it out</li>
        <li>Team scrimmage scheduled for Friday at 8:00 PM</li>
      </ul>
    </section>

  </main>
</div>

</body>
</html>