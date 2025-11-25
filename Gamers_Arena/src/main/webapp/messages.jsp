<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Messages - Gamers Arena</title>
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

.nav a {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 14px 30px;
  color: rgba(255, 255, 255, 0.7);
  text-decoration: none;
  transition: all 0.3s ease;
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

.main-content {
  flex: 1;
  margin-left: 260px;
  padding: 30px;
}

.page-title {
  background: rgba(20, 20, 40, 0.95);
  padding: 25px 30px;
  border-radius: 15px;
  margin-bottom: 30px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.3);
  display: flex;
  justify-content: space-between;
  align-items: center;
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.page-title h1 {
  color: #00ff88;
  font-size: 32px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 3px;
  text-shadow: 0 0 20px rgba(0, 255, 136, 0.6);
}

.compose-btn {
  padding: 12px 28px;
  background: linear-gradient(135deg, #00ff88, #00cc6a);
  color: #0a0e27;
  border: 2px solid #00ff88;
  border-radius: 10px;
  font-size: 14px;
  font-weight: 700;
  cursor: pointer;
  transition: all 0.3s ease;
  text-transform: uppercase;
  letter-spacing: 2px;
  box-shadow: 0 0 20px rgba(0, 255, 136, 0.4);
}

.compose-btn:hover {
  transform: translateY(-3px);
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.6);
}

.messages-container {
  display: grid;
  grid-template-columns: 350px 1fr;
  gap: 20px;
  height: calc(100vh - 200px);
}

.messages-list {
  background: rgba(20, 20, 40, 0.95);
  border-radius: 15px;
  padding: 20px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.2);
  overflow-y: auto;
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.messages-list h3 {
  color: #00ff88;
  margin-bottom: 15px;
  font-size: 18px;
  padding-bottom: 15px;
  border-bottom: 2px solid rgba(0, 255, 136, 0.3);
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 2px;
  text-shadow: 0 0 15px rgba(0, 255, 136, 0.5);
}

.message-item {
  padding: 15px;
  border-radius: 10px;
  margin-bottom: 10px;
  cursor: pointer;
  transition: all 0.3s ease;
  border-left: 4px solid transparent;
  border: 1px solid rgba(0, 255, 136, 0.2);
}

.message-item:hover {
  background: rgba(0, 255, 136, 0.1);
  border-left-color: #00ff88;
  transform: translateX(5px);
}

.message-item.active {
  background: rgba(0, 255, 136, 0.2);
  border-left-color: #00ff88;
  border-color: #00ff88;
  box-shadow: 0 0 20px rgba(0, 255, 136, 0.3);
}

.message-item.unread {
  background: rgba(255, 0, 255, 0.1);
  border-color: rgba(255, 0, 255, 0.3);
}

.message-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 8px;
}

