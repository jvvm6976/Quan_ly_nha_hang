<%@page import="java.util.List"%>
<%@page import="model.CustomerStatistics"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Thống kê khách hàng theo doanh thu</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/manager-customer-list.css">
    </head>
    <body>
        <div class="container">
            <h1>Thống kê khách hàng theo doanh thu</h1>

            <div class="filter-form">
                <form action="${pageContext.request.contextPath}/CustomerListServlet" method="get">
                    <div class="form-group">
                        <label>Từ ngày:</label>
                        <input type="date"
                               name="startDate"
                               value="${requestScope.startDate}"
                               required>
                    </div>
                    <div class="form-group">
                        <label>Đến ngày:</label>
                        <input type="date"
                               name="endDate"
                               value="${requestScope.endDate}"
                               required>
                    </div>
                    <button type="submit" class="btn-search">Xem thống kê</button>
                </form>
            </div>

            <%
                List<CustomerStatistics> customerList = (List<CustomerStatistics>) request.getAttribute("customerList");
            %>

            <% if (customerList != null && !customerList.isEmpty()) { %>

                <h2>Danh sách khách hàng</h2>
                <p class="result-count">Tổng số: <%= customerList.size() %> khách hàng</p>

                <table>
                    <thead>
                        <tr>
                            <th>STT</th>
                            <th>Tên khách hàng</th>
                            <th>Số điện thoại</th>
                            <th>Email</th>
                            <th>Tổng đơn hàng</th>
                            <th>Tổng doanh thu</th>
                            <th>Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% int index = 1; %>
                        <% for (CustomerStatistics customer : customerList) { %>
                            <tr>
                                <td><%= index++ %></td>
                                <td><strong><%= customer.getCustomerName() %></strong></td>
                                <td><%= customer.getPhone() != null ? customer.getPhone() : "N/A" %></td>
                                <td><%= customer.getEmail() != null ? customer.getEmail() : "N/A" %></td>
                                <td><%= customer.getTotalOrders() %></td>
                                <td class="revenue"><%= String.format("%,.0f", customer.getTotalRevenue()) %> VNĐ</td>
                                <td style="text-align: center;">
                                    <a href="${pageContext.request.contextPath}/BillListServlet?customerId=<%= customer.getCustomerId() %>&customerName=<%= customer.getCustomerName() %>"
                                       class="view-detail-btn">
                                        Xem chi tiết
                                    </a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>

            <% } else if (request.getAttribute("startDate") != null) { %>
                <div class="no-result">
                    <h3>Không có dữ liệu</h3>
                    <p>Không có khách hàng trong khoảng thời gian đã chọn</p>
                </div>
            <% } %>

        </div>
    </body>
</html>
