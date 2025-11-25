<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Logging Out - Gamers Arena</title>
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
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 20px;
}

.logout-container {
  background: rgba(20, 20, 40, 0.95);
  border-radius: 25px;
  box-shadow: 0 0 50px rgba(0, 255, 136, 0.3), 0 0 100px rgba(255, 0, 255, 0.2);
  padding: 50px 40px;
  max-width: 450px;
  width: 100%;
  text-align: center;
  border: 2px solid rgba(0, 255, 136, 0.3);
  animation: fadeIn 0.5s ease-out;
  position: relative;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: scale(0.9);
  }
  to {
    opacity: 1;
    transform: scale(1);
  }
}

.logout-container::before,
.logout-container::after {
  content: '';
  position: absolute;
  width: 20px;
  height: 20px;
  border: 3px solid #00ff88;
}

.logout-container::before {
  top: 10px;
  left: 10px;
  border-right: none;
  border-bottom: none;
}

.logout-container::after {
  bottom: 10px;
  right: 10px;
  border-left: none;
  border-top: none;
}

.logout-icon {
  font-size: 80px;
  margin-bottom: 20px;
  color: #00ff88;
  text-shadow: 0 0 30px rgba(0, 255, 136, 0.6);
  animation: pulse 2s ease-in-out infinite;
}

@keyframes pulse {
  0%, 100% {
    transform: scale(1);
    opacity: 1;
  }
  50% {
    transform: scale(1.1);
    opacity: 0.8;
  }
}

h2 {
  color: #00ff88;
  font-size: 32px;
  margin-bottom: 15px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 3px;
  text-shadow: 0 0 20px rgba(0, 255, 136, 0.6);
}

p {
  color: rgba(255, 255, 255, 0.8);
  font-size: 16px;
  margin-bottom: 30px;
  line-height: 1.6;
  font-weight: 600;
}

.spinner {
  width: 60px;
  height: 60px;
  border: 5px solid rgba(0, 255, 136, 0.2);
  border-top: 5px solid #00ff88;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin: 20px auto;
  box-shadow: 0 0 20px rgba(0, 255, 136, 0.4);
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

.message {
  color: #ff00ff;
  font-size: 14px;
  font-weight: 700;
  margin-top: 20px;
  text-transform: uppercase;
  letter-spacing: 2px;
  text-shadow: 0 0 15px rgba(255, 0, 255, 0.6);
}

.footer-note {
  margin-top: 30px;
  padding-top: 20px;
  border-top: 2px solid rgba(0, 255, 136, 0.2);
  color: rgba(255, 255, 255, 0.6);
  font-size: 13px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
}
</style>
</head>
<body>

<div class="logout-container">
  <div class="logout-icon">GG</div>
  <h2>Logging Out</h2>
  <p>Thanks for gaming with us! Your session is being safely terminated.</p>

  <div class="spinner"></div>

  <p class="message">Redirecting to login page</p>

  <div class="footer-note">
    See you in the arena soon
  </div>
</div>

<%
  session.invalidate();
  response.setHeader("Refresh", "2; URL=login.jsp");
%>

</body>
</html>