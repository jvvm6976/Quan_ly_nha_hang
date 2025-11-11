<%@page import="java.util.Map"%>
<%@page import="java.util.List"%>
<%@page import="model.Bill"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    private String escapeHtml(String input) {
        if (input == null) {
            return "";
        }
        return input.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }

    private String formatCurrency(Float value) {
        if (value == null) {
            return "0 VND";
        }
        return String.format("%,.0f VND", value);
    }

    private String formatPlain(Float value) {
        if (value == null) {
            return "0";
        }
        return String.format("%,.0f", value);
    }

    private String formatDate(java.util.Date date, SimpleDateFormat sdf) {
        if (date == null) {
            return "Chưa cập nhật";
        }
        return sdf.format(date);
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Chi tiết hóa đơn</title>
        <%-- Đảm bảo đường dẫn CSS chính xác --%>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/manager-bill-detail.css">
    </head>
    <body>
        <header class="global-header">Nhà hàng RestMan</header>
            <%
                Bill bill = (Bill) request.getAttribute("billDetail");
                List<Map<String, Object>> billItems = (List<Map<String, Object>>) request.getAttribute("billItems");
                SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");
                String returnUrl = (String) request.getAttribute("returnUrl");

                // Cung cấp một URL dự phòng an toàn nếu returnUrl không được set
                if (returnUrl == null || returnUrl.isEmpty()) {
                    returnUrl = request.getContextPath() + "/BillListServlet";
                }
            %>

        <div class="page-container">

            <%-- KHỐI ĐÃ SỬA: Thêm page-header và nút quay lại --%>
            <div class="page-header">
                <div class="page-actions">
                    <a href="<%= returnUrl%>" class="btn-back">
                        &larr; Quay lại
                    </a>
                </div>
                <div><h1>Chi tiết hóa đơn</h1> </div>
                <div> </div>

            </div>

            <% if (bill != null) {
                    String customerName = bill.getCustomerName() != null && !bill.getCustomerName().isEmpty()
                            ? bill.getCustomerName() : "N/A";
                    String sellerName = bill.getSellerName() != null && !bill.getSellerName().isEmpty()
                            ? bill.getSellerName() : "N/A";
                    String paymentTimeText = formatDate(bill.getPaymentTime(), sdf);
                    boolean missingTime = bill.getPaymentTime() == null;
            %>

            <%-- BẮT ĐẦU: Khối thông tin đã sửa thành dạng dòng text --%>
            <div class="bill-info-simple-text">
                <p>
                    <strong>Mã hóa đơn:</strong> 
                    <span class="info-value primary"><%= bill.getId()%></span>
                </p>
                <p>
                    <strong>Khách hàng:</strong> 
                    <span class="info-value"><%= customerName%></span>
                </p>
                <p>
                    <strong>Nhân viên xử lý:</strong> 
                    <span class="info-value"><%= sellerName%></span>
                </p>
                <p>
                    <strong>Thời gian thanh toán:</strong> 
                    <span class="info-value"><%= paymentTimeText%></span>
                    <% if (missingTime) { %>
                    <%-- Giữ lại lớp 'info-note' và 'text-warning' để hiển thị cảnh báo --%>
                    <span class="info-note text-warning">
                        * Hóa đơn chưa có thời gian thanh toán, cần kiểm tra dữ liệu nguồn.
                    </span>
                    <% }%>
                </p>
                <p>
                    <strong>Ghi chú:</strong> 
                    <span class="info-value">
                        <%= bill.getNote() != null && !bill.getNote().isEmpty()
                    ? escapeHtml(bill.getNote()) : "Không có ghi chú"%>
                    </span>
                </p>
            </div>
            <%-- KẾT THÚC: Khối thông tin đã sửa --%>

            <% if (billItems != null && !billItems.isEmpty()) {
                    int totalQuantity = 0;
                    float itemsTotal = 0f;
            %>
            <div class="item-section">
                <div class="section-header">
                    <h2>Danh sách món ăn</h2>
                </div>
                <table class="item-table">
                    <thead>
                        <tr>
                            <th>STT</th>
                            <th>Tên món</th>
                            <th class="text-center">Số lượng</th>
                            <th class="text-right">Đơn giá</th>
                            <th class="text-right">Thành tiền</th>

                        </tr>
                    </thead>
                    <tbody>
                        <%
                            int index = 1;
                            for (Map<String, Object> item : billItems) {
                                Number quantityNum = (Number) item.get("quantity");
                                int quantity = quantityNum != null ? quantityNum.intValue() : 0;
                                Number unitPriceNum = (Number) item.get("unitPrice");
                                float unitPrice = unitPriceNum != null ? unitPriceNum.floatValue() : 0f;
                                float totalPrice = unitPrice * quantity;
                                totalQuantity += quantity;
                                itemsTotal += totalPrice;
                        %>
                        <tr>
                            <td><%= index++%></td>
                            <td><strong><%= escapeHtml(String.valueOf(item.get("name")))%></strong></td>
                            <td class="text-center"><%= quantity%></td>
                            <td class="text-right"><%= formatPlain(unitPrice)%></td>
                            <td class="text-right"><%= formatPlain(totalPrice)%></td>

                        </tr>
                        <% }%>
                    </tbody>
                    <tfoot>
                    </tfoot>
                </table>
                <div class="total-summary">
                    <span>Tổng tiền hóa đơn:</span>
                    <strong><%= formatCurrency(bill.getTotalPrice())%></strong>
                </div>
                <% if (bill.getTotalPrice() != null && Math.abs(bill.getTotalPrice() - itemsTotal) > 1f) { %>
                <p class="text-warning mt-1">
                    * Lưu ý: Tổng chi tiết khác với tổng hóa đơn. Vui lòng kiểm tra lại dữ liệu.
                </p>
                <% } %>
            </div>
            <% } else { %>
            <div class="note-section">
                <p>Chi tiết món ăn tạm thời không khả dụng.</p>
            </div>
            <% } %>

            <% } else { %>
            <div class="no-result">
                <h3>Không tìm thấy hóa đơn</h3>
                <p>Hóa đơn không tồn tại hoặc đã bị xóa.</p>
            </div>
            <% }%>



        </div>
    </body>
</html>

