<%@ page contentType="text/html; charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Facebook</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>
        <div class="parent">
            <div class="one">
                <h1>facebook</h1>
                <p>Facebook helps you connect and share with the people in your life.</p>
            </div>
            <div class="signup">
                <form method="post" action="login">
                    <input type="text" name="username" placeholder="Email address or phone number" required>
                    <input type="password" name="pass" placeholder="Password" required>
                    <button type="submit" class="blue">Log in</button>
                </form>
                <p id="forgot">Forgotten Password?</p>
                <a href="signup.jsp"><button type="submit" class="green">Create New Account</button></a>
            </div>
        </div>

    </body>

    </html>