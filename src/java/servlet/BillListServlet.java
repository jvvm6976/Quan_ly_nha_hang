package servlet;

import dao.BillDAO;
import model.Bill;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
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
import model.Customer;

@WebServlet(name = "BillListServlet", urlPatterns = {"/BillListServlet"})
public class BillListServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(BillListServlet.class.getName());
    private static final String VIEW = "/WEB-INF/Manager/BillListInterface.jsp";
    BillDAO billDAO = new BillDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String customerIdStr = request.getParameter("customerId");
        if (customerIdStr == null || customerIdStr.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Thieu thong tin customerId!");
            return;
        }
        Integer customerId;
        try {
            customerId = Integer.parseInt(customerIdStr);
        } catch (NumberFormatException ex) {
            LOGGER.log(Level.WARNING, "customerId khong hop le", ex);
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "customerId khong hop le!");
            return;
        }

        String customerName = request.getParameter("customerName");
        Customer customer= new Customer(customerId,customerName);
        String startIsoParam = request.getParameter("startDate");
        String endIsoParam = request.getParameter("endDate");
        String startDisplayParam = request.getParameter("startDateDisplay");
        String endDisplayParam = request.getParameter("endDateDisplay");

        java.util.function.Predicate<String> hasText = value -> value != null && !value.trim().isEmpty();
        java.util.function.Predicate<String> isValidIso = value -> {
            if (!hasText.test(value) || value.length() != 10) {
                return false;
            }
            if (value.charAt(4) != '-' || value.charAt(7) != '-') {
                return false;
            }
            try {
                Integer.parseInt(value.substring(0, 4));
                int month = Integer.parseInt(value.substring(5, 7));
                int day = Integer.parseInt(value.substring(8, 10));
                return month >= 1 && month <= 12 && day >= 1 && day <= 31;
            } catch (NumberFormatException ex) {
                return false;
            }
        };
        java.util.function.Function<String, String> convertDisplayToIso = value -> {
            if (!hasText.test(value)) {
                return null;
            }
            String[] parts = value.trim().split("[/\\-]");
            if (parts.length != 3) {
                return null;
            }
            String day = parts[0].trim();
            String month = parts[1].trim();
            String year = parts[2].trim();
            if (day.length() == 1) {
                day = "0" + day;
            }
            if (month.length() == 1) {
                month = "0" + month;
            }
            if (day.length() != 2 || month.length() != 2 || year.length() != 4) {
                return null;
            }
            return year + "-" + month + "-" + day;
        };

        String startIso = hasText.test(startDisplayParam) ? convertDisplayToIso.apply(startDisplayParam)
                : (isValidIso.test(startIsoParam) ? startIsoParam : null);
        String endIso = hasText.test(endDisplayParam) ? convertDisplayToIso.apply(endDisplayParam)
                : (isValidIso.test(endIsoParam) ? endIsoParam : null);
        String startDisplay = hasText.test(startDisplayParam) ? startDisplayParam : null;
        String endDisplay = hasText.test(endDisplayParam) ? endDisplayParam : null;

        boolean startProvided = hasText.test(startIsoParam) || hasText.test(startDisplayParam);
        boolean endProvided = hasText.test(endIsoParam) || hasText.test(endDisplayParam);

        String errorMessage = null;
        Timestamp startTimestamp = null;
        Timestamp endTimestamp = null;

        if (!startProvided && !endProvided) {
            errorMessage = "Vui long chon khoang thoi gian de xem hoa don.";
            LOGGER.log(Level.INFO, errorMessage);
        } else if (!startProvided || !endProvided) {
            errorMessage = "Vui long nhap day du ngay bat dau va ngay ket thuc.";
            LOGGER.log(Level.WARNING, "{0} (start={1}, end={2})",
                    new Object[]{errorMessage, startIsoParam, endIsoParam});
        } else if (startIso == null || endIso == null) {
            errorMessage = "Dinh dang ngay khong hop le.";
            LOGGER.log(Level.WARNING, "{0} (start={1}, end={2})",
                    new Object[]{errorMessage, startIsoParam, endIsoParam});
        } else {
            try {
                SimpleDateFormat iso = new SimpleDateFormat("yyyy-MM-dd");
                SimpleDateFormat display = new SimpleDateFormat("dd/MM/yyyy");
                Date startDate = iso.parse(startIso);
                Date endDate = iso.parse(endIso);
                Date today = new Date();
                startDisplay = display.format(startDate);
                endDisplay = display.format(endDate);

                if (startDate.after(endDate)) {
                    errorMessage = "Ngay bat dau phai nho hon hoac bang ngay ket thuc.";
                } else if (startDate.after(today) || endDate.after(today)) {
                    errorMessage = "Ngay bat dau va ngay ket thuc phai nam trong qua khu.";
                } else {
                    startTimestamp = new Timestamp(startDate.getTime());
                    endTimestamp = new Timestamp(endDate.getTime() + 86400000 - 1);
                }

                if (errorMessage != null) {
                    LOGGER.log(Level.WARNING, "{0} (start={1}, end={2})",
                            new Object[]{errorMessage, startIso, endIso});
                }
            } catch (ParseException ex) {
                errorMessage = "Dinh dang ngay khong hop le. Vui long nhap dung dinh dang dd/MM/yyyy.";
                LOGGER.log(Level.INFO, "{0} (rawStart={1}, rawEnd={2})",
                        new Object[]{errorMessage, startIsoParam, endIsoParam});
            }
        }

        StringBuilder backUrl = new StringBuilder(request.getContextPath() + "/CustomerListServlet");
        if (startIso != null && endIso != null) {
            backUrl.append("?startDate=")
                    .append(URLEncoder.encode(startIso, StandardCharsets.UTF_8))
                    .append("&endDate=")
                    .append(URLEncoder.encode(endIso, StandardCharsets.UTF_8));
        }

        List<Bill> billList = null;
        float totalRevenue = 0f;
        int totalBills = 0;

        if (errorMessage == null && startTimestamp != null && endTimestamp != null) {
            try {
                billList = billDAO.getBillList(customerId, startTimestamp, endTimestamp);
                totalRevenue = billDAO.calculateTotalRevenueByCustomer(customerId, startTimestamp, endTimestamp);
            } catch (SQLException ex) {
                LOGGER.log(Level.SEVERE, "Loi khi lay danh sach hoa don", ex);
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                        "Loi khi lay danh sach hoa don!");
                return;
            }

            if (billList != null) {
                totalBills = billList.size();
            }
        }
        request.setAttribute("billList", billList);
        request.setAttribute("customer", customer);
        request.setAttribute("startDate", startIso);
        request.setAttribute("endDate", endIso);
        request.setAttribute("startDateDisplay", startDisplay);
        request.setAttribute("endDateDisplay", endDisplay);
        request.setAttribute("errorMessage", errorMessage);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("totalBills", totalBills);
        request.setAttribute("customerListBackUrl", backUrl.toString());

        request.getRequestDispatcher(VIEW).forward(request, response);
    }
}

