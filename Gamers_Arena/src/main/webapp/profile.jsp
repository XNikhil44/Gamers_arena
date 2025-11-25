<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Player Profile - Gamers Arena</title>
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

/* Sidebar */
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

.profile-header {
  background: rgba(20, 20, 40, 0.95);
  padding: 30px;
  border-radius: 15px;
  margin-bottom: 30px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.3);
  display: flex;
  gap: 30px;
  align-items: center;
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.profile-avatar {
  width: 120px;
  height: 120px;
  border-radius: 50%;
  background: linear-gradient(135deg, #00ff88, #00cc6a);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 48px;
  color: #0a0e27;
  font-weight: 800;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.6);
  border: 3px solid rgba(0, 255, 136, 0.5);
}

.profile-info h1 {
  color: #00ff88;
  font-size: 32px;
  margin-bottom: 10px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 2px;
  text-shadow: 0 0 20px rgba(0, 255, 136, 0.6);
}

.profile-info p {
  color: rgba(255, 255, 255, 0.8);
  font-size: 16px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.profile-badges {
  display: flex;
  gap: 10px;
  margin-top: 15px;
  flex-wrap: wrap;
}

.badge {
  background: rgba(0, 255, 136, 0.2);
  padding: 6px 14px;
  border-radius: 20px;
  font-size: 12px;
  color: #00ff88;
  border: 1px solid rgba(0, 255, 136, 0.4);
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.profile-content {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
}

.info-card {
  background: rgba(20, 20, 40, 0.95);
  padding: 25px;
  border-radius: 15px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.2);
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.info-card h3 {
  color: #00ff88;
  margin-bottom: 20px;
  font-size: 20px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 2px;
  text-shadow: 0 0 15px rgba(0, 255, 136, 0.5);
}

.info-item {
  display: flex;
  justify-content: space-between;
  padding: 12px 0;
  border-bottom: 1px solid rgba(0, 255, 136, 0.2);
}

.info-item:last-child {
  border-bottom: none;
}

.info-label {
  color: rgba(255, 255, 255, 0.7);
  font-size: 14px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.info-value {
  color: #ff00ff;
  font-weight: 700;
  font-size: 14px;
  text-shadow: 0 0 10px rgba(255, 0, 255, 0.5);
}

.edit-btn {
  background: linear-gradient(135deg, #00ff88, #00cc6a);
  color: #0a0e27;
  border: 2px solid #00ff88;
  padding: 12px 28px;
  border-radius: 10px;
  font-size: 14px;
  font-weight: 700;
  cursor: pointer;
  margin-top: 15px;
  transition: all 0.3s ease;
  text-transform: uppercase;
  letter-spacing: 2px;
  box-shadow: 0 0 20px rgba(0, 255, 136, 0.4);
}

.edit-btn:hover {
  transform: translateY(-3px);
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.6), 0 5px 25px rgba(0, 255, 136, 0.4);
  background: linear-gradient(135deg, #00ffaa, #00ff88);
}

@media (max-width: 768px) {
  .sidebar {
    width: 70px;
  }
  .main-content {
    margin-left: 70px;
  }
  .profile-content {
    grid-template-columns: 1fr;
  }
}
</style>
</head>
<body>

<div class="container">
  <aside class="sidebar">
    <h2>Gamers Arena</h2>
    <p class="subtitle">Level Up Your Game</p>
    <ul class="nav">
      <li><a href="dashboard.jsp">Dashboard</a></li>
      <li><a href="profile.jsp" class="active">Profile</a></li>
      <li><a href="performance.jsp">Stats</a></li>
      <li><a href="schedule.jsp">Tournaments</a></li>
      <li><a href="matches.jsp">Matches</a></li>
      <li><a href="messages.jsp">Messages</a></li>
      <li><a href="logout.jsp">Logout</a></li>
    </ul>
  </aside>

  <main class="main-content">
    <%
      String mob = (String) session.getAttribute("smob");
      String playerName = "", address = "";

      try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/aimlb", "root", "admin");
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT * FROM student WHERE mobile='" + mob + "'");

        if(rs.next()) {
          playerName = rs.getString("name");
          address = rs.getString("address");
        }
        conn.close();
      } catch(Exception e) {
        out.println("Error: " + e.getMessage());
      }
    %>

    <div class="profile-header">
      <div class="profile-avatar">
        <%= playerName != null && playerName.length() > 0 ? playerName.charAt(0) : "G" %>
      </div>
      <div class="profile-info">
        <h1><%= playerName != null && !playerName.isEmpty() ? playerName : "Guest" %></h1>
        <p>Pro Gamer | Diamond III Rank</p>
        <div class="profile-badges">
          <span class="badge">Active</span>
          <span class="badge">5 Tournaments</span>
          <span class="badge">856 Kills</span>
          <span class="badge">MVP x3</span>
        </div>
      </div>
    </div>

    <div class="profile-content">
      <div class="info-card">
        <h3>Personal Info</h3>
        <div class="info-item">
          <span class="info-label">Gamer Tag</span>
          <span class="info-value"><%= playerName %></span>
        </div>
        <div class="info-item">
          <span class="info-label">Mobile</span>
          <span class="info-value"><%= mob %></span>
        </div>
        <div class="info-item">
          <span class="info-label">Location</span>
          <span class="info-value"><%= address %></span>
        </div>
        <div class="info-item">
          <span class="info-label">Member Since</span>
          <span class="info-value">Jan 2024</span>
        </div>
        <div class="info-item">
          <span class="info-label">Account Type</span>
          <span class="info-value">Premium</span>
        </div>
        <div class="info-item">
          <span class="info-label">Status</span>
          <span class="info-value">Online</span>
        </div>
        <button class="edit-btn">Edit Profile</button>
      </div>

      <div class="info-card">
        <h3>Gaming Details</h3>
        <div class="info-item">
          <span class="info-label">Main Game</span>
          <span class="info-value">Battle Royale</span>
        </div>
        <div class="info-item">
          <span class="info-label">Current Rank</span>
          <span class="info-value">Diamond III</span>
        </div>
        <div class="info-item">
          <span class="info-label">Arena Points</span>
          <span class="info-value">8,450</span>
        </div>
        <div class="info-item">
          <span class="info-label">Global Rank</span>
          <span class="info-value">#1,247</span>
        </div>
        <div class="info-item">
          <span class="info-label">Regional Rank</span>
          <span class="info-value">#89</span>
        </div>
        <div class="info-item">
          <span class="info-label">Play Style</span>
          <span class="info-value">Aggressive</span>
        </div>
      </div>

      <div class="info-card">
        <h3>Career Stats</h3>
        <div class="info-item">
          <span class="info-label">Total Matches</span>
          <span class="info-value">120</span>
        </div>
        <div class="info-item">
          <span class="info-label">Wins</span>
          <span class="info-value">45</span>
        </div>
        <div class="info-item">
          <span class="info-label">Win Rate</span>
          <span class="info-value">37.5%</span>
        </div>
        <div class="info-item">
          <span class="info-label">Total Kills</span>
          <span class="info-value">856</span>
        </div>
        <div class="info-item">
          <span class="info-label">K/D Ratio</span>
          <span class="info-value">2.8</span>
        </div>
        <div class="info-item">
          <span class="info-label">Hours Played</span>
          <span class="info-value">342</span>
        </div>
      </div>

      <div class="info-card">
        <h3>Achievements</h3>
        <div class="info-item">
          <span class="info-label">Cyber Showdown</span>
          <span class="info-value">Winner 2024</span>
        </div>
        <div class="info-item">
          <span class="info-label">Top Fragger</span>
          <span class="info-value">Oct 2024</span>
        </div>
        <div class="info-item">
          <span class="info-label">Win Streak</span>
          <span class="info-value">7 Games</span>
        </div>
        <div class="info-item">
          <span class="info-label">MVP Awards</span>
          <span class="info-value">23 Times</span>
        </div>
        <div class="info-item">
          <span class="info-label">Double Digits</span>
          <span class="info-value">15 Matches</span>
        </div>
        <div class="info-item">
          <span class="info-label">Clutch Master</span>
          <span class="info-value">Unlocked</span>
        </div>
      </div>
    </div>
  </main>
</div>

</body>
</html>