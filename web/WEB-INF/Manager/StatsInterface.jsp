<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Chọn loại thống kê</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/manager-stats.css">
    </head>
    <body>
        <div class="container">
            <h1>Chọn loại thống kê</h1>

            <div class="stats-menu">
                <div class="stats-card">
                    <div class="card-icon">👥</div>
                    <h3>Thống kê khách hàng</h3>
                    <p>Xem thống kê khách hàng theo doanh thu, lọc theo thời gian</p>
                    <form action="${pageContext.request.contextPath}/CustomerListServlet" method="get">
                        <button type="submit" class="stats-btn stats-btn-customer">
                            Xem thống kê
                        </button>
                    </form>
                </div>

                <div class="stats-card disabled">
                    <div class="card-icon">🍽️</div>
                    <h3>Thống kê món ăn</h3>
                    <p>Xem thống kê món ăn bán chạy nhất</p>
                    <button class="stats-btn stats-btn-disabled" disabled>
                        Chưa triển khai
                    </button>
                </div>

                <div class="stats-card disabled">
                    <div class="card-icon">📦</div>
                    <h3>Thống kê nguyên liệu</h3>
                    <p>Xem thống kê sử dụng nguyên liệu</p>
                    <button class="stats-btn stats-btn-disabled" disabled>
                        Chưa triển khai
                    </button>
                </div>

                <div class="stats-card disabled">
                    <div class="card-icon">🏢</div>
                    <h3>Thống kê nhà cung cấp</h3>
                    <p>Xem thống kê nhà cung cấp theo số lượng</p>
                    <button class="stats-btn stats-btn-disabled" disabled>
                        Chưa triển khai
                    </button>
                </div>
            </div>

            <div class="button-group">
                <button onclick="history.back()" class="btn-back">← Quay lại</button>
            </div>
        </div>
    </body>
</html>
