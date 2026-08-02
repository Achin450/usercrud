package com.example.usercrud.dao;

import com.example.usercrud.model.User;
import com.example.usercrud.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Data Access Object (DAO) for User entity managing JDBC database operations.
 */
public class UserDAO {

    private static final Logger LOGGER = Logger.getLogger(UserDAO.class.getName());

    // SQL Statements
    private static final String INSERT_USER_SQL = 
            "INSERT INTO users (name, email, password, created_at) VALUES (?, ?, ?, NOW())";

    private static final String SELECT_USER_BY_ID = 
            "SELECT id, name, email, password, created_at FROM users WHERE id = ?";

    private static final String SELECT_ALL_USERS = 
            "SELECT id, name, email, password, created_at FROM users ORDER BY id DESC";

    private static final String UPDATE_USER_SQL = 
            "UPDATE users SET name = ?, email = ? WHERE id = ?";

    private static final String UPDATE_USER_WITH_PASSWORD_SQL = 
            "UPDATE users SET name = ?, email = ?, password = ? WHERE id = ?";

    private static final String DELETE_USER_SQL = 
            "DELETE FROM users WHERE id = ?";

    private static final String SEARCH_USERS_SQL = 
            "SELECT id, name, email, password, created_at FROM users WHERE name LIKE ? OR email LIKE ? ORDER BY id DESC";

    private static final String CHECK_EMAIL_EXISTS_SQL = 
            "SELECT COUNT(*) FROM users WHERE email = ? AND id != ?";

    private static final String COUNT_USERS_SQL = 
            "SELECT COUNT(*) FROM users WHERE name LIKE ? OR email LIKE ?";

