<%@ page contentType="text/html; charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>SignUp</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>
        <div style="display: grid; gap: 30px; justify-content: center;">
            <div class="one">
                <h1>facebook</h1>
            </div>
            <div class="signup">
                <form method="post" action="login">
                    <div id="create">
                        <h1>Create A New Account</h1>
                        <p>It's quick and easy.</p>
                    </div>
                    <div style="display: flex; gap: 15px;"><input type="text" name="fname" placeholder="First Name"
                            required>
                        <input type="text" name="lname" placeholder="Surname" required>
                    </div>
                    <p style="margin: 0; color: #606770;">Date of Birth</p>
                    <div name="dob" style="display: flex; gap: 15px;">
                        <select name="dob-date" id="date" required>
                            <option value="">Date</option>
                            <% for(int date=1; date <=31; date++){ %>
                                <option value="<%= date %>">
                                    <%= date %>
                                </option>
                                <% } %>
                        </select>
                        <select name="dob-month" id="month" required>
                            <option value="month">Month</option>
                            <option value="1">January</option>
                            <option value="2">February</option>
                            <option value="3">March</option>
                            <option value="4">April</option>
                            <option value="5">May</option>
                            <option value="6">June</option>
                            <option value="7">July</option>
                            <option value="8">August</option>
                            <option value="9">September</option>
                            <option value="10">October</option>
                            <option value="11">November</option>
                            <option value="12">December</option>
                        </select>
                        <select name="dob-year" id="year" required>
                            <option value="">Year</option>
                            <% for(int year=2026; year>=1950; year--){ %>
                                <option value="<%= year %>">
                                    <%= year %>
                                </option>
                                <% } %>
                        </select>
                    </div>
                    <p style="margin: 0; color: #606770;">Gender</p>
                    <div style="display: flex; gap: 15px;"><label><input type="radio" name="gender" value="Male"
                                style="height: 15px; width: 15px;">Male</label>
                        <label><input type="radio" name="gender" value="Female"
                                style="height: 15px; width: 15px;">Female</label>
                        <label><input type="radio" name="gender" value="Custom"
                                style="height: 15px; width: 15px;">Custom</label>
                    </div>
                    <input type="text" name="username" placeholder="Mobile number or email address" required>
                    <input type="password" name="pass" placeholder="Password" required>
                    <p style="font-size: 13px; color: #606770;">People who use our service may have uploaded your
                        contact information to Facebook.<br><br>By clicking Sign up, you agree to our Terms, Privacy
                        Policy and Cookies Policy. You may receive SMS notifications from us and can opt out at any
                        time.</p>
                    <button type="submit" class="green">Sign up</button>
                </form>
            </div>
        </div>
    </body>

    </html>