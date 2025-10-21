<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Food"%>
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
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Xem chi tiết món ăn</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/food-detail.css">
    </head>
    <body>
        <%
            Food food = (Food) request.getAttribute("foodDetail");
            String foodImageFile = "no-image.png";
            if (food != null && food.getImage() != null && !food.getImage().isEmpty()) {
                foodImageFile = food.getImage();
                int lastSlash = foodImageFile.lastIndexOf('/');
                if (lastSlash >= 0 && lastSlash < foodImageFile.length() - 1) {
                    foodImageFile = foodImageFile.substring(lastSlash + 1);
                }
            }
        %>
        <div class="container">
            <h1>Chi tiết món ăn</h1>

            <% if (food != null) { %>
                <div class="detail-row">
                    <label>Tên món ăn:</label>
                    <div class="value">
                        <%= escapeHtml(food.getName()) %>
                    </div>
                </div>

                <div class="detail-row">
                    <label>Giá bán:</label>
                    <div class="value">
                        <span class="price"><%= String.format("%,.0f", food.getPrice()) %> VND</span>
                    </div>
                </div>

                <div class="detail-row">
                    <label>Hình ảnh món ăn:</label>
                    <div class="image-container">
                        <img src="${pageContext.request.contextPath}/images/<%= escapeHtml(foodImageFile) %>"
                             alt="<%= escapeHtml(food.getName()) %>"
                             class="food-image"
                             onerror="this.src='${pageContext.request.contextPath}/images/no-image.png';">
                    </div>
                </div>

                <div class="detail-row">
                    <label>Mô tả món ăn:</label>
                    <textarea readonly><%= escapeHtml(food.getDescription()) %></textarea>
                </div>
            <% } else { %>

                <p style="text-align: center; color: #e74c3c; font-size: 16px;">
                    Không tìm thấy thông tin món ăn!
                </p>
            <% } %>

            <div class="button-group">
                <button onclick="history.back()">← Quay lại</button>
            </div>

        </div>
    </body>
</html>
