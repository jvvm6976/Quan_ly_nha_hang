<%@page import="model.Bill"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Chi tiết hóa đơn</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/manager-bill-detail.css">
    </head>
    <body>
        <%
            Bill bill = (Bill) request.getAttribute("billDetail");
            SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");
        %>

        <div class="container">
            <h1>Chi tiết hóa đơn</h1>

            <% if (bill != null) { %>

                <div class="bill-info">
                    <div class="info-row">
                        <label>Mã hóa đơn:</label>
                        <div class="value"><strong><%= bill.getId() %></strong></div>
                    </div>

                    <div class="info-row">
                        <label>Tên khách hàng:</label>
                        <div class="value"><%= bill.getCustomerName() %></div>
                    </div>

                    <div class="info-row">
                        <label>Nhân viên:</label>
                        <div class="value"><%= bill.getSellerName() != null ? bill.getSellerName() : "N/A" %></div>
                    </div>

                    <div class="info-row">
                        <label>Thời gian:</label>
                        <div class="value"><%= sdf.format(bill.getPaymentTime()) %></div>
                    </div>

                    <div class="info-row">
                        <label>Ghi chú:</label>
                        <div class="value">
                            <%= bill.getNote() != null && !bill.getNote().isEmpty() ? bill.getNote() : "Không có ghi chú" %>
                        </div>
                    </div>

                    <div class="info-row total-row">
                        <label>Tổng tiền:</label>
                        <div class="value total-price">
                            <%= String.format("%,.0f", bill.getTotalPrice()) %> VNĐ
                        </div>
                    </div>
                </div>

                <div class="note-section">
                    <p><em>* Để xem danh sách món ăn trong hóa đơn, vui lòng tích hợp với FoodOrderDetail</em></p>
                </div>

            <% } else { %>
                <div class="no-result">
                    <h3>Không tìm thấy hóa đơn</h3>
                    <p>Hóa đơn không tồn tại hoặc đã bị xóa</p>
                </div>
            <% } %>

            <div class="button-group">
                <button onclick="history.back()" class="btn-back">← Quay lại</button>
            </div>

        </div>
    </body>
</html>
