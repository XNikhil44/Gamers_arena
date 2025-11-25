<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Gamers Arena - Login</title>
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

    @keyframes neonGlow {
      0%, 100% { text-shadow: 0 0 10px #00ff88, 0 0 20px #00ff88, 0 0 30px #00ff88; }
      50% { text-shadow: 0 0 20px #00ff88, 0 0 30px #00ff88, 0 0 40px #00ff88, 0 0 50px #00ff88; }
    }

    @keyframes float {
      0%, 100% { transform: translateY(0px); }
      50% { transform: translateY(-10px); }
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
      position: relative;
      overflow: hidden;
    }

    body::before {
      content: '';
      position: absolute;
      width: 200%;
      height: 200%;
      background-image:
        radial-gradient(circle, rgba(0, 255, 136, 0.1) 1px, transparent 1px),
        radial-gradient(circle, rgba(255, 0, 255, 0.1) 1px, transparent 1px);
      background-size: 50px 50px, 80px 80px;
      background-position: 0 0, 40px 40px;
      animation: float 20s linear infinite;
    }

    .container {
      background: rgba(20, 20, 40, 0.9);
      border-radius: 25px;
      box-shadow: 0 0 50px rgba(0, 255, 136, 0.3), 0 0 100px rgba(255, 0, 255, 0.2);
      padding: 40px;
      max-width: 450px;
      width: 100%;
      position: relative;
      border: 2px solid rgba(0, 255, 136, 0.3);
      animation: slideIn 0.5s ease-out;
    }

    @keyframes slideIn {
      from {
        opacity: 0;
        transform: translateY(-30px) scale(0.9);
      }
      to {
        opacity: 1;
        transform: translateY(0) scale(1);
      }
    }

    .container::before,
    .container::after {
      content: '';
      position: absolute;
      width: 20px;
      height: 20px;
      border: 3px solid #00ff88;
    }

    .container::before {
      top: 10px;
      left: 10px;
      border-right: none;
      border-bottom: none;
    }

    .container::after {
      bottom: 10px;
      right: 10px;
      border-left: none;
      border-top: none;
    }

    .header {
      text-align: center;
      margin-bottom: 35px;
    }

    .header h2 {
      color: #00ff88;
      font-size: 32px;
      margin-bottom: 10px;
      font-weight: 800;
      text-transform: uppercase;
      letter-spacing: 3px;
      animation: neonGlow 2s ease-in-out infinite;
    }

    .header p {
      color: #ff00ff;
      font-size: 12px;
      font-weight: 600;
      letter-spacing: 2px;
      text-transform: uppercase;
    }

    .welcome-text {
      text-align: center;
      color: rgba(255, 255, 255, 0.8);
      margin-bottom: 30px;
      font-size: 15px;
      font-weight: 600;
    }

    .error-message {
      background: rgba(255, 0, 100, 0.2);
      color: #ff0064;
      padding: 12px;
      border-radius: 8px;
      margin-bottom: 20px;
      text-align: center;
      font-weight: 700;
      border: 1px solid rgba(255, 0, 100, 0.4);
      text-transform: uppercase;
      letter-spacing: 1px;
      box-shadow: 0 0 20px rgba(255, 0, 100, 0.3);
    }

    .form-group {
      margin-bottom: 20px;
      position: relative;
    }

    label {
      display: block;
      color: #00ff88;
      font-weight: 700;
      margin-bottom: 8px;
      font-size: 14px;
      text-transform: uppercase;
      letter-spacing: 1px;
    }

    .input-wrapper {
      position: relative;
    }

    input[type="text"],
    input[type="password"] {
      width: 100%;
      padding: 14px 18px;
      border: 2px solid rgba(0, 255, 136, 0.4);
      border-radius: 12px;
      font-size: 14px;
      transition: all 0.3s ease;
      background: rgba(255, 255, 255, 0.05);
      color: #ffffff;
      font-weight: 500;
    }

    input::placeholder {
      color: rgba(255, 255, 255, 0.4);
    }

    input:focus {
      outline: none;
      border-color: #00ff88;
      background: rgba(0, 255, 136, 0.1);
      box-shadow: 0 0 20px rgba(0, 255, 136, 0.3), inset 0 0 20px rgba(0, 255, 136, 0.1);
      transform: translateY(-2px);
    }

    .forgot-password {
      text-align: right;
      margin-top: 8px;
    }

    .forgot-password a {
      color: #ff00ff;
      text-decoration: none;
      font-size: 12px;
      transition: all 0.3s ease;
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: 1px;
    }

    .forgot-password a:hover {
      color: #00ff88;
      text-shadow: 0 0 10px rgba(0, 255, 136, 0.6);
    }

    .buttons {
      display: flex;
      gap: 15px;
      margin-top: 30px;
    }

    input[type="submit"],
    input[type="reset"] {
      flex: 1;
      padding: 14px 20px;
      border: none;
      border-radius: 12px;
      font-size: 16px;
      font-weight: 700;
      cursor: pointer;
      transition: all 0.3s ease;
      text-transform: uppercase;
      letter-spacing: 2px;
      position: relative;
      overflow: hidden;
    }

    input[type="submit"] {
      background: linear-gradient(135deg, #00ff88, #00cc6a);
      color: #0a0e27;
      border: 2px solid #00ff88;
      box-shadow: 0 0 20px rgba(0, 255, 136, 0.5);
    }

    input[type="submit"]:hover {
      transform: translateY(-3px);
      box-shadow: 0 0 30px rgba(0, 255, 136, 0.8), 0 5px 25px rgba(0, 255, 136, 0.4);
      background: linear-gradient(135deg, #00ffaa, #00ff88);
    }

    input[type="submit"]:active {
      transform: translateY(-1px);
    }

    input[type="reset"] {
      background: linear-gradient(135deg, #ff00ff, #cc00cc);
      color: #ffffff;
      border: 2px solid #ff00ff;
      box-shadow: 0 0 20px rgba(255, 0, 255, 0.5);
    }

    input[type="reset"]:hover {
      transform: translateY(-3px);
      box-shadow: 0 0 30px rgba(255, 0, 255, 0.8), 0 5px 25px rgba(255, 0, 255, 0.4);
      background: linear-gradient(135deg, #ff33ff, #ff00ff);
    }

    .divider {
      display: flex;
      align-items: center;
      margin: 25px 0;
      color: rgba(255, 255, 255, 0.5);
      font-size: 13px;
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: 2px;
    }

    .divider::before,
    .divider::after {
      content: '';
      flex: 1;
      height: 2px;
      background: linear-gradient(90deg, transparent, rgba(0, 255, 136, 0.3), transparent);
    }

    .divider::before {
      margin-right: 15px;
    }

    .divider::after {
      margin-left: 15px;
    }

    .signup-section {
      text-align: center;
      padding-top: 20px;
      border-top: 2px solid rgba(0, 255, 136, 0.2);
    }

    .signup-section p {
      color: rgba(255, 255, 255, 0.7);
      font-size: 14px;
      margin-bottom: 10px;
      font-weight: 600;
    }

    .signup-section a {
      color: #00ff88;
      text-decoration: none;
      font-weight: 700;
      font-size: 15px;
      transition: all 0.3s ease;
      text-transform: uppercase;
      letter-spacing: 1px;
    }

    .signup-section a:hover {
      color: #ff00ff;
      text-shadow: 0 0 15px rgba(255, 0, 255, 0.6);
    }

    .remember-me {
      display: flex;
      align-items: center;
      gap: 8px;
      margin-top: 15px;
      font-size: 13px;
      color: rgba(255, 255, 255, 0.7);
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: 1px;
    }

    .remember-me input[type="checkbox"] {
      width: 18px;
      height: 18px;
      cursor: pointer;
      accent-color: #00ff88;
    }

    .remember-me label {
      margin: 0;
      font-weight: 600;
      cursor: pointer;
      color: rgba(255, 255, 255, 0.7);
      text-transform: uppercase;
      letter-spacing: 1px;
    }
  </style>
</head>
<body>
  <div class="container">
    <div class="header">
      <h2>Gamers Arena</h2>
      <p>Level Up Your Game</p>
    </div>

    <div class="welcome-text">
      Welcome back! Login to continue your gaming journey
    </div>

    <%
    String error = request.getParameter("error");
    if("invalid".equals(error)) {
    %>
        <div class="error-message">
            Invalid Credentials! Try Again
        </div>
    <%
    }
    %>

    <form name="f1" method="post" action="logins.jsp">
      <div class="form-group">
        <label for="mobile">Mobile Number</label>
        <div class="input-wrapper">
          <input type="text" id="mobile" name="t1" placeholder="Enter your mobile number" pattern="[0-9]{10}" required>
        </div>
      </div>

      <div class="form-group">
        <label for="password">Password</label>
        <div class="input-wrapper">
          <input type="password" id="password" name="t2" placeholder="Enter your password" required>
        </div>
        <div class="forgot-password">
          <a href="forgot-password.jsp">Forgot Password?</a>
        </div>
      </div>

      <div class="remember-me">
        <input type="checkbox" id="remember" name="remember">
        <label for="remember">Remember me</label>
      </div>

      <div class="buttons">
        <input type="submit" value="Login">
        <input type="reset" value="Clear">
      </div>
    </form>

    <div class="divider">OR</div>

    <div class="signup-section">
      <p>New to Gamers Arena?</p>
      <a href="index.jsp">Join the Arena</a>
    </div>
  </div>
</body>
</html>