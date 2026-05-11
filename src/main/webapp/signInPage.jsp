<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
       <meta charset="UTF-8">
       <title>Sign In Form</title>
       <link rel="stylesheet" href="css/signin_style_sheet.css"/>

       <script>
            function redirectToHomePageProcessServlet() {
                window.location.href = 'home';
            }
        </script>
    </head>
    <body>
        <div class="container">
            <div class="login-form">
                <h2>Sign In</h2>

                <%-- Sign-Up status --%>
                <%
                   String nameUpdateStatus = (String) request.getAttribute("SIGNUPSTATUS");
                   if (nameUpdateStatus != null) {
                      if (nameUpdateStatus.equals("yes")) {
                %>
                   <font color="green">Sign-Up successfully.</font>
                <%
                   } else {
                %>
                   <font color="red">Error doing Sign-Up.</font>
                <%
                      }
                   }
                %>

                <%-- Sign-In status --%>
                <%
                   String nameIndateStatus = (String) request.getAttribute("SIGNINSTATUS");
                   if (nameIndateStatus != null) {
                      if (nameIndateStatus.equals("no")) {
                %>
                   <font color="red">Error doing Sign-In.</font>
                <%
                      }
                   }
                %>

                <form action="signin" method="post">
                    <div class="input-group">
                        <label for="username">EMAIL ADDRESS</label>
                        <input type="text" id="email" name="email" placeholder="Type your email id" required>
                    </div>

                    <div class="input-group">
                        <label for="password">PASSWORD</label>
                        <input type="password" id="pwd" name="password" placeholder="Type your password" required>
                    </div>

                    <div class="options">
                        <label><input type="checkbox"> Remember Me</label>
                        <a href="#">Forgot Password?</a>
                    </div>

                    <button type="submit">Sign In</button>
                </form>

                <form action="home">
                   <button type="submit">Go Back</button>
                </form>
            </div>

            <div class="welcome-section">
                <h2>Welcome to login</h2>
                <p>Don't have an account? <a href="signup">Register</a></p>
            </div>
        </div>
    </body>
</html>