    /**
     * Inserts a new user record into the database.
     * @param user User object containing details to insert
     * @return true if insertion succeeded, false otherwise
     */
    public boolean insertUser(User user) throws SQLException {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(INSERT_USER_SQL, Statement.RETURN_GENERATED_KEYS)) {

            preparedStatement.setString(1, user.getName());
            preparedStatement.setString(2, user.getEmail());
            preparedStatement.setString(3, user.getPassword());

            int affectedRows = preparedStatement.executeUpdate();

            if (affectedRows > 0) {
                try (ResultSet generatedKeys = preparedStatement.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        user.setId(generatedKeys.getInt(1));
                    }
                }
                return true;
            }
            return false;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error inserting user: " + user.getEmail(), e);
            throw e;
        }
    }

    /**
     * Retrieves a user by primary key ID.
     * @param id User ID
     * @return User object if found, null otherwise
     */
    public User getUserById(int id) throws SQLException {
        User user = null;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_USER_BY_ID)) {

            preparedStatement.setInt(1, id);
            try (ResultSet rs = preparedStatement.executeQuery()) {
                if (rs.next()) {
                    user = mapResultSetToUser(rs);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error selecting user by ID: " + id, e);
            throw e;
        }
        return user;
    }

    /**
     * Retrieves all user records.
     * @return List of User objects
     */
    public List<User> getAllUsers() throws SQLException {
        List<User> users = new ArrayList<>();
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_ALL_USERS);
             ResultSet rs = preparedStatement.executeQuery()) {

            while (rs.next()) {
                users.add(mapResultSetToUser(rs));
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error retrieving all users", e);
            throw e;
        }
        return users;
    }

    /**
     * Updates an existing user's information.
     * @param user User object with updated details
     * @return true if update succeeded, false otherwise
     */
    public boolean updateUser(User user) throws SQLException {
        boolean updated;
        boolean hasPasswordUpdate = user.getPassword() != null && !user.getPassword().trim().isEmpty();
        String sql = hasPasswordUpdate ? UPDATE_USER_WITH_PASSWORD_SQL : UPDATE_USER_SQL;

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setString(1, user.getName());
            preparedStatement.setString(2, user.getEmail());

            if (hasPasswordUpdate) {
                preparedStatement.setString(3, user.getPassword());
                preparedStatement.setInt(4, user.getId());
            } else {
                preparedStatement.setInt(3, user.getId());
            }

            updated = preparedStatement.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error updating user ID: " + user.getId(), e);
            throw e;
        }
        return updated;
    }

    /**
     * Deletes a user record by ID.
     * @param id User ID to delete
     * @return true if deletion succeeded, false otherwise
     */
    public boolean deleteUser(int id) throws SQLException {
        boolean rowDeleted;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(DELETE_USER_SQL)) {
            statement.setInt(1, id);
            rowDeleted = statement.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error deleting user ID: " + id, e);
            throw e;
        }
        return rowDeleted;
    }

    /**
     * Searches for users matching a search keyword in name or email.
     * @param keyword Search term
     * @return List of matching User objects
     */
    public List<User> searchUsers(String keyword) throws SQLException {
        List<User> users = new ArrayList<>();
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(SEARCH_USERS_SQL)) {
            String searchPattern = "%" + (keyword != null ? keyword.trim() : "") + "%";
            statement.setString(1, searchPattern);
            statement.setString(2, searchPattern);

            try (ResultSet rs = statement.executeQuery()) {
                while (rs.next()) {
                    users.add(mapResultSetToUser(rs));
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error searching users with keyword: " + keyword, e);
            throw e;
        }
        return users;
    }

    /**
     * Retrieves paginated, sorted, and filtered user list.
     */
    public List<User> getUsersPaginated(int page, int pageSize, String search, String sortBy, String sortOrder) throws SQLException {
        List<User> users = new ArrayList<>();
        int offset = (page - 1) * pageSize;

        // Sanitize sortBy column to prevent SQL injection
        String validSortBy = "id";
        if ("name".equalsIgnoreCase(sortBy)) validSortBy = "name";
        else if ("email".equalsIgnoreCase(sortBy)) validSortBy = "email";
        else if ("created_at".equalsIgnoreCase(sortBy)) validSortBy = "created_at";

        String validSortOrder = "DESC".equalsIgnoreCase(sortOrder) ? "DESC" : "ASC";

        String sql = "SELECT id, name, email, password, created_at FROM users " +
                     "WHERE name LIKE ? OR email LIKE ? " +
                     "ORDER BY " + validSortBy + " " + validSortOrder + " " +
                     "LIMIT ? OFFSET ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            String searchPattern = "%" + (search != null ? search.trim() : "") + "%";
            statement.setString(1, searchPattern);
            statement.setString(2, searchPattern);
            statement.setInt(3, pageSize);
            statement.setInt(4, offset);

            try (ResultSet rs = statement.executeQuery()) {
                while (rs.next()) {
                    users.add(mapResultSetToUser(rs));
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error fetching paginated users", e);
            throw e;
        }
        return users;
    }

    /**
     * Returns total user count matching search criteria.
     */
    public int getTotalUserCount(String search) throws SQLException {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(COUNT_USERS_SQL)) {

            String searchPattern = "%" + (search != null ? search.trim() : "") + "%";
            statement.setString(1, searchPattern);
            statement.setString(2, searchPattern);

            try (ResultSet rs = statement.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error getting total user count", e);
            throw e;
        }
        return 0;
    }

    /**
     * Checks if an email is already registered by another user.
     */
    public boolean isEmailExists(String email, int excludeId) throws SQLException {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(CHECK_EMAIL_EXISTS_SQL)) {

            statement.setString(1, email != null ? email.trim() : "");
            statement.setInt(2, excludeId);

            try (ResultSet rs = statement.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error checking duplicate email: " + email, e);
            throw e;
        }
        return false;
    }

    // Helper method to map ResultSet row to User object
    private User mapResultSetToUser(ResultSet rs) throws SQLException {
        User user = new User();
        user.setId(rs.getInt("id"));
        user.setName(rs.getString("name"));
        user.setEmail(rs.getString("email"));
        user.setPassword(rs.getString("password"));
        user.setCreatedAt(rs.getTimestamp("created_at"));
        return user;
    }
}
