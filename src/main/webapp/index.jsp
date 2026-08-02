<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>

<c:set var="pageTitle" value="Dashboard - User Management System" />
<%@ include file="/includes/header.jsp" %>
<%@ include file="/includes/navbar.jsp" %>

<main class="py-4">
    <div class="container">

        <!-- Flash Message Alert -->
        <c:if test="${not empty flashMessage}">
            <div class="alert alert-${flashType} alert-dismissible fade show alert-custom mb-4" role="alert">
                <i class="fa-solid ${flashType == 'success' ? 'fa-circle-check' : 'fa-circle-exclamation'} me-2"></i>
                <c:out value="${flashMessage}" />
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <!-- Welcome Banner -->
        <div class="p-4 p-md-5 mb-4 rounded-4 text-white" style="background: var(--primary-gradient);">
            <div class="row align-items-center">
                <div class="col-lg-8">
                    <h1 class="display-6 fw-bold mb-2">Welcome to User Management Dashboard</h1>
                    <p class="lead mb-0 text-white-50">Enterprise-grade User CRUD System built on Java MVC Architecture with JSP, Servlets, JDBC, MySQL, and Bootstrap 5.</p>
                </div>
                <div class="col-lg-4 text-lg-end mt-3 mt-lg-0">
                    <a href="${pageContext.request.contextPath}/add" class="btn btn-light btn-rounded fw-bold text-primary shadow">
                        <i class="fa-solid fa-plus-circle me-1"></i> Register New User
                    </a>
                </div>
            </div>
        </div>

        <!-- Metric Statistics Cards -->
        <div class="row g-4 mb-4">
            <!-- Total Users Card -->
            <div class="col-md-4">
                <div class="card custom-card stat-card p-3">
                    <div class="d-flex align-items-center">
                        <div>
                            <span class="text-uppercase text-muted fw-bold small">Total Registered Users</span>
                            <h2 class="display-6 fw-bold mb-0 mt-1"><c:out value="${totalUsers}" /></h2>
                        </div>
                    </div>
                    <i class="fa-solid fa-users stat-icon"></i>
                </div>
            </div>

            <!-- Database Status Card -->
            <div class="col-md-4">
                <div class="card custom-card p-3" style="border-left: 5px solid ${dbConnected ? '#198754' : '#dc3545'};">
                    <div class="d-flex align-items-center">
                        <div>
                            <span class="text-uppercase text-muted fw-bold small">MySQL Database Status</span>
                            <h4 class="fw-bold mb-0 mt-2 ${dbConnected ? 'text-success' : 'text-danger'}">
                                <i class="fa-solid ${dbConnected ? 'fa-circle-check' : 'fa-circle-xmark'} me-2"></i>
                                <c:out value="${dbConnected ? 'Connected & Active' : 'Disconnected'}" />
                            </h4>
                        </div>
                    </div>
                    <i class="fa-solid fa-database stat-icon text-muted"></i>
                </div>
            </div>

            <!-- Architecture Card -->
            <div class="col-md-4">
                <div class="card custom-card p-3" style="border-left: 5px solid #0dcaf0;">
                    <div class="d-flex align-items-center">
                        <div>
                            <span class="text-uppercase text-muted fw-bold small">System Security & Engine</span>
                            <h5 class="fw-bold mb-0 mt-2 text-dark">
                                <i class="fa-solid fa-lock text-info me-2"></i>BCrypt Hashing Enabled
                            </h5>
                        </div>
                    </div>
                    <i class="fa-solid fa-shield-halved stat-icon text-info"></i>
                </div>
            </div>
        </div>

        <!-- Recent Registrations Preview -->
        <div class="card custom-card">
            <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center border-0">
                <h5 class="card-title fw-bold mb-0 text-dark">
                    <i class="fa-solid fa-clock-rotate-left text-primary me-2"></i>Recent Registrations
                </h5>
                <a href="${pageContext.request.contextPath}/list" class="btn btn-outline-primary btn-sm btn-rounded">
                    View Full Directory <i class="fa-solid fa-arrow-right ms-1"></i>
                </a>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-custom align-middle">
                        <thead>
                            <tr>
                                <th>User</th>
                                <th>Email</th>
                                <th>Created Date</th>
                                <th class="text-end">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty recentUsers}">
                                    <c:forEach var="u" items="${recentUsers}">
                                        <tr>
                                            <td>
                                                <div class="d-flex align-items-center">
                                                    <div class="avatar-circle">
                                                        <c:out value="${u.name.substring(0, 1).toUpperCase()}" />
                                                    </div>
                                                    <div>
                                                        <span class="fw-semibold text-dark"><c:out value="${u.name}" /></span>
                                                        <br><small class="text-muted">ID: #<c:out value="${u.id}" /></small>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <a href="mailto:${u.email}" class="text-decoration-none text-secondary">
                                                    <i class="fa-regular fa-envelope me-1"></i><c:out value="${u.email}" />
                                                </a>
                                            </td>
                                            <td>
                                                <span class="badge bg-light text-dark border">
                                                    <i class="fa-regular fa-calendar me-1"></i>
                                                    <fmt:formatDate value="${u.createdAt}" pattern="MMM dd, yyyy HH:mm" />
                                                </span>
                                            </td>
                                            <td class="text-end">
                                                <a href="${pageContext.request.contextPath}/edit?id=${u.id}" class="btn btn-outline-primary btn-action me-1" title="Edit User">
                                                    <i class="fa-solid fa-pen-to-square"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="4" class="text-center py-4 text-muted">
                                            No user records available. Click "Add New User" to create one.
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

    </div>
</main>

<%@ include file="/includes/footer.jsp" %>
