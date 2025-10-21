<%@page import="java.util.List"%>
<%@page import="model.Food"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Tìm kiếm món ăn</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/search-food.css">
    </head>
    <body>
        <div class="container">
            <h1>Tìm kiếm món ăn</h1>

            <div class="search-form">
                <form action="${pageContext.request.contextPath}/SearchFoodServlet" method="get">
                    <input type="text"
                        name="keyword"
                        value="${requestScope.searchKeyword}"
                        placeholder="Nhập tên món ăn..."
                        required
                        oninvalid="this.setCustomValidity('Vui lòng nhập tên món ăn')"
                        oninput="this.setCustomValidity('')">

                    <button type="submit">🔍 Tìm kiếm</button>
                </form>
            </div>

            <%
                List<Food> foodList = (List<Food>) request.getAttribute("foodList");
            %>

            <% if (foodList != null && !foodList.isEmpty()) { %>

                <h2>Kết quả tìm kiếm</h2>
                <p class="result-count">Tìm thấy <%= foodList.size() %> món ăn</p>

                <table>
                    <thead>
                        <tr>
                            <th>Tên món ăn</th>
                            <th>Giá bán</th>
                            <th>Hình ảnh</th>
                            <th style="text-align: center;">Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Food food : foodList) {
                               String imageFile = food.getImage();
                               if (imageFile == null || imageFile.isEmpty()) {
                                   imageFile = "no-image.png";
                               } else {
                                   int lastSlash = imageFile.lastIndexOf('/');
                                   if (lastSlash >= 0 && lastSlash < imageFile.length() - 1) {
                                       imageFile = imageFile.substring(lastSlash + 1);
                                   }
                               }
                               String formattedPrice = String.format("%,.0f", food.getPrice());
                        %>
                            <tr>
                                <td><strong><%= food.getName() %></strong></td>
                                <td><span class="price"><%= formattedPrice %> VND</span></td>
                                <td>
                                    <img src="${pageContext.request.contextPath}/images/<%= imageFile %>"
                                         alt="<%= food.getName() %>"
                                         class="food-image"
                                         onerror="this.src='${pageContext.request.contextPath}/images/no-image.png';">
                                </td>
                                <td style="text-align: center;">
                                    <a href="${pageContext.request.contextPath}/FoodDetailServlet?foodId=<%= food.getId() %>"
                                       class="view-detail-btn">
                                        🔎 Xem chi tiết
                                    </a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>

            <% } else if (request.getAttribute("searchKeyword") != null) { %>
                <div class="no-result">
                    <h3>🙁 Không tìm thấy kết quả phù hợp</h3>
                    <p>Vui lòng thử lại với từ khóa khác</p>
                </div>
            <% } %>

        </div>
    </body>
</html>
