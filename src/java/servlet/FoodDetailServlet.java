package servlet;

import dao.FoodDAO;
import model.Food;
import java.io.IOException;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "FoodDetailServlet", urlPatterns = {"/FoodDetailServlet"})
public class FoodDetailServlet extends HttpServlet {

    private final FoodDAO foodDAO = new FoodDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String foodIdStr = request.getParameter("foodId");
        if (foodIdStr == null || foodIdStr.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing foodId parameter.");
            return;
        }

        int foodId;
        try {
            foodId = Integer.parseInt(foodIdStr.trim());
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid foodId parameter.");
            return;
        }

        Food food;
        try {
            food = foodDAO.getFoodDetail(foodId);
        } catch (SQLException ex) {
            Logger.getLogger(FoodDetailServlet.class.getName()).log(Level.SEVERE, null, ex);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Unable to load food details.");
            return;
        }

        if (food != null) {
            HttpSession session = request.getSession(false);
            String returnUrl = request.getParameter("returnUrl");
            if ((returnUrl == null || returnUrl.isEmpty()) && session != null) {
                returnUrl = (String) session.getAttribute("lastSearchUrl");
            }
            if (returnUrl == null || returnUrl.isEmpty()) {
                returnUrl = request.getContextPath() + "/SearchFoodServlet";
            }

            request.setAttribute("returnUrl", returnUrl);
            request.setAttribute("foodDetail", food);
            request.getRequestDispatcher("/WEB-INF/Customer/FoodDetailInterface.jsp").forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Food item not found.");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
