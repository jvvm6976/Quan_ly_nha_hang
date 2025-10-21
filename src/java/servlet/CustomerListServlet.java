package servlet;

import dao.CustomerStatisticsDAO;
import model.CustomerStatistics;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "CustomerListServlet", urlPatterns = {"/CustomerListServlet"})
public class CustomerListServlet extends HttpServlet {

    private CustomerStatisticsDAO customerStatisticsDAO = new CustomerStatisticsDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");

        List<CustomerStatistics> customerList = null;

        try {
            if (startDateStr != null && !startDateStr.isEmpty()
                    && endDateStr != null && !endDateStr.isEmpty()) {

                // Parse dates from string
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Date startDate = sdf.parse(startDateStr);
                Date endDate = sdf.parse(endDateStr);

                // Convert to Timestamp
                Timestamp startTimestamp = new Timestamp(startDate.getTime());
                Timestamp endTimestamp = new Timestamp(endDate.getTime() + 86400000 - 1); // End of day

                // Get filtered customer list
                customerList = customerStatisticsDAO.getCustomerList(startTimestamp, endTimestamp);

                request.setAttribute("startDate", startDateStr);
                request.setAttribute("endDate", endDateStr);
            } else {
                // Get all customers
                customerList = customerStatisticsDAO.getAllCustomers();
            }

            request.setAttribute("customerList", customerList);
            request.getRequestDispatcher("/WEB-INF/Manager/CustomerListInterface.jsp")
                    .forward(request, response);

        } catch (SQLException ex) {
            Logger.getLogger(CustomerListServlet.class.getName()).log(Level.SEVERE, null, ex);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Lỗi khi lấy danh sách khách hàng!");
        } catch (ParseException ex) {
            Logger.getLogger(CustomerListServlet.class.getName()).log(Level.SEVERE, null, ex);
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Định dạng ngày không hợp lệ!");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
