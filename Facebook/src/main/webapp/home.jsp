<%@ page contentType="text/html; charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Home</title>
        <link rel="stylesheet" href="css/style.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"
            integrity="sha512-DTOQO9RWCH3ppGqcWaEA1BIZOC6xxalwEsw9c2QQeAIftl+Vegovlnee1c9QX4TctnWMn13TZye+giMm8e2LwA=="
            crossorigin="anonymous" referrerpolicy="no-referrer" />
    </head>

    <body>
        <div id="fheader">
            <div id="flogo">
                <i class="fa-brands fa-facebook fa-2xl" style="color: #1c71d8;"></i>
                <i class="fa-solid fa-magnifying-glass fa-lg" style="color: #9a9996; margin-left: 30px;"></i>
            </div>
            <div id="ficons">
                <i class="fa-regular fa-house fa-lg" style="color: #9a9996;"></i>
                <i class="fa-brands fa-youtube fa-lg" style="color: #9a9996;"></i>
                <i class="fa-solid fa-store fa-lg" style="color: #9a9996;"></i>
                <i class="fa-regular fa-circle-user fa-lg" style="color: #9a9996;"></i>
                <i class="fa-solid fa-list fa-lg" style="color: #9a9996;"></i>
            </div>
            <div id="ficons2">
                <div id="pic"><img src="${image}" alt="" style="height: 30px; width: 30px; border-radius: 50%;">
                    <p>${fname} ${lname}</p>
                </div>
                <i class="fa-solid fa-plus fa-lg" style="color: #9a9996;"></i>
                <i class="fa-brands fa-facebook-messenger fa-lg" style="color: #000000;"></i>
                <i class="fa-solid fa-bell fa-lg" style="color: #000000;"></i>
                <i class="fa-solid fa-heart fa-lg" style="color: #000000;"></i>
            </div>
        </div>
        <div class="container">
            <div class="sidebar">
                <img src="${image}" alt="" style="height: 30px; width: 30px; border-radius: 50%;">
                <p>${fname} ${lname}</p>
            </div>
            <div class="sidebar">
                <i class="fa-brands fa-youtube fa-lg" style="color: #3898b8;"></i>
                <p>Watch</p>
            </div>
            <div class="sidebar">
                <i class="fa-regular fa-calendar fa-lg" style="color: #1c71d8;"></i>
                <p>Events</p>
            </div>
            <div class="sidebar">
                <i class="fa-solid fa-user-group fa-lg" style="color: #1c71d8;"></i>
                <p>Friends</p>
            </div>
            <div class="sidebar">
                <i class="fa-regular fa-clock fa-lg" style="color: #3584e4;"></i>
                <p>Memories</p>
            </div>
        </div>
    </body>

    </html>