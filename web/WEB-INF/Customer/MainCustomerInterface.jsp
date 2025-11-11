<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Trang chủ - Hệ thống quản lý nhà hàng</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/customer-main.css">
    </head>
    <body>
        <header class="global-header">Nhà hàng RestMan</header>
        <div class="container">
            <h1>🍽️ RestMan</h1>

            <div class="menu-section">
                <p class="menu-title">Trang chủ khách hàng</p>
                <form action="${pageContext.request.contextPath}/SearchFoodServlet" method="get" style="margin: 0;">
                    <button type="submit" class="menu-button">
                        <span class="icon">🔍</span>
                        Tìm kiếm món ăn
                    </button>
                </form>
            </div>

            <div class="footer">
                <p>Hệ thống quản lý nhà hàng RestMan</p>
            </div>
        </div>
    </body>
</html>

