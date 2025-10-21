package servlet;

import dao.BillDAO;
import model.Bill;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "BillListServlet", urlPatterns = {"/BillListServlet"})
public class BillListServlet extends HttpServlet {

    private BillDAO billDAO = new BillDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String customerIdStr = request.getParameter("customerId");
        String customerName = request.getParameter("customerName");

        if (customerIdStr == null || customerIdStr.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Thiếu thông tin customerId!");
            return;
        }

        try {
            Integer customerId = Integer.parseInt(customerIdStr);

            List<Bill> billList = billDAO.getBillList(customerId);

            request.setAttribute("billList", billList);
            request.setAttribute("customerId", customerId);
            request.setAttribute("customerName", customerName);

            request.getRequestDispatcher("/WEB-INF/Manager/BillListInterface.jsp")
                    .forward(request, response);

        } catch (NumberFormatException ex) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "customerId không hợp lệ!");
        } catch (SQLException ex) {
            Logger.getLogger(BillListServlet.class.getName()).log(Level.SEVERE, null, ex);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Lỗi khi lấy danh sách hóa đơn!");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
