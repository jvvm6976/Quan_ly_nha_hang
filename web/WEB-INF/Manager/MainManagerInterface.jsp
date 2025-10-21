<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Trang chủ - Quản lý</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/manager-main.css">
    </head>
    <body>
        <div class="container">
            <h1>📊 RestMan</h1>
            <p class="subtitle">Hệ thống quản lý nhà hàng - Quản lý</p>

            <div class="welcome-text">
                <p>Chào mừng bạn đến với hệ thống quản lý nhà hàng RestMan!</p>
                <p>Quản lý thống kê và báo cáo.</p>
            </div>

            <div class="menu-section">
                <p class="menu-title">Chức năng quản lý</p>

                <form action="${pageContext.request.contextPath}/StatsServlet" method="get" style="margin: 0;">
                    <button type="submit" class="menu-button">
                        <span class="icon">📈</span>
                        Xem thống kê
                    </button>
                </form>
            </div>

            <div class="footer">
                <p>&copy; 2025 RestMan - Restaurant Management System</p>
            </div>
        </div>
    </body>
</html>
