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
         <header class="global-header">Nhà hàng RestMan</header>

        <%
            List<CustomerStatistics> customerList = (List<CustomerStatistics>) request.getAttribute("customerList");
            String startDate = (String) request.getAttribute("startDate");
            String endDate = (String) request.getAttribute("endDate");
            String startDateDisplay = (String) request.getAttribute("startDateDisplay");
            String endDateDisplay = (String) request.getAttribute("endDateDisplay");
            String statsBackUrl = (String) request.getAttribute("statsBackUrl");
            Float statsTotalRevenue = (Float) request.getAttribute("statsTotalRevenue");
            Integer statsCustomerCount = (Integer) request.getAttribute("statsCustomerCount");
            String errorMessage = (String) request.getAttribute("errorMessage");
            
            if (statsBackUrl == null || statsBackUrl.isEmpty()) {
                statsBackUrl = request.getContextPath() + "/StatsServlet";
            }

            String filterParams = "";
            if (startDate != null && !startDate.isEmpty() && endDate != null && !endDate.isEmpty()) {
                String encodedStart = java.net.URLEncoder.encode(startDate, java.nio.charset.StandardCharsets.UTF_8);
                String encodedEnd = java.net.URLEncoder.encode(endDate, java.nio.charset.StandardCharsets.UTF_8);
                filterParams = "&startDate=" + encodedStart + "&endDate=" + encodedEnd;
            }
            
            boolean showSummary = statsTotalRevenue != null && statsCustomerCount != null
                    && (errorMessage == null || errorMessage.isEmpty())
                    && startDateDisplay != null && endDateDisplay != null;
        %>

        <div class="container">
            
            <%-- HEADER MỚI: GỘP NÚT QUAY LẠI VÀ TIÊU ĐỀ --%>
            <div class="page-header">
                <div class="button-group-back">
                    <a href="<%= statsBackUrl %>" class="btn-back">← Quay lại</a>
                </div>
                <h1>Thống kê khách hàng theo doanh thu</h1>
                <div class="header-placeholder"></div> <%-- Mục này để căn giữa H1 --%>
            </div>

            <%-- PHẦN LỌC (FILTER) --%>
            <div class="filter-container">
                <form action="${pageContext.request.contextPath}/CustomerListServlet"
                      method="get"
                      id="customer-stat-filter">
                    
                    <div class="form-group">
                        <label>Từ ngày:</label>
                        <input type="text"
                               class="date-input"
                               id="startDateDisplay"
                               name="startDateDisplay"
                               placeholder="dd/MM/yyyy"
                               value="${requestScope.startDateDisplay != null ? requestScope.startDateDisplay : ''}"
                               autocomplete="off"
                               required>
                        <input type="hidden"
                               id="startDateValue"
                               name="startDate"
                               value="${requestScope.startDate}">
                    </div>
                    
                    <div class="form-group">
                        <label>Đến ngày:</label>
                        <input type="text"
                               class="date-input"
                               id="endDateDisplay"
                               name="endDateDisplay"
                               placeholder="dd/MM/yyyy"
                               value="${requestScope.endDateDisplay != null ? requestScope.endDateDisplay : ''}"
                               autocomplete="off"
                               required>
                        <input type="hidden"
                               id="endDateValue"
                               name="endDate"
                               value="${requestScope.endDate}">
                    </div>
                    
                    <button type="submit" class="btn-search">Xem thống kê</button>
                </form>
            </div>

            <%-- HIỂN THỊ LỖI (NẾU CÓ) --%>
            <% if (errorMessage != null && !errorMessage.isEmpty()) { %>
                <div class="alert-warning"><%= errorMessage %></div>
            <% } %>

            <%-- TÓM TẮT KẾT QUẢ (MỘT CÂU) --%>
            <% if (showSummary) { %>
                <div class="results-overview">
                    <p>
                        Kết quả thống kê từ <strong><%= startDateDisplay %></strong> đến <strong><%= endDateDisplay %></strong>:
                        Tìm thấy <strong><%= statsCustomerCount %></strong> khách hàng
                        với tổng doanh thu là <strong><%= String.format("%,.0f", statsTotalRevenue) %> VND</strong>.
                    </p>
                </div>
            <% } %>

            <%-- BẢNG KẾT QUẢ --%>
            <% if (customerList != null && !customerList.isEmpty()) { %>

                <h2>Danh sách khách hàng</h2>

                <table>
                    <thead>
                        <tr>
                            <th>STT</th>
                            <th>Mã KH</th>
                            <th>Tên khách hàng</th>
                            <th>Số điện thoại</th>
                            <th>Email</th>
                            <th>Tổng đơn hàng</th>
                            <th>Tổng doanh thu (VND)</th>
                            <th>Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% int index = 1; %>
                        <% for (CustomerStatistics stat : customerList) {
                                String rawCustomerName = stat.getName();
                                String encodedName = rawCustomerName != null
                                        ? java.net.URLEncoder.encode(rawCustomerName, java.nio.charset.StandardCharsets.UTF_8)
                                        : "";
                        %>
                            <tr>
                                <td><%= index++ %></td>
                                <td><%= stat.getId() != null ? stat.getId() : "-" %></td>
                                <td><strong><%= (rawCustomerName != null && !rawCustomerName.isEmpty()) ? rawCustomerName : "N/A" %></strong></td>
                                <td><%= stat.getPhone() != null ? stat.getPhone() : "N/A" %></td>
                                <td><%= stat.getEmail() != null ? stat.getEmail() : "N/A" %></td>
                                <td><%= stat.gettotalBill() %></td>
                                <td class="revenue"><%= String.format("%,.0f", stat.getTotalRevenue()) %></td>
                                <td style="text-align: center;">
                                    <%
                                        String customerIdParam = stat.getId() != null ? stat.getId().toString() : "";
                                    %>
                                    <a href="${pageContext.request.contextPath}/BillListServlet?customerId=<%= customerIdParam %>&customerName=<%= encodedName %><%= filterParams %>"
                                       class="view-detail-btn">
                                        Xem chi tiết
                                    </a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>

            <% } else if (startDate != null && endDate != null && errorMessage == null) { %>
                <div class="no-result">
                    <h3>Không có dữ liệu</h3>
                    <p>Không có khách hàng trong khoảng thời gian đã chọn</p>
                </div>
            <% } else if (errorMessage == null) { %>
                <div class="no-result">
                    <h3>Vui lòng chọn khoảng thời gian</h3>
                    <p>Nhập ngày bắt đầu và ngày kết thúc để xem thống kê khách hàng</p>
                </div>
            <% } %>

        </div>

        <script>
            // ... (JavaScript giữ nguyên không đổi) ...
            (function () {
                const form = document.getElementById('customer-stat-filter');
                if (!form) {
                    return;
                }

                const fields = [
                    {
                        text: document.getElementById('startDateDisplay'),
                        hidden: document.getElementById('startDateValue')
                    },
                    {
                        text: document.getElementById('endDateDisplay'),
                        hidden: document.getElementById('endDateValue')
                    }
                ];

                const toDisplay = (isoValue) => {
                    if (!isoValue) {
                        return '';
                    }
                    const [year, month, day] = isoValue.split('-');
                    if (!year || !month || !day) {
                        return '';
                    }
                    return `${day.padStart(2, '0')}/${month.padStart(2, '0')}/${year}`;
                };

                const toIso = (displayValue) => {
                    if (!displayValue) {
                        return '';
                    }
                    const parts = displayValue.trim().split(/[\\/\\-]/);
                    if (parts.length !== 3) {
                        return null;
                    }
                    let [day, month, year] = parts;
                    day = day.padStart(2, '0');
                    month = month.padStart(2, '0');
                    if (day.length !== 2 || month.length !== 2 || year.length !== 4) {
                        return null;
                    }
                    return `${year}-${month}-${day}`;
                };

                const syncField = (field) => {
                    const iso = toIso(field.text.value);
                    if (iso) {
                        field.hidden.value = iso;
                        field.text.setCustomValidity('');
                        return true;
                    }
                    field.hidden.value = '';
                    field.text.setCustomValidity('Định dạng ngày phải là dd/MM/yyyy');
                    return false;
                };

                fields.forEach((field) => {
                    if (!field.text.value && field.hidden.value) {
                        field.text.value = toDisplay(field.hidden.value);
                    } else if (field.text.value && !field.hidden.value) {
                        const iso = toIso(field.text.value);
                        if (iso) {
                            field.hidden.value = iso;
                        }
                    }
                    field.text.addEventListener('change', () => {
                        syncField(field);
                    });
                });

                form.addEventListener('submit', (event) => {
                    let valid = true;
                    fields.forEach((field) => {
                        if (!syncField(field)) {
                            valid = false;
                        }
                    });
                    if (!valid) {
                        event.preventDefault();
                        fields.forEach((field) => field.text.reportValidity());
                    }
                });
            })();
        </script>
    </body>
</html>

