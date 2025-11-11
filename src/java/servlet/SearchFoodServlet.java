package servlet;

import dao.FoodDAO;
import model.Food;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.SQLException;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "SearchFoodServlet", urlPatterns = {"/SearchFoodServlet"})
public class SearchFoodServlet extends HttpServlet {

    FoodDAO foodDAO = new FoodDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String keyword = request.getParameter("keyword");

        if (keyword == null || keyword.trim()=="") {
            session.setAttribute("lastSearchUrl", request.getContextPath() + "/SearchFoodServlet");
            request.getRequestDispatcher("/WEB-INF/Customer/SearchFoodInterface.jsp").forward(request, response);
            return;
        }

        String trimmedKeyword = keyword.trim();

        if (!trimmedKeyword.isEmpty()) {
            List<Food> foodList = null;
            try {
                foodList = foodDAO.getFoodList(trimmedKeyword);
            } catch (SQLException ex) {
                Logger.getLogger(SearchFoodServlet.class.getName()).log(Level.SEVERE, null, ex);
            }
            request.setAttribute("foodList", foodList);
            request.setAttribute("searchKeyword", trimmedKeyword);

            String encodedKeyword = URLEncoder.encode(trimmedKeyword, StandardCharsets.UTF_8);
            session.setAttribute("lastSearchUrl",
                    request.getContextPath() + "/SearchFoodServlet?keyword=" + encodedKeyword);
        }

        request.getRequestDispatcher("/WEB-INF/Customer/SearchFoodInterface.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