.avatar {
  width: 45px;
  height: 45px;
  border-radius: 50%;
  background: linear-gradient(135deg, #00ff88, #00cc6a);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #0a0e27;
  font-weight: 800;
  font-size: 18px;
  box-shadow: 0 0 15px rgba(0, 255, 136, 0.4);
}

.message-info {
  flex: 1;
}

.sender-name {
  font-weight: 700;
  color: #00ff88;
  font-size: 14px;
  margin-bottom: 3px;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.message-preview {
  color: rgba(255, 255, 255, 0.6);
  font-size: 13px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.message-time {
  font-size: 11px;
  color: rgba(255, 255, 255, 0.5);
  white-space: nowrap;
  font-weight: 600;
}

.unread-badge {
  width: 10px;
  height: 10px;
  background: #ff00ff;
  border-radius: 50%;
  margin-left: auto;
  box-shadow: 0 0 10px rgba(255, 0, 255, 0.6);
}

.chat-view {
  background: rgba(20, 20, 40, 0.95);
  border-radius: 15px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.2);
  display: flex;
  flex-direction: column;
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.chat-header {
  padding: 20px 25px;
  border-bottom: 2px solid rgba(0, 255, 136, 0.3);
  display: flex;
  align-items: center;
  gap: 15px;
}

.chat-header .avatar {
  width: 50px;
  height: 50px;
  font-size: 20px;
}

.chat-info h3 {
  color: #00ff88;
  font-size: 18px;
  margin-bottom: 3px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 1px;
  text-shadow: 0 0 15px rgba(0, 255, 136, 0.5);
}

.chat-status {
  color: rgba(255, 255, 255, 0.7);
  font-size: 13px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.chat-messages {
  flex: 1;
  padding: 25px;
  overflow-y: auto;
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.message-bubble {
  max-width: 70%;
  padding: 12px 18px;
  border-radius: 15px;
  font-size: 14px;
  line-height: 1.5;
  font-weight: 500;
}

.message-received {
  align-self: flex-start;
  background: rgba(0, 255, 136, 0.1);
  color: rgba(255, 255, 255, 0.9);
  border-bottom-left-radius: 5px;
  border: 1px solid rgba(0, 255, 136, 0.3);
}

.message-sent {
  align-self: flex-end;
  background: linear-gradient(135deg, #00ff88, #00cc6a);
  color: #0a0e27;
  border-bottom-right-radius: 5px;
  font-weight: 600;
  box-shadow: 0 0 15px rgba(0, 255, 136, 0.3);
}

.message-timestamp {
  font-size: 11px;
  color: rgba(255, 255, 255, 0.5);
  margin-top: 5px;
  display: block;
  font-weight: 600;
}

.message-sent .message-timestamp {
  color: rgba(10, 14, 39, 0.6);
}

.chat-input {
  padding: 20px 25px;
  border-top: 2px solid rgba(0, 255, 136, 0.3);
  display: flex;
  gap: 15px;
  align-items: center;
}

.chat-input input {
  flex: 1;
  padding: 12px 20px;
  border: 2px solid rgba(0, 255, 136, 0.3);
  border-radius: 25px;
  font-size: 14px;
  transition: all 0.3s ease;
  background: rgba(0, 255, 136, 0.05);
  color: #ffffff;
  font-weight: 600;
}

.chat-input input::placeholder {
  color: rgba(255, 255, 255, 0.4);
}

.chat-input input:focus {
  outline: none;
  border-color: #00ff88;
  background: rgba(0, 255, 136, 0.1);
  box-shadow: 0 0 20px rgba(0, 255, 136, 0.3);
}

.send-btn {
  width: 45px;
  height: 45px;
  background: linear-gradient(135deg, #00ff88, #00cc6a);
  color: #0a0e27;
  border: 2px solid #00ff88;
  border-radius: 50%;
  font-size: 18px;
  cursor: pointer;
  transition: all 0.3s ease;
  font-weight: 700;
  box-shadow: 0 0 20px rgba(0, 255, 136, 0.4);
}

.send-btn:hover {
  transform: scale(1.1);
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.6);
}

@media (max-width: 768px) {
  .sidebar {
    width: 70px;
  }
  .main-content {
    margin-left: 70px;
  }
  .messages-container {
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
      <li><a href="profile.jsp">Profile</a></li>
      <li><a href="performance.jsp">Stats</a></li>
      <li><a href="schedule.jsp">Tournaments</a></li>
      <li><a href="matches.jsp">Matches</a></li>
      <li><a href="messages.jsp" class="active">Messages</a></li>
      <li><a href="logout.jsp">Logout</a></li>
    </ul>
  </aside>

  <main class="main-content">
    <div class="page-title">
      <h1>Messages</h1>
      <button class="compose-btn">New Message</button>
    </div>

    <div class="messages-container">
      <div class="messages-list">
        <h3>Chats</h3>

        <div class="message-item active unread">
          <div class="message-header">
            <div class="avatar">C</div>
            <div class="message-info">
              <div class="sender-name">Coach Mike</div>
              <div class="message-preview">Great clutch play today! Keep it up...</div>
            </div>
            <div>
              <div class="message-time">10:30 AM</div>
              <div class="unread-badge"></div>
            </div>
          </div>
        </div>

        <div class="message-item unread">
          <div class="message-header">
            <div class="avatar">T</div>
            <div class="message-info">
              <div class="sender-name">Team Squad</div>
              <div class="message-preview">Practice session at 8 PM tonight!</div>
            </div>
            <div>
              <div class="message-time">9:45 AM</div>
              <div class="unread-badge"></div>
            </div>
          </div>
        </div>

        <div class="message-item">
          <div class="message-header">
            <div class="avatar">M</div>
            <div class="message-info">
              <div class="sender-name">Manager Alex</div>
              <div class="message-preview">Tournament registration closes soon</div>
            </div>
            <div class="message-time">Yesterday</div>
          </div>
        </div>

        <div class="message-item">
          <div class="message-header">
            <div class="avatar">S</div>
            <div class="message-info">
              <div class="sender-name">Sponsor Team</div>
              <div class="message-preview">New gaming gear shipment arrived</div>
            </div>
            <div class="message-time">Yesterday</div>
          </div>
        </div>

        <div class="message-item">
          <div class="message-header">
            <div class="avatar">P</div>
            <div class="message-info">
              <div class="sender-name">ProGamer_X</div>
              <div class="message-preview">Want to join our scrim later?</div>
            </div>
            <div class="message-time">2 days ago</div>
          </div>
        </div>

        <div class="message-item">
          <div class="message-header">
            <div class="avatar">D</div>
            <div class="message-info">
              <div class="sender-name">DarkSniper</div>
              <div class="message-preview">Thanks for carrying that match!</div>
            </div>
            <div class="message-time">3 days ago</div>
          </div>
        </div>

        <div class="message-item">
          <div class="message-header">
            <div class="avatar">A</div>
            <div class="message-info">
              <div class="sender-name">Admin Team</div>
              <div class="message-preview">Your rank has been updated</div>
            </div>
            <div class="message-time">1 week ago</div>
          </div>
        </div>
      </div>

      <div class="chat-view">
        <div class="chat-header">
          <div class="avatar">C</div>
          <div class="chat-info">
            <h3>Coach Mike</h3>
            <div class="chat-status">Online</div>
          </div>
        </div>

        <div class="chat-messages">
          <div class="message-bubble message-received">
            Hey! I watched your gameplay in today's tournament. You were absolutely incredible!
            <span class="message-timestamp">9:15 AM</span>
          </div>

          <div class="message-bubble message-received">
            That 1v4 clutch in the final round was phenomenal. Your game sense is improving rapidly.
            <span class="message-timestamp">9:16 AM</span>
          </div>

          <div class="message-bubble message-sent">
            Thanks Coach! I've been grinding aim training every day.
            <span class="message-timestamp">9:20 AM</span>
          </div>

          <div class="message-bubble message-sent">
            The team coordination was on point today.
            <span class="message-timestamp">9:20 AM</span>
          </div>

          <div class="message-bubble message-received">
            Absolutely! I want to see the same energy in tonight's practice. We have the regional finals coming up against Phoenix Squad.
            <span class="message-timestamp">9:25 AM</span>
          </div>

          <div class="message-bubble message-sent">
            For sure! I'll be online at 8 PM sharp. Ready to give 100%!
            <span class="message-timestamp">9:27 AM</span>
          </div>

          <div class="message-bubble message-received">
            Perfect! Also, we need to work on your positioning in late-game scenarios. I'll share some VOD reviews tonight.
            <span class="message-timestamp">10:30 AM</span>
          </div>
        </div>

        <div class="chat-input">
          <input type="text" placeholder="Type your message here...">
          <button class="send-btn">Send</button>
        </div>
      </div>
    </div>
  </main>
</div>

</body>
</html>