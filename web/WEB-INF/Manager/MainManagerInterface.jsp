<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Trang chủ - Quản lý RestMan</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/manager-main.css">
    </head>
    <body>
        <header class="global-header">Nhà hàng RestMan</header>
        <div class="container">
            <h1>Trang chủ quản lý</h1>
            <h1>🍽️ RestMan</h1>
            <p class="subtitle"></p>


            <div class="menu-section">
                <form action="${pageContext.request.contextPath}/StatsServlet" method="get" style="margin: 0;">
                    <button type="submit" class="menu-button">
                        Xem thống kê
                    </button>
                </form>
            </div>

            <div class="footer">
                <p> Hệ thống quản lý nhà hàng RestMan</p>
            </div>
        </div>
    </body>
</html>
