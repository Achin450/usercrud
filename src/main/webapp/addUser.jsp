<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<c:set var="pageTitle" value="Add New User - User Management System" />
<%@ include file="/includes/header.jsp" %>
<%@ include file="/includes/navbar.jsp" %>

<main class="py-4">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-7 col-md-9">

                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h2 class="page-title"><i class="fa-solid fa-user-plus text-primary me-2"></i>Register New User</h2>
                        <p class="text-muted mb-0">Fill in details to create a new user account.</p>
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

                <!-- Registration Form Card -->
                <div class="card custom-card p-4">
                    <form action="${pageContext.request.contextPath}/insert" method="post" class="needs-validation" novalidate>
                        
                        <!-- Full Name -->
                        <div class="mb-3">
                            <label for="name" class="form-label">Full Name <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0"><i class="fa-solid fa-user text-muted"></i></span>
                                <input type="text" class="form-control border-start-0" id="name" name="name" 
                                       placeholder="e.g. Jane Doe" value="<c:out value='${name}' />" required minlength="2">
                                <div class="invalid-feedback">Please enter a valid full name (minimum 2 characters).</div>
                            </div>
                        </div>

                        <!-- Email Address -->
                        <div class="mb-3">
                            <label for="email" class="form-label">Email Address <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0"><i class="fa-solid fa-envelope text-muted"></i></span>
                                <input type="email" class="form-control border-start-0" id="email" name="email" 
                                       placeholder="e.g. jane.doe@example.com" value="<c:out value='${email}' />" required>
                                <div class="invalid-feedback">Please enter a valid email address.</div>
                            </div>
                        </div>

                        <!-- Password -->
                        <div class="mb-4">
                            <label for="password" class="form-label">Account Password <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0"><i class="fa-solid fa-lock text-muted"></i></span>
                                <input type="password" class="form-control border-start-0 border-end-0" id="password" name="password" 
                                       placeholder="Minimum 6 characters" required minlength="6">
                                <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                    <i class="fa-solid fa-eye"></i>
                                </button>
                                <div class="invalid-feedback">Password must be at least 6 characters long.</div>
                            </div>
                            <small class="form-text text-muted">Passwords are automatically hashed using BCrypt prior to database storage.</small>
                        </div>

                        <!-- Submit / Reset Buttons -->
                        <div class="d-flex justify-content-end gap-2">
                            <button type="reset" class="btn btn-light px-4">Reset</button>
                            <button type="submit" class="btn btn-primary px-4 btn-rounded">
                                <i class="fa-solid fa-check me-1"></i> Create User Account
                            </button>
                        </div>

                    </form>
                </div>

            </div>
        </div>
    </div>
</main>

<%@ include file="/includes/footer.jsp" %>
