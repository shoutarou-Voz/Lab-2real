package servlet;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Item;

@WebServlet("/list")
public class ListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<Item> items = Arrays.asList(
            new Item("Nokia 2020", "nokia.png", 500, 0.10),
            new Item("Samsung Galaxy", "sp1.jpg", 900, 0.15),
            new Item("iPhone 15", "sp2.jpg", 1200, 0.20),
            new Item("Xiaomi Redmi", "sp3.jpg", 180, 0.05),
            new Item("OPPO Reno", "sp4.jpg", 250, 0.12),
            new Item("Vivo Y Series", "sp5.jpg", 95, 0.00)
        );

        req.setAttribute("items", items);
        req.getRequestDispatcher("/views/item/list.jsp").forward(req, resp);
    }
}
