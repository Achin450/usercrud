package com.example.usercrud.controller;

import com.example.usercrud.dao.UserDAO;
import com.example.usercrud.model.User;
import com.example.usercrud.util.DBConnection;
import com.example.usercrud.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.regex.Pattern;

/**
 * Controller Servlet managing web routing and User CRUD workflows.
 */
@WebServlet(urlPatterns = {"/", "/index", "/list", "/add", "/insert", "/edit", "/update", "/delete"})
public class UserServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final Pattern EMAIL_PATTERN = Pattern.compile("^[A-Za-z0-9+_.-]+@(.+)$");

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        this.userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processFlashMessages(request);
        String action = request.getServletPath();

        try {
            switch (action) {
                case "/add":
                    showAddForm(request, response);
                    break;
                case "/edit":
                    showEditForm(request, response);
                    break;
                case "/delete":
                    deleteUser(request, response);
                    break;
                case "/list":
                    listUsers(request, response);
                    break;
                case "/":
                case "/index":
                default:
                    showDashboard(request, response);
                    break;
            }
        } catch (Exception ex) {
            handleError(request, response, "An unexpected server error occurred.", ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processFlashMessages(request);
        String action = request.getServletPath();

        try {
            switch (action) {
                case "/insert":
                    insertUser(request, response);
                    break;
                case "/update":
                    updateUser(request, response);
                    break;
                case "/delete":
                    deleteUser(request, response);
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/list");
                    break;
            }
        } catch (Exception ex) {
            handleError(request, response, "An unexpected server error occurred during submission.", ex);
        }
    }

    private void showDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int totalUsers = userDAO.getTotalUserCount("");
            boolean dbConnected = DBConnection.testConnection();
            List<User> recentUsers = userDAO.getUsersPaginated(1, 5, "", "id", "DESC");

            request.setAttribute("totalUsers", totalUsers);
            request.setAttribute("dbConnected", dbConnected);
            request.setAttribute("recentUsers", recentUsers);

            request.getRequestDispatcher("/index.jsp").forward(request, response);
        } catch (SQLException e) {
            handleError(request, response, "Failed to load dashboard metrics.", e);
        }
    }

    private void listUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int page = 1;
            int pageSize = 10;

            String pageParam = request.getParameter("page");
            if (pageParam != null && !pageParam.trim().isEmpty()) {
                try {
                    page = Integer.parseInt(pageParam);
                    if (page < 1) page = 1;
                } catch (NumberFormatException ignored) {}
            }

            String search = request.getParameter("search");
            if (search == null) search = "";

            String sortBy = request.getParameter("sortBy");
            if (sortBy == null || sortBy.isEmpty()) sortBy = "id";

            String sortOrder = request.getParameter("sortOrder");
            if (sortOrder == null || sortOrder.isEmpty()) sortOrder = "DESC";

            int totalRecords = userDAO.getTotalUserCount(search);
            int totalPages = (int) Math.ceil((double) totalRecords / pageSize);
            if (totalPages == 0) totalPages = 1;
            if (page > totalPages) page = totalPages;

            List<User> listUser = userDAO.getUsersPaginated(page, pageSize, search, sortBy, sortOrder);

            request.setAttribute("listUser", listUser);
            request.setAttribute("currentPage", page);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("totalRecords", totalRecords);
            request.setAttribute("search", search);
            request.setAttribute("sortBy", sortBy);
            request.setAttribute("sortOrder", sortOrder);

            request.getRequestDispatcher("/listUsers.jsp").forward(request, response);
        } catch (SQLException e) {
            handleError(request, response, "Error fetching user list from database.", e);
        }
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/addUser.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            setFlash(request, "Invalid user ID.", "danger");
            response.sendRedirect(request.getContextPath() + "/list");
            return;
        }

        try {
            int id = Integer.parseInt(idParam);
            User existingUser = userDAO.getUserById(id);
            if (existingUser != null) {
                request.setAttribute("user", existingUser);
                request.getRequestDispatcher("/editUser.jsp").forward(request, response);
            } else {
                setFlash(request, "User not found with ID: " + id, "warning");
                response.sendRedirect(request.getContextPath() + "/list");
            }
        } catch (NumberFormatException e) {
            setFlash(request, "Invalid numeric format for user ID.", "danger");
            response.sendRedirect(request.getContextPath() + "/list");
        } catch (SQLException e) {
            handleError(request, response, "Error retrieving user for editing.", e);
        }
    }

    private void insertUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Server-side Validation
        StringBuilder errors = new StringBuilder();
        if (name == null || name.trim().isEmpty()) {
            errors.append("Full Name is required. ");
        }
        if (email == null || email.trim().isEmpty()) {
            errors.append("Email address is required. ");
        } else if (!EMAIL_PATTERN.matcher(email.trim()).matches()) {
            errors.append("Please enter a valid email address. ");
        }
        if (password == null || password.length() < 6) {
            errors.append("Password must be at least 6 characters long. ");
        }

        if (errors.length() > 0) {
            request.setAttribute("errorMessage", errors.toString().trim());
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.getRequestDispatcher("/addUser.jsp").forward(request, response);
            return;
        }

        try {
            // Check for duplicate email
            if (userDAO.isEmailExists(email.trim(), 0)) {
                request.setAttribute("errorMessage", "Email '" + email.trim() + "' is already registered.");
                request.setAttribute("name", name);
                request.setAttribute("email", email);
                request.getRequestDispatcher("/addUser.jsp").forward(request, response);
                return;
            }

            // Secure Hash Password using BCrypt
            String hashedPassword = PasswordUtil.hashPassword(password);

            User newUser = new User(name.trim(), email.trim(), hashedPassword);
            if (userDAO.insertUser(newUser)) {
                setFlash(request, "User '" + name.trim() + "' created successfully!", "success");
                response.sendRedirect(request.getContextPath() + "/list");
            } else {
                request.setAttribute("errorMessage", "Failed to create user. Please try again.");
                request.getRequestDispatcher("/addUser.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            handleError(request, response, "Database error during user registration.", e);
        }
    }

    private void updateUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (idParam == null || idParam.trim().isEmpty()) {
            setFlash(request, "Invalid user ID.", "danger");
            response.sendRedirect(request.getContextPath() + "/list");
            return;
        }

        int id;
        try {
            id = Integer.parseInt(idParam);
        } catch (NumberFormatException e) {
            setFlash(request, "Invalid numeric format for user ID.", "danger");
            response.sendRedirect(request.getContextPath() + "/list");
            return;
        }

        // Server-side Validation
        StringBuilder errors = new StringBuilder();
        if (name == null || name.trim().isEmpty()) {
            errors.append("Full Name is required. ");
        }
        if (email == null || email.trim().isEmpty()) {
            errors.append("Email address is required. ");
        } else if (!EMAIL_PATTERN.matcher(email.trim()).matches()) {
            errors.append("Please enter a valid email address. ");
        }
        if (password != null && !password.trim().isEmpty() && password.length() < 6) {
            errors.append("New password must be at least 6 characters long if changed. ");
        }

        if (errors.length() > 0) {
            User current = new User();
            current.setId(id);
            current.setName(name);
            current.setEmail(email);

            request.setAttribute("user", current);
            request.setAttribute("errorMessage", errors.toString().trim());
            request.getRequestDispatcher("/editUser.jsp").forward(request, response);
            return;
        }

        try {
            // Check for duplicate email excluding current user
            if (userDAO.isEmailExists(email.trim(), id)) {
                User current = new User();
                current.setId(id);
                current.setName(name);
                current.setEmail(email);

                request.setAttribute("user", current);
                request.setAttribute("errorMessage", "Email '" + email.trim() + "' is already used by another account.");
                request.getRequestDispatcher("/editUser.jsp").forward(request, response);
                return;
            }

            User userToUpdate = new User();
            userToUpdate.setId(id);
            userToUpdate.setName(name.trim());
            userToUpdate.setEmail(email.trim());

            if (password != null && !password.trim().isEmpty()) {
                userToUpdate.setPassword(PasswordUtil.hashPassword(password));
            }

            if (userDAO.updateUser(userToUpdate)) {
                setFlash(request, "User details updated successfully!", "success");
                response.sendRedirect(request.getContextPath() + "/list");
            } else {
                setFlash(request, "Could not update user details.", "warning");
                response.sendRedirect(request.getContextPath() + "/list");
            }
        } catch (SQLException e) {
            handleError(request, response, "Database error during user update.", e);
        }
    }

    private void deleteUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam != null && !idParam.trim().isEmpty()) {
            try {
                int id = Integer.parseInt(idParam);
                if (userDAO.deleteUser(id)) {
                    setFlash(request, "User ID #" + id + " was deleted successfully.", "success");
                } else {
                    setFlash(request, "User ID #" + id + " could not be found or deleted.", "warning");
                }
            } catch (NumberFormatException e) {
                setFlash(request, "Invalid numeric format for user ID.", "danger");
            } catch (SQLException e) {
                setFlash(request, "Cannot delete user due to database constraints.", "danger");
            }
        } else {
            setFlash(request, "User ID required for deletion.", "warning");
        }
        response.sendRedirect(request.getContextPath() + "/list");
    }

    private void setFlash(HttpServletRequest request, String message, String type) {
        HttpSession session = request.getSession();
        session.setAttribute("flashMessage", message);
        session.setAttribute("flashType", type);
    }

    private void processFlashMessages(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            String flashMessage = (String) session.getAttribute("flashMessage");
            String flashType = (String) session.getAttribute("flashType");

            if (flashMessage != null) {
                request.setAttribute("flashMessage", flashMessage);
                request.setAttribute("flashType", flashType != null ? flashType : "info");
                session.removeAttribute("flashMessage");
                session.removeAttribute("flashType");
            }
        }
    }

    private void handleError(HttpServletRequest request, HttpServletResponse response, String userFriendlyMessage, Exception ex)
            throws ServletException, IOException {
        getServletContext().log("Error in UserServlet: " + userFriendlyMessage, ex);
        request.setAttribute("errorMessage", userFriendlyMessage + " (" + ex.getMessage() + ")");
        request.getRequestDispatcher("/listUsers.jsp").forward(request, response);
    }
}
