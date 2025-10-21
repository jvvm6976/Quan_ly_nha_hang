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
        <title>Chi tiết món ăn</title>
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
            String returnUrl = (String) request.getAttribute("returnUrl");
            if (returnUrl == null || returnUrl.isEmpty()) {
                returnUrl = request.getContextPath() + "/SearchFoodServlet";
            }
        %>
        <div class="detail-container">
            <% if (food != null) { %>
                <h1 class="section-title">Thông tin món ăn</h1>

                <div class="info-block">
                    <h2 class="food-name"><%= escapeHtml(food.getName()) %></h2>
                </div>

                <div class="image-block">
                    <img src="${pageContext.request.contextPath}/images/<%= escapeHtml(foodImageFile) %>"
                         alt="<%= escapeHtml(food.getName()) %>"
                         class="food-image"
                         onerror="this.src='${pageContext.request.contextPath}/images/no-image.png';">
                </div>

                <div class="price-block">
                    <span class="price-label">Giá bán</span>
                    <p class="food-price"><%= String.format("%,.0f", food.getPrice()) %> VND</p>
                </div>

                <div class="description-card">
                    <h2>Mô tả món ăn</h2>
                    <p><%= escapeHtml(food.getDescription()) %></p>
                </div>
            <% } else { %>
                <p class="not-found">Không tìm thấy thông tin món ăn!</p>
            <% } %>

            <div class="button-group">
                <a href="<%= escapeHtml(returnUrl) %>" class="back-button">← Quay lại</a>
            </div>
        </div>
    </body>
</html>
