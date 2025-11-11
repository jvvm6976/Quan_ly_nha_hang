<%@page import="model.Customer"%>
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
        <header class="global-header">Nhà hàng RestMan</header>
        <div class="page-container">
            <%
                Customer customer = (Customer) request.getAttribute("customer");
                List<Bill> billList = (List<Bill>) request.getAttribute("billList");
                String startDate = (String) request.getAttribute("startDate");
                String endDate = (String) request.getAttribute("endDate");
                String startDateDisplay = (String) request.getAttribute("startDateDisplay");
                String endDateDisplay = (String) request.getAttribute("endDateDisplay");
                String customerListBackUrl = (String) request.getAttribute("customerListBackUrl");
                if (customerListBackUrl == null || customerListBackUrl.isEmpty()) {
                    customerListBackUrl = request.getContextPath() + "/CustomerListServlet";
                }
                Float totalRevenue = (Float) request.getAttribute("totalRevenue");
                Integer totalBills = (Integer) request.getAttribute("totalBills");
                String errorMessage = (String) request.getAttribute("errorMessage");
                String filterParams = "";
                if (startDate != null && !startDate.isEmpty() && endDate != null && !endDate.isEmpty()) {
                    String encodedStart = java.net.URLEncoder.encode(startDate, java.nio.charset.StandardCharsets.UTF_8);
                    String encodedEnd = java.net.URLEncoder.encode(endDate, java.nio.charset.StandardCharsets.UTF_8);
                    filterParams = "&startDate=" + encodedStart + "&endDate=" + encodedEnd;
                }
                String encodedCustomerName = customer.getName() != null
                        ? java.net.URLEncoder.encode(customer.getName(), java.nio.charset.StandardCharsets.UTF_8)
                        : "";
            %>

            <div class="page-header">
                 <div class="page-actions">
                    <a href="<%= customerListBackUrl %>" class="btn-back">← Quay lại</a>
                </div>
                <div>
                    <h1>Danh sách Hóa đơn</h1>
                </div>
                <div></div>
               
            </div>

            <% if (errorMessage != null && !errorMessage.isEmpty()) { %>
                <div class="alert-warning"><%= errorMessage %></div>
            <% } %>

            <div class="customer-info">
                <div class="info-block">
                    <span class="info-label">Tên khách hàng</span>
                    <span class="info-value"><%= customer.getName() != null ? customer.getName() : "N/A" %></span>
                </div>
                <div class="info-block">
                    <span class="info-label">Tổng doanh thu</span>
                    <span class="info-value total-revenue">
                        <%= (totalRevenue != null) ? String.format("%,.0f", totalRevenue) + " VND" : "0 VND" %>
                    </span>
                </div>
                <% if ((errorMessage == null || errorMessage.isEmpty()) && startDateDisplay != null && endDateDisplay != null) { %>
                <div class="info-block">
                    <span class="info-label">Khoảng thời gian</span>
                    <span class="info-value"><%= startDateDisplay %> đến <%= endDateDisplay %></span>
                </div>
                <% } %>
            </div>

            <% if (billList != null && !billList.isEmpty()) { %>

                <div class="list-heading">
                    <div>
                        <h2>Lịch sử gọi món</h2>
                        <p class="result-count">Tổng số: <strong><%= totalBills != null ? totalBills : billList.size() %></strong> lần</p>
                    </div>
                </div>

                <table>
                    <thead>
                        <tr>
                            <th>STT</th>
                            <th>Mã hóa đơn</th>
                            <th>Thời gian</th>
                            <th>Tổng tiền (VND)</th>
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
                                <td><%= bill.getPaymentTime() != null ? sdf.format(bill.getPaymentTime()) : "N/A" %></td>
                                <td class="price"><%= String.format("%,.0f", bill.getTotalPrice()) %></td>
                                <td>
                                    <%
                                        String seller = (bill.getSellerName() != null && !bill.getSellerName().isEmpty())
                                                ? bill.getSellerName()
                                                : "N/A";
                                    %>
                                    <%= seller %>
                                </td>
                                <td class="text-center">
                                    <a href="${pageContext.request.contextPath}/BillDetailServlet?billId=<%= bill.getId() %>&customerId=<%= customer.getId() %>&customerName=<%= encodedCustomerName %><%= filterParams %>"
                                       class="btn-primary">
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

        </div>
    </body>
</html>




