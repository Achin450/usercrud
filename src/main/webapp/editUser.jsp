<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<c:set var="pageTitle" value="Edit User - User Management System" />
<%@ include file="/includes/header.jsp" %>
<%@ include file="/includes/navbar.jsp" %>

<main class="py-4">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-7 col-md-9">

                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h2 class="page-title"><i class="fa-solid fa-user-pen text-primary me-2"></i>Edit User Account</h2>
                        <p class="text-muted mb-0">Update account credentials for User ID #<c:out value="${user.id}" /></p>
                    </div>
                    <a href="${pageContext.request.contextPath}/list" class="btn btn-outline-secondary btn-rounded">
                        <i class="fa-solid fa-arrow-left me-1"></i> Back to List
                    </a>
                </div>

                <!-- Server Error Alert -->
                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger alert-dismissible fade show alert-custom mb-4" role="alert">
                        <i class="fa-solid fa-circle-exclamation me-2"></i>
                        <c:out value="${errorMessage}" />
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <!-- Edit Form Card -->
                <div class="card custom-card p-4">
                    <form action="${pageContext.request.contextPath}/update" method="post" class="needs-validation edit-form" novalidate>
                        
                        <!-- Hidden User ID -->
                        <input type="hidden" name="id" value="<c:out value='${user.id}' />">

                        <!-- Full Name -->
                        <div class="mb-3">
                            <label for="name" class="form-label">Full Name <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0"><i class="fa-solid fa-user text-muted"></i></span>
                                <input type="text" class="form-control border-start-0" id="name" name="name" 
                                       value="<c:out value='${user.name}' />" required minlength="2">
                                <div class="invalid-feedback">Please enter a valid full name.</div>
                            </div>
                        </div>

                        <!-- Email Address -->
                        <div class="mb-3">
                            <label for="email" class="form-label">Email Address <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0"><i class="fa-solid fa-envelope text-muted"></i></span>
                                <input type="email" class="form-control border-start-0" id="email" name="email" 
                                       value="<c:out value='${user.email}' />" required>
                                <div class="invalid-feedback">Please enter a valid email address.</div>
                            </div>
                        </div>

                        <!-- Password (Optional Change) -->
                        <div class="mb-4">
                            <label for="password" class="form-label">New Password <span class="text-muted fw-normal">(Leave blank to keep existing password)</span></label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0"><i class="fa-solid fa-key text-muted"></i></span>
                                <input type="password" class="form-control border-start-0 border-end-0" id="password" name="password" 
                                       placeholder="Enter new password (optional)" minlength="6">
                                <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                    <i class="fa-solid fa-eye"></i>
                                </button>
                                <div class="invalid-feedback">If updating, password must be at least 6 characters long.</div>
                            </div>
                        </div>

                        <!-- Action Buttons -->
                        <div class="d-flex justify-content-end gap-2">
                            <a href="${pageContext.request.contextPath}/list" class="btn btn-light px-4">Cancel</a>
                            <button type="submit" class="btn btn-primary px-4 btn-rounded">
                                <i class="fa-solid fa-floppy-disk me-1"></i> Save Changes
                            </button>
                        </div>

                    </form>
                </div>

            </div>
        </div>
    </div>
</main>

<%@ include file="/includes/footer.jsp" %>
