<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Menu thống kê</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/manager-stats.css">
    </head>
    <body>
        <header class="global-header">Nhà hàng RestMan</header>
        <div class="stats-container single">
            <div class="stats-header">
                <div class="header-left">
                    <a href="${pageContext.request.contextPath}/MainManagerInterface" class="btn-back">← Quay lại</a>
                    <div>
                        <h1>Menu thống kê</h1>
                    </div>
                </div>
            </div>

            <div class="stats-menu single">
                <div class="stats-card">
                    <div class="card-icon">📊</div>
                    <h3>Thống kê khách hàng</h3>
                    <p>Xem thống kê khách hàng theo doanh thu, lọc theo thời gian.</p>
                    <form action="${pageContext.request.contextPath}/CustomerListServlet" method="get">
                        <button type="submit" class="stats-btn stats-btn-customer">
                            Xem thống kê
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </body>
</html>
