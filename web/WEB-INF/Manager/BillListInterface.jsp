<%@page import="java.util.List"%>
<%@page import="model.Bill"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Danh sách hóa đơn</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/manager-bill-list.css">
    </head>
    <body>
        <div class="container">
            <h1>Danh sách lần gọi món</h1>

            <%
                String customerName = (String) request.getAttribute("customerName");
                Integer customerId = (Integer) request.getAttribute("customerId");
                List<Bill> billList = (List<Bill>) request.getAttribute("billList");
            %>

            <div class="customer-info">
                <p><strong>Tên khách hàng:</strong> <%= customerName %></p>
                <%
                    if (billList != null && !billList.isEmpty()) {
                        float totalRevenue = 0;
                        for (Bill bill : billList) {
                            totalRevenue += bill.getTotalPrice();
                        }
                %>
                <p><strong>Tổng doanh thu:</strong> <span class="total-revenue"><%= String.format("%,.0f", totalRevenue) %> VNĐ</span></p>
                <% } %>
            </div>

            <% if (billList != null && !billList.isEmpty()) { %>

                <h2>Lịch sử gọi món</h2>
                <p class="result-count">Tổng số: <%= billList.size() %> lần gọi</p>

                <table>
                    <thead>
                        <tr>
                            <th>STT</th>
                            <th>Mã hóa đơn</th>
                            <th>Thời gian</th>
                            <th>Tổng tiền</th>
                            <th>Nhân viên</th>
                            <th>Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            int index = 1;
                            SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
                        %>
                        <% for (Bill bill : billList) { %>
                            <tr>
                                <td><%= index++ %></td>
                                <td><strong><%= bill.getId() %></strong></td>
                                <td><%= sdf.format(bill.getPaymentTime()) %></td>
                                <td class="price"><%= String.format("%,.0f", bill.getTotalPrice()) %> VNĐ</td>
                                <td><%= bill.getSellerName() != null ? bill.getSellerName() : "N/A" %></td>
                                <td style="text-align: center;">
                                    <a href="${pageContext.request.contextPath}/BillDetailServlet?billId=<%= bill.getId() %>"
                                       class="view-detail-btn">
                                        Xem hóa đơn
                                    </a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>

            <% } else { %>
                <div class="no-result">
                    <h3>Không có dữ liệu</h3>
                    <p>Khách hàng chưa có lần gọi món nào</p>
                </div>
            <% } %>

            <div class="button-group">
                <button onclick="history.back()" class="btn-back">← Quay lại</button>
            </div>

        </div>
    </body>
</html>
