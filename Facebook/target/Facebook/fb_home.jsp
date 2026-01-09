<%@ page contentType="text/html; charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Facebook</title>
        <link rel="stylesheet" href="css/fb_home.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    </head>

    <body>
        <!-- Header -->
        <div class="fb-header">
            <div class="header-left">
                <i class="fa-brands fa-facebook fb-logo"></i>
                <div class="search-bar">
                    <i class="fa-solid fa-magnifying-glass" style="color: #65676b;"></i>
                    <input type="text" placeholder="Search Facebook">
                </div>
            </div>

            <div class="header-middle">
                <div class="header-option active">
                    <i class="fa-solid fa-house fa-xl"></i>
                </div>
                <div class="header-option">
                    <i class="fa-solid fa-tv fa-xl"></i>
                </div>
                <div class="header-option">
                    <i class="fa-solid fa-store fa-xl"></i>
                </div>
                <div class="header-option">
                    <i class="fa-solid fa-users fa-xl"></i>
                </div>
                <div class="header-option">
                    <i class="fa-solid fa-gamepad fa-xl"></i>
                </div>
            </div>

            <div class="header-right">
                <div class="icon-button">
                    <i class="fa-solid fa-grip-vertical"></i>
                </div>
                <div class="icon-button">
                    <i class="fa-brands fa-facebook-messenger"></i>
                </div>
                <div class="icon-button">
                    <i class="fa-solid fa-bell"></i>
                </div>
                <div class="header-info">
                    <img src="${image != null ? image : 'https://upload.wikimedia.org/wikipedia/commons/7/7c/Profile_avatar_placeholder_large.png'}"
                        alt="Profile">
                </div>
            </div>
        </div>

        <!-- Main Body -->
        <div class="main-body">
            <!-- Left Sidebar -->
            <div class="sidebar left-sidebar">
                <div class="sidebar-row">
                    <img src="${image != null ? image : 'https://upload.wikimedia.org/wikipedia/commons/7/7c/Profile_avatar_placeholder_large.png'}"
                        alt="Profile">
                    <h4>${fname != null ? fname : 'User'} ${lname != null ? lname : 'Name'}</h4>
                </div>
                <div class="sidebar-row">
                    <i class="fa-solid fa-user-group icon" style="color: #1877f2;"></i>
                    <h4>Friends</h4>
                </div>
                <div class="sidebar-row">
                    <i class="fa-solid fa-users icon" style="color: #1877f2;"></i>
                    <h4>Groups</h4>
                </div>
                <div class="sidebar-row">
                    <i class="fa-solid fa-store icon" style="color: #1877f2;"></i>
                    <h4>Marketplace</h4>
                </div>
                <div class="sidebar-row">
                    <i class="fa-solid fa-tv icon" style="color: #1877f2;"></i>
                    <h4>Watch</h4>
                </div>
                <div class="sidebar-row">
                    <i class="fa-solid fa-clock-rotate-left icon" style="color: #1877f2;"></i>
                    <h4>Memories</h4>
                </div>
                <div class="sidebar-row">
                    <i class="fa-solid fa-bookmark icon" style="color: #bc2a8d;"></i>
                    <h4>Saved</h4>
                </div>
                <div class="sidebar-row">
                    <i class="fa-solid fa-flag icon" style="color: #f35369;"></i>
                    <h4>Pages</h4>
                </div>
                <div class="sidebar-row">
                    <i class="fa-solid fa-calendar icon" style="color: #f02849;"></i>
                    <h4>Events</h4>
                </div>
                <div class="sidebar-row">
                    <i class="fa-solid fa-chevron-down icon"
                        style="color: #050505; background-color: #e4e6eb; border-radius: 50%; width: 36px; height: 36px; display: flex; align-items: center; justify-content: center; font-size: 16px;"></i>
                    <h4>See more</h4>
                </div>
            </div>

            <!-- Feed (Middle) -->
            <div class="feed">
                <!-- Story Reel -->
                <div class="story-reel">
                    <!-- User Story -->
                    <div class="story"
                        style="background-image: url(&quot;${image != null ? image : 'https://upload.wikimedia.org/wikipedia/commons/7/7c/Profile_avatar_placeholder_large.png'}&quot;);">
                        <div
                            style="position: absolute; bottom: 0; background: white; width: 100%; height: 50px; display: flex; justify-content: center; align-items: center; flex-direction: column;">
                            <i class="fa-solid fa-circle-plus"
                                style="color: #1877f2; font-size: 32px; margin-top: -16px; background: white; border-radius: 50%;"></i>
                            <span style="font-size: 12px; font-weight: 600; margin-top: 4px;">Create story</span>
                        </div>
                    </div>
                    <!-- Other Stories -->
                    <div class="story" style="background-image: url('https://picsum.photos/200/300?random=1');">
                        <img class="story-avatar" src="https://picsum.photos/40/40?random=1" alt="avatar">
                        <h4>Elon Musk</h4>
                    </div>
                    <div class="story" style="background-image: url('https://picsum.photos/200/300?random=2');">
                        <img class="story-avatar" src="https://picsum.photos/40/40?random=2" alt="avatar">
                        <h4>Brad Pitt</h4>
                    </div>
                    <div class="story" style="background-image: url('https://picsum.photos/200/300?random=3');">
                        <img class="story-avatar" src="https://picsum.photos/40/40?random=3" alt="avatar">
                        <h4>Angelina Jolie</h4>
                    </div>
                </div>

                <!-- Create Post -->
                <div class="message-sender">
                    <div class="message-sender-top">
                        <img src="${image != null ? image : 'https://upload.wikimedia.org/wikipedia/commons/7/7c/Profile_avatar_placeholder_large.png'}"
                            alt="Profile">
                        <form>
                            <input type="text" placeholder="What's on your mind, ${fname != null ? fname : 'User'}?">
                        </form>
                    </div>
                    <div class="message-sender-bottom">
                        <div class="message-sender-option">
                            <i class="fa-solid fa-video icon" style="color: red;"></i>
                            <h3>Live Video</h3>
                        </div>
                        <div class="message-sender-option">
                            <i class="fa-solid fa-images icon" style="color: green;"></i>
                            <h3>Photo/Video</h3>
                        </div>
                        <div class="message-sender-option">
                            <i class="fa-regular fa-face-smile icon" style="color: orange;"></i>
                            <h3>Feeling/Activity</h3>
                        </div>
                    </div>
                </div>

                <!-- Post 1 -->
                <div class="post">
                    <div class="post-top">
                        <img class="post-avatar" src="https://picsum.photos/40/40?random=4" alt="avatar">
                        <div class="post-top-info">
                            <h3>Mark Zuckerberg</h3>
                            <p>10 mins ago · <i class="fa-solid fa-earth-americas"></i></p>
                        </div>
                    </div>
                    <div class="post-bottom">
                        <p>Building the future of human connection. #MetaVerse</p>
                    </div>
                    <div class="post-image">
                        <img src="https://picsum.photos/600/400?random=4" alt="Post Image">
                    </div>
                    <div class="post-options">
                        <div class="post-option">
                            <i class="fa-regular fa-thumbs-up"></i>
                            <p>Like</p>
                        </div>
                        <div class="post-option">
                            <i class="fa-regular fa-comment"></i>
                            <p>Comment</p>
                        </div>
                        <div class="post-option">
                            <i class="fa-solid fa-share"></i>
                            <p>Share</p>
                        </div>
                    </div>
                </div>

                <!-- Post 2 -->
                <div class="post">
                    <div class="post-top">
                        <img class="post-avatar" src="https://picsum.photos/40/40?random=5" alt="avatar">
                        <div class="post-top-info">
                            <h3>Bill Gates</h3>
                            <p>2 hrs ago · <i class="fa-solid fa-earth-americas"></i></p>
                        </div>
                    </div>
                    <div class="post-bottom">
                        <p>Excited about the new innovations in climate tech!</p>
                    </div>
                    <div class="post-image">
                        <img src="https://picsum.photos/600/400?random=5" alt="Post Image">
                    </div>
                    <div class="post-options">
                        <div class="post-option">
                            <i class="fa-regular fa-thumbs-up"></i>
                            <p>Like</p>
                        </div>
                        <div class="post-option">
                            <i class="fa-regular fa-comment"></i>
                            <p>Comment</p>
                        </div>
                        <div class="post-option">
                            <i class="fa-solid fa-share"></i>
                            <p>Share</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Sidebar (Contacts) -->
            <div class="sidebar right-sidebar">
                <h3 class="sidebar-title">Sponsored</h3>
                <div class="sidebar-row">
                    <img src="https://picsum.photos/50/50?random=6" style="border-radius: 8px;" alt="Ad">
                    <div style="display: flex; flex-direction: column; align-items: flex-start;">
                        <h4>Amazing Product</h4>
                        <p style="font-size: 12px; color: gray;">amazingshop.com</p>
                    </div>
                </div>
                <div style="border-bottom: 1px solid #bcc0c4; margin: 10px 0;"></div>

                <h3 class="sidebar-title">Contacts</h3>
                <div class="sidebar-row">
                    <img src="https://picsum.photos/40/40?random=10" alt="Friend">
                    <h4>Jeff Bezos</h4>
                </div>
                <div class="sidebar-row">
                    <img src="https://picsum.photos/40/40?random=11" alt="Friend">
                    <h4>Tim Cook</h4>
                </div>
                <div class="sidebar-row">
                    <img src="https://picsum.photos/40/40?random=12" alt="Friend">
                    <h4>Satya Nadella</h4>
                </div>
                <div class="sidebar-row">
                    <img src="https://picsum.photos/40/40?random=13" alt="Friend">
                    <h4>Sundar Pichai</h4>
                </div>
                <div class="sidebar-row">
                    <img src="https://picsum.photos/40/40?random=14" alt="Friend">
                    <h4>Jensen Huang</h4>
                </div>
                <div class="sidebar-row">
                    <img src="https://picsum.photos/40/40?random=15" alt="Friend">
                    <h4>Lisa Su</h4>
                </div>
            </div>
        </div>
    </body>

    </html>