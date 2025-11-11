package servlet;

import dao.BillDAO;
import model.Bill;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "BillDetailServlet", urlPatterns = {"/BillDetailServlet"})
public class BillDetailServlet extends HttpServlet {

    BillDAO billDAO = new BillDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String billId = request.getParameter("billId");
        String customerId = request.getParameter("customerId");
        String customerName = request.getParameter("customerName");
        String startDate = request.getParameter("startDate");
        String endDate = request.getParameter("endDate");

        if (billId == null || billId.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Thiếu thông tin billId!");
            return;
        }

        try {
            Bill bill = billDAO.getBillDetail(billId);

            if (bill != null) {
                request.setAttribute("billDetail", bill);
                List<Map<String, Object>> billItems = billDAO.getOrderItemsByBill(billId);
                request.setAttribute("billItems", billItems);

                // Xây dựng URL để quay lại trang danh sách với đúng các tham số filter
                StringBuilder returnUrl = new StringBuilder(request.getContextPath() + "/BillListServlet");
                String separator = "?";
                if (customerId != null && !customerId.isEmpty()) {
                    returnUrl.append(separator).append("customerId=")
                            .append(URLEncoder.encode(customerId, StandardCharsets.UTF_8));
                    separator = "&";
                }
                if (customerName != null && !customerName.isEmpty()) {
                    returnUrl.append(separator).append("customerName=")
                            .append(URLEncoder.encode(customerName, StandardCharsets.UTF_8));
                    separator = "&";
                }
                if (startDate != null && !startDate.isEmpty()) {
                    returnUrl.append(separator).append("startDate=")
                            .append(URLEncoder.encode(startDate, StandardCharsets.UTF_8));
                    separator = "&";
                }
                if (endDate != null && !endDate.isEmpty()) {
                    returnUrl.append(separator).append("endDate=")
                            .append(URLEncoder.encode(endDate, StandardCharsets.UTF_8));
                }

                request.setAttribute("returnUrl", returnUrl.toString());
                
                // Đảm bảo đường dẫn đến JSP là chính xác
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
}

