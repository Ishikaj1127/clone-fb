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
            <div style="gap: 10px;">
                <i class="fa-brands fa-facebook fa-2xl" style="color: #1c71d8;"></i>
                <i class="fa-solid fa-magnifying-glass fa-xl" style="color: #9a9996;"></i>
            </div>
        </div>
        <div class="container">
            <img src="${image}" alt="" style="height: 80px; width: 80px; border-radius: 50%;">
            <h2> Hello ${fname}</h2>
        </div>

    </body>

    </html>