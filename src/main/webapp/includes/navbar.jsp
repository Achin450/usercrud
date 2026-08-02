<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<nav class="navbar navbar-expand-lg navbar-dark navbar-custom py-3">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="${pageContext.request.contextPath}/index">
            <i class="fa-solid fa-users-gear text-info me-2 fa-lg"></i>
            <span>UserManager<span class="text-info">Pro</span></span>
        </a>
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain"
                aria-controls="navbarMain" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarMain">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-lg-4">
                <li class="nav-item">
                    <a class="nav-link ${pageContext.request.servletPath == '/index' || pageContext.request.servletPath == '/' ? 'active' : ''}" 
                       href="${pageContext.request.contextPath}/index">
                        <i class="fa-solid fa-chart-line me-1"></i> Dashboard
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${pageContext.request.servletPath == '/list' ? 'active' : ''}" 
                       href="${pageContext.request.contextPath}/list">
                        <i class="fa-solid fa-list-check me-1"></i> User Directory
                    </a>
                </li>
            </ul>

            <div class="d-flex align-items-center gap-2">
                <a href="${pageContext.request.contextPath}/add" class="btn btn-info btn-rounded text-white shadow-sm">
                    <i class="fa-solid fa-user-plus me-1"></i> Add New User
                </a>
            </div>
        </div>
    </div>
</nav>
