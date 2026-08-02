<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>

<c:set var="pageTitle" value="User Directory - User Management System" />
<%@ include file="/includes/header.jsp" %>
<%@ include file="/includes/navbar.jsp" %>

<main class="py-4">
    <div class="container">

        <!-- Flash Alert Message -->
        <c:if test="${not empty flashMessage}">
            <div class="alert alert-${flashType} alert-dismissible fade show alert-custom mb-4" role="alert">
                <i class="fa-solid ${flashType == 'success' ? 'fa-circle-check' : 'fa-circle-exclamation'} me-2"></i>
                <c:out value="${flashMessage}" />
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <!-- Top Header & Search Bar -->
        <div class="card custom-card mb-4 p-4">
            <div class="row align-items-center g-3">
                <div class="col-md-5">
                    <h2 class="page-title mb-0"><i class="fa-solid fa-address-book text-primary me-2"></i>User Directory</h2>
                    <p class="text-muted mb-0 small">Manage, filter, and organize registered user accounts (<c:out value="${totalRecords}" /> total)</p>
                </div>
                
                <div class="col-md-7">
                    <form action="${pageContext.request.contextPath}/list" method="get" class="row g-2 align-items-center justify-content-md-end">
                        <input type="hidden" name="sortBy" value="<c:out value='${sortBy}' />">
                        <input type="hidden" name="sortOrder" value="<c:out value='${sortOrder}' />">

                        <div class="col-sm-7 position-relative">
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0"><i class="fa-solid fa-magnifying-glass text-muted"></i></span>
                                <input type="text" class="form-control border-start-0 ps-0" id="searchInput" name="search" 
                                       placeholder="Search name or email..." value="<c:out value='${search}' />">
                                <button type="button" class="btn btn-link text-muted position-absolute end-0 top-50 translate-middle-y me-2 p-0 text-decoration-none" 
                                        id="clearSearch" style="display: ${not empty search ? 'block' : 'none'}; z-index: 5;">
                                    <i class="fa-solid fa-xmark"></i>
                                </button>
                            </div>
                        </div>

                        <div class="col-sm-auto">
                            <button type="submit" class="btn btn-primary w-100 btn-rounded">
                                <i class="fa-solid fa-filter me-1"></i> Search
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <!-- Users Data Table Card -->
        <div class="card custom-card">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-custom align-middle">
                        <thead>
                            <tr>
                                <th>
                                    <a href="${pageContext.request.contextPath}/list?search=${search}&sortBy=id&sortOrder=${sortBy == 'id' && sortOrder == 'ASC' ? 'DESC' : 'ASC'}" 
                                       class="text-decoration-none text-dark">
                                        ID 
                                        <i class="fa-solid ${sortBy == 'id' ? (sortOrder == 'ASC' ? 'fa-sort-up' : 'fa-sort-down') : 'fa-sort'} text-muted ms-1"></i>
                                    </a>
                                </th>
                                <th>
                                    <a href="${pageContext.request.contextPath}/list?search=${search}&sortBy=name&sortOrder=${sortBy == 'name' && sortOrder == 'ASC' ? 'DESC' : 'ASC'}" 
                                       class="text-decoration-none text-dark">
                                        Full Name 
                                        <i class="fa-solid ${sortBy == 'name' ? (sortOrder == 'ASC' ? 'fa-sort-up' : 'fa-sort-down') : 'fa-sort'} text-muted ms-1"></i>
                                    </a>
                                </th>
                                <th>
                                    <a href="${pageContext.request.contextPath}/list?search=${search}&sortBy=email&sortOrder=${sortBy == 'email' && sortOrder == 'ASC' ? 'DESC' : 'ASC'}" 
                                       class="text-decoration-none text-dark">
                                        Email Address 
                                        <i class="fa-solid ${sortBy == 'email' ? (sortOrder == 'ASC' ? 'fa-sort-up' : 'fa-sort-down') : 'fa-sort'} text-muted ms-1"></i>
                                    </a>
                                </th>
                                <th>
                                    <a href="${pageContext.request.contextPath}/list?search=${search}&sortBy=created_at&sortOrder=${sortBy == 'created_at' && sortOrder == 'ASC' ? 'DESC' : 'ASC'}" 
                                       class="text-decoration-none text-dark">
                                        Created Date 
                                        <i class="fa-solid ${sortBy == 'created_at' ? (sortOrder == 'ASC' ? 'fa-sort-up' : 'fa-sort-down') : 'fa-sort'} text-muted ms-1"></i>
                                    </a>
                                </th>
                                <th class="text-center">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty listUser}">
                                    <c:forEach var="user" items="${listUser}">
                                        <tr>
                                            <td class="fw-bold text-secondary">#<c:out value="${user.id}" /></td>
                                            <td>
                                                <div class="d-flex align-items-center">
                                                    <div class="avatar-circle">
                                                        <c:out value="${user.name.substring(0, 1).toUpperCase()}" />
                                                    </div>
                                                    <span class="fw-semibold text-dark"><c:out value="${user.name}" /></span>
                                                </div>
                                            </td>
                                            <td>
                                                <a href="mailto:${user.email}" class="text-decoration-none text-secondary">
                                                    <i class="fa-regular fa-envelope me-1 text-primary"></i><c:out value="${user.email}" />
                                                </a>
                                            </td>
                                            <td>
                                                <span class="badge bg-light text-dark border">
                                                    <i class="fa-regular fa-calendar me-1"></i>
                                                    <fmt:formatDate value="${user.createdAt}" pattern="MMM dd, yyyy HH:mm" />
                                                </span>
                                            </td>
                                            <td class="text-center">
                                                <a href="${pageContext.request.contextPath}/edit?id=${user.id}" 
                                                   class="btn btn-outline-primary btn-action me-1" title="Edit User">
                                                    <i class="fa-solid fa-pen-to-square"></i>
                                                </a>
                                                <button type="button" class="btn btn-outline-danger btn-action" 
                                                        data-bs-toggle="modal" data-bs-target="#deleteConfirmModal"
                                                        data-user-id="${user.id}" data-user-name="<c:out value='${user.name}' />" 
                                                        title="Delete User">
                                                    <i class="fa-solid fa-trash-can"></i>
                                                </button>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <!-- Empty State UI -->
                                    <tr>
                                        <td colspan="5">
                                            <div class="empty-state">
                                                <i class="fa-solid fa-user-slash empty-state-icon"></i>
                                                <h5 class="fw-bold">No Users Found</h5>
                                                <p class="text-muted mb-3">
                                                    <c:choose>
                                                        <c:when test="${not empty search}">
                                                            No results matching "<strong><c:out value="${search}" /></strong>". Try searching another keyword.
                                                        </c:when>
                                                        <c:otherwise>
                                                            The user database is currently empty. Click below to add your first user.
                                                        </c:otherwise>
                                                    </c:choose>
                                                </p>
                                                <c:choose>
                                                    <c:when test="${not empty search}">
                                                        <a href="${pageContext.request.contextPath}/list" class="btn btn-outline-secondary btn-rounded me-2">Clear Search Filter</a>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <a href="${pageContext.request.contextPath}/add" class="btn btn-primary btn-rounded"><i class="fa-solid fa-plus-circle me-1"></i> Add User</a>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Table Footer Pagination -->
            <c:if test="${totalPages > 1}">
                <div class="card-footer bg-white py-3 d-flex justify-content-between align-items-center">
                    <small class="text-muted">
                        Page <strong class="text-dark"><c:out value="${currentPage}" /></strong> of <strong class="text-dark"><c:out value="${totalPages}" /></strong>
                    </small>
                    <nav aria-label="User directory navigation">
                        <ul class="pagination pagination-sm mb-0">
                            <!-- Previous Page -->
                            <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                                <a class="page-link" href="${pageContext.request.contextPath}/list?page=${currentPage - 1}&search=${search}&sortBy=${sortBy}&sortOrder=${sortOrder}">
                                    <i class="fa-solid fa-chevron-left"></i>
                                </a>
                            </li>

                            <!-- Page Numbers -->
                            <c:forEach var="p" begin="1" end="${totalPages}">
                                <li class="page-item ${p == currentPage ? 'active' : ''}">
                                    <a class="page-link" href="${pageContext.request.contextPath}/list?page=${p}&search=${search}&sortBy=${sortBy}&sortOrder=${sortOrder}">
                                        <c:out value="${p}" />
                                    </a>
                                </li>
                            </c:forEach>

                            <!-- Next Page -->
                            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                                <a class="page-link" href="${pageContext.request.contextPath}/list?page=${currentPage + 1}&search=${search}&sortBy=${sortBy}&sortOrder=${sortOrder}">
                                    <i class="fa-solid fa-chevron-right"></i>
                                </a>
                            </li>
                        </ul>
                    </nav>
                </div>
            </if>
        </div>

    </div>
</main>

<!-- Delete Confirmation Modal -->
<div class="modal fade" id="deleteConfirmModal" tabindex="-1" aria-labelledby="deleteModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title fw-bold" id="deleteModalLabel">
                    <i class="fa-solid fa-triangle-exclamation me-2"></i>Confirm Deletion
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body p-4 text-center">
                <i class="fa-solid fa-user-xmark text-danger fa-4x mb-3"></i>
                <h5 class="fw-bold text-dark mb-2">Are you sure?</h5>
                <p class="text-muted mb-0">
                    You are about to permanently delete user <strong id="deleteUserName" class="text-dark">User</strong>. This action cannot be undone.
                </p>
            </div>
            <div class="modal-footer bg-light border-0">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <form id="deleteForm" action="${pageContext.request.contextPath}/delete" method="post" class="d-inline">
                    <input type="hidden" name="id" id="deleteUserIdInput" value="">
                    <button type="submit" class="btn btn-danger btn-rounded">
                        <i class="fa-solid fa-trash-can me-1"></i> Yes, Delete User
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/includes/footer.jsp" %>
