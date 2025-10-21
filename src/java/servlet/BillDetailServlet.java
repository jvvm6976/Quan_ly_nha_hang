package servlet;

import dao.BillDAO;
import model.Bill;
import java.io.IOException;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "BillDetailServlet", urlPatterns = {"/BillDetailServlet"})
public class BillDetailServlet extends HttpServlet {

    private BillDAO billDAO = new BillDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String billId = request.getParameter("billId");

        if (billId == null || billId.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Thiếu thông tin billId!");
            return;
        }

        try {
            Bill bill = billDAO.getBillDetail(billId);

            if (bill != null) {
                request.setAttribute("billDetail", bill);
                request.getRequestDispatcher("/WEB-INF/Manager/BillDetailInterface.jsp")
                        .forward(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND,
                        "Không tìm thấy hóa đơn!");
            }

        } catch (SQLException ex) {
            Logger.getLogger(BillDetailServlet.class.getName()).log(Level.SEVERE, null, ex);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Lỗi khi lấy chi tiết hóa đơn!");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
