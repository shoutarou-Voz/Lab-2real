package servlet;

import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Item;

@WebServlet("/detail")
public class DetailServlet extends HttpServlet {

    private static final SimpleDateFormat DF = new SimpleDateFormat("yyyy-MM-dd");

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Item item = buildItem(req);
        req.setAttribute("item", item);
        req.getRequestDispatcher("/views/item/detail.jsp").forward(req, resp);
    }

    private Item buildItem(HttpServletRequest req) {
        String name = defaultString(req.getParameter("name"), "Nokia 2020");
        String image = defaultString(req.getParameter("image"), "nokia.png");
        double price = parseDouble(req.getParameter("price"), 500);
        double discount = parseDouble(req.getParameter("discount"), 0.10);
        Date date = parseDate(req.getParameter("date"));

        return new Item(name, image, price, discount, date);
    }

    private String defaultString(String value, String fallback) {
        return value == null || value.trim().isEmpty() ? fallback : value.trim();
    }

    private double parseDouble(String value, double fallback) {
        if (value == null || value.trim().isEmpty()) {
            return fallback;
        }
        try {
            return Double.parseDouble(value.trim());
        } catch (NumberFormatException ex) {
            return fallback;
        }
    }

    private Date parseDate(String value) {
        if (value == null || value.trim().isEmpty()) {
            return new Date();
        }
        try {
            return DF.parse(value.trim());
        } catch (ParseException ex) {
            return new Date();
        }
    }
}
