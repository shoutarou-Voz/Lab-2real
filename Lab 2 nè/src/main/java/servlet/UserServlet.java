package servlet;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.User;

@WebServlet("/user")
public class UserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<User> users = Arrays.asList(
            new User("Username 1", "Password 1", true),
            new User("Username 2", "Password 2", false),
            new User("Username 3", "Password 3", true)
        );

        req.setAttribute("message", "Quản lý người sử dụng!");
        req.setAttribute("form", users.get(0));
        req.setAttribute("items", users);

        req.getRequestDispatcher("/views/user/index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String username = req.getParameter("username");
        String password = req.getParameter("password");
        boolean remember = req.getParameter("remember") != null;

        User newUser = new User(username, password, remember);

        List<User> users = Arrays.asList(
            newUser,
            new User("Username 2", "Password 2", false),
            new User("Username 3", "Password 3", true)
        );

        req.setAttribute("message", "Đã tạo người dùng: " + username);
        req.setAttribute("form", newUser);
        req.setAttribute("items", users);

        req.getRequestDispatcher("/views/user/index.jsp").forward(req, resp);
    }
}
