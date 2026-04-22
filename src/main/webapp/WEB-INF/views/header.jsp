<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>
                    <c:out value="${pageTitle != null ? pageTitle : 'JobPortal - Find Your Dream Career'}"></c:out>
                </title>
                <meta name="description"
                    content="Join JobPortal to find your next career move with top companies worldwide.">
                <meta name="viewport" content="width=device-width, initial-scale=1">

                <!-- Google Fonts -->
                <link
                    href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap"
                    rel="stylesheet">
                <!-- Bootstrap 5 CSS -->
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
                <!-- Bootstrap Icons -->
                <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
                    rel="stylesheet">
                <!-- Animate.css -->
                <link href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" rel="stylesheet">
                <script src="https://cdn.jsdelivr.net/npm/sockjs-client@1/dist/sockjs.min.js"></script>
                <script src="https://cdnjs.cloudflare.com/ajax/libs/stomp.js/2.3.3/stomp.min.js"></script>

                <style>
                    :root {
                        --primary: #6366f1;
                        --primary-dark: #4f46e5;
                        --primary-light: #818cf8;
                        --secondary: #0ea5e9;
                        --accent: #f59e0b;
                        --success: #10b981;
                        --danger: #ef4444;
                        --dark: #0f172a;
                        --dark-light: #1e293b;
                        --gray: #64748b;
                        --gray-light: #94a3b8;
                        --bg: #f8fafc;
                        --card-bg: #ffffff;
                        --gradient-primary: linear-gradient(135deg, #6366f1 0%, #8b5cf6 50%, #a78bfa 100%);
                        --gradient-hero: linear-gradient(135deg, #0f172a 0%, #1e293b 40%, #312e81 100%);
                        --gradient-accent: linear-gradient(135deg, #f59e0b 0%, #f97316 100%);
                        --shadow-sm: 0 1px 3px rgba(0, 0, 0, 0.06);
                        --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.07), 0 2px 4px -2px rgba(0, 0, 0, 0.05);
                        --shadow-lg: 0 10px 25px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -4px rgba(0, 0, 0, 0.1);
                        --shadow-xl: 0 20px 50px -12px rgba(0, 0, 0, 0.15);
                        --radius: 16px;
                        --radius-sm: 10px;
                    }

                    [data-theme="dark"] {
                        --bg: #0f172a;
                        --card-bg: #1e293b;
                        --dark: #f8fafc;
                        --dark-light: #f1f5f9;
                        --gray: #94a3b8;
                        --gray-light: #475569;
                        --secondary: #38bdf8;
                        --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.5), 0 2px 4px -2px rgba(0, 0, 0, 0.3);
                    }

                    * {
                        margin: 0;
                        padding: 0;
                        box-sizing: border-box;
                    }

                    /* Smooth transition for theme switching */
                    body,
                    .card-modern,
                    .navbar,
                    .form-control,
                    .form-select,
                    .bg-light {
                        transition: background-color 0.3s ease, color 0.3s ease, border-color 0.3s ease, box-shadow 0.3s ease;
                    }

                    /* Dark Mode overrides for raw bootstrap elements */
                    [data-theme="dark"] .bg-light {
                        background-color: #334155 !important;
                    }

                    [data-theme="dark"] .text-dark {
                        color: #f8fafc !important;
                    }

                    [data-theme="dark"] .footer {
                        background: #0b1121 !important;
                        /* Keep footer slightly darker than body */
                    }

                    [data-theme="dark"] .table {
                        --bs-table-bg: transparent;
                        --bs-table-color: var(--dark);
                    }

                    [data-theme="dark"] .text-muted {
                        color: #94a3b8 !important;
                    }

                    [data-theme="dark"] .form-control,
                    [data-theme="dark"] .form-select {
                        background-color: #1e293b;
                        color: var(--dark);
                        border-color: #334155;
                    }

                    [data-theme="dark"] .navbar {
                        background: rgba(15, 23, 42, 0.85);
                        border-bottom: 1px solid rgba(255, 255, 255, 0.05);
                    }

                    body {
                        font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
                        background-color: var(--bg);
                        color: var(--dark);
                        overflow-x: hidden;
                    }

                    /* ─── Navbar ─────────────────────────────────────────── */
                    .navbar {
                        background: rgba(255, 255, 255, 0.85);
                        backdrop-filter: blur(20px) saturate(180%);
                        -webkit-backdrop-filter: blur(20px) saturate(180%);
                        border-bottom: 1px solid rgba(0, 0, 0, 0.05);
                        padding: 12px 0;
                        transition: all 0.3s ease;
                    }

                    .navbar.scrolled {
                        box-shadow: var(--shadow);
                    }

                    .navbar-brand {
                        font-weight: 800;
                        font-size: 1.6rem;
                        background: var(--gradient-primary);
                        -webkit-background-clip: text;
                        -webkit-text-fill-color: transparent;
                        background-clip: text;
                        letter-spacing: -0.5px;
                    }

                    .navbar-brand i {
                        background: var(--gradient-primary);
                        -webkit-background-clip: text;
                        -webkit-text-fill-color: transparent;
                    }

                    .nav-link {
                        font-weight: 500;
                        color: var(--gray) !important;
                        padding: 8px 16px !important;
                        border-radius: 8px;
                        transition: all 0.2s ease;
                    }

                    .nav-link:hover {
                        color: var(--primary) !important;
                        background: rgba(99, 102, 241, 0.06);
                    }

                    .btn-nav-primary {
                        background: var(--gradient-primary);
                        color: #fff !important;
                        border: none;
                        padding: 10px 28px !important;
                        border-radius: 50px;
                        font-weight: 600;
                        transition: all 0.3s ease;
                        box-shadow: 0 4px 15px rgba(99, 102, 241, 0.3);
                    }

                    .btn-nav-primary:hover {
                        transform: translateY(-2px);
                        box-shadow: 0 6px 20px rgba(99, 102, 241, 0.4);
                        color: #fff !important;
                    }

                    /* ─── Hero Section ───────────────────────────────────── */
                    .hero-section {
                        background: var(--gradient-hero);
                        color: white;
                        padding: 100px 0 120px;
                        position: relative;
                        overflow: hidden;
                    }

                    .hero-section::before {
                        content: '';
                        position: absolute;
                        top: -50%;
                        right: -20%;
                        width: 600px;
                        height: 600px;
                        background: radial-gradient(circle, rgba(99, 102, 241, 0.15) 0%, transparent 70%);
                        border-radius: 50%;
                    }

                    .hero-section::after {
                        content: '';
                        position: absolute;
                        bottom: -30%;
                        left: -10%;
                        width: 400px;
                        height: 400px;
                        background: radial-gradient(circle, rgba(14, 165, 233, 0.1) 0%, transparent 70%);
                        border-radius: 50%;
                    }

                    .hero-badge {
                        display: inline-block;
                        background: rgba(255, 255, 255, 0.1);
                        backdrop-filter: blur(10px);
                        border: 1px solid rgba(255, 255, 255, 0.15);
                        border-radius: 50px;
                        padding: 8px 20px;
                        font-size: 0.85rem;
                        font-weight: 500;
                        margin-bottom: 24px;
                        animation: fadeInDown 0.6s ease;
                    }

                    .hero-title {
                        font-size: 3.5rem;
                        font-weight: 900;
                        line-height: 1.1;
                        letter-spacing: -1.5px;
                        margin-bottom: 20px;
                        animation: fadeInUp 0.6s ease 0.1s both;
                    }

                    .hero-title .gradient-text {
                        background: linear-gradient(135deg, #818cf8, #c084fc, #f0abfc);
                        -webkit-background-clip: text;
                        -webkit-text-fill-color: transparent;
                        background-clip: text;
                    }

                    .hero-subtitle {
                        font-size: 1.15rem;
                        color: rgba(255, 255, 255, 0.7);
                        max-width: 550px;
                        line-height: 1.7;
                        animation: fadeInUp 0.6s ease 0.2s both;
                    }

                    /* ─── Search Box ─────────────────────────────────────── */
                    .search-box {
                        background: rgba(255, 255, 255, 0.08);
                        backdrop-filter: blur(20px);
                        border: 1px solid rgba(255, 255, 255, 0.12);
                        border-radius: 20px;
                        padding: 8px;
                        max-width: 750px;
                        animation: fadeInUp 0.6s ease 0.3s both;
                    }

                    .search-box .form-control {
                        background: transparent;
                        border: none;
                        color: white;
                        padding: 14px 16px;
                    }

                    .search-box .form-control::placeholder {
                        color: rgba(255, 255, 255, 0.4);
                    }

                    .search-box .form-control:focus {
                        box-shadow: none;
                        color: white;
                    }

                    .search-box .input-group-text {
                        background: transparent;
                        border: none;
                        color: rgba(255, 255, 255, 0.5);
                    }

                    .search-box .btn-search {
                        background: var(--gradient-primary);
                        border: none;
                        color: white;
                        padding: 14px 32px;
                        border-radius: 14px;
                        font-weight: 700;
                        transition: all 0.3s ease;
                    }

                    .search-box .btn-search:hover {
                        transform: scale(1.03);
                        box-shadow: 0 4px 15px rgba(99, 102, 241, 0.4);
                    }

                    /* ─── Stats Bar ──────────────────────────────────────── */
                    .stats-bar {
                        background: white;
                        border-radius: var(--radius);
                        box-shadow: var(--shadow-xl);
                        margin-top: -50px;
                        position: relative;
                        z-index: 10;
                        padding: 30px 0;
                    }

                    .stat-item {
                        text-align: center;
                        padding: 10px 20px;
                    }

                    .stat-number {
                        font-size: 2rem;
                        font-weight: 800;
                        background: var(--gradient-primary);
                        -webkit-background-clip: text;
                        -webkit-text-fill-color: transparent;
                        background-clip: text;
                    }

                    .stat-label {
                        color: var(--gray);
                        font-size: 0.85rem;
                        font-weight: 500;
                        margin-top: 2px;
                    }

                    /* ─── Job Cards ──────────────────────────────────────── */
                    .job-card {
                        background: var(--card-bg);
                        border: 1px solid rgba(0, 0, 0, 0.04);
                        border-radius: var(--radius);
                        box-shadow: var(--shadow-sm);
                        transition: all 0.35s cubic-bezier(0.4, 0, 0.2, 1);
                        overflow: hidden;
                    }

                    .job-card:hover {
                        transform: translateY(-6px);
                        box-shadow: var(--shadow-xl);
                        border-color: rgba(99, 102, 241, 0.15);
                    }

                    .job-card .company-avatar {
                        width: 48px;
                        height: 48px;
                        border-radius: 12px;
                        background: var(--gradient-primary);
                        color: white;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-weight: 700;
                        font-size: 1.1rem;
                    }

                    /* ─── Section Titles ─────────────────────────────────── */
                    .section-title {
                        font-size: 2rem;
                        font-weight: 800;
                        letter-spacing: -0.5px;
                    }

                    .section-subtitle {
                        color: var(--gray);
                        font-size: 1.05rem;
                        max-width: 500px;
                    }

                    /* ─── Category Cards ─────────────────────────────────── */
                    .category-card {
                        background: var(--card-bg);
                        border: 1px solid rgba(0, 0, 0, 0.04);
                        border-radius: var(--radius);
                        padding: 28px;
                        text-align: center;
                        cursor: pointer;
                        transition: all 0.3s ease;
                    }

                    .category-card:hover {
                        transform: translateY(-4px);
                        box-shadow: var(--shadow-lg);
                        border-color: var(--primary);
                    }

                    .category-card .icon-box {
                        width: 56px;
                        height: 56px;
                        border-radius: 14px;
                        display: inline-flex;
                        align-items: center;
                        justify-content: center;
                        font-size: 1.5rem;
                        margin-bottom: 12px;
                    }

                    /* ─── Buttons ────────────────────────────────────────── */
                    .btn-primary-gradient {
                        background: var(--gradient-primary);
                        border: none;
                        color: white;
                        font-weight: 600;
                        border-radius: 12px;
                        padding: 12px 28px;
                        transition: all 0.3s ease;
                        box-shadow: 0 4px 15px rgba(99, 102, 241, 0.25);
                    }

                    .btn-primary-gradient:hover {
                        transform: translateY(-2px);
                        box-shadow: 0 8px 25px rgba(99, 102, 241, 0.35);
                        color: white;
                    }

                    .btn-outline-modern {
                        border: 2px solid var(--primary);
                        color: var(--primary);
                        font-weight: 600;
                        border-radius: 12px;
                        padding: 10px 24px;
                        background: transparent;
                        transition: all 0.3s ease;
                    }

                    .btn-outline-modern:hover {
                        background: var(--primary);
                        color: white;
                        transform: translateY(-2px);
                    }

                    /* ─── Badges ─────────────────────────────────────────── */
                    .badge-type {
                        background: rgba(99, 102, 241, 0.1);
                        color: var(--primary);
                        font-weight: 600;
                        padding: 6px 14px;
                        border-radius: 8px;
                        font-size: 0.78rem;
                    }

                    .badge-salary {
                        background: rgba(16, 185, 129, 0.1);
                        color: var(--success);
                        font-weight: 600;
                        padding: 6px 14px;
                        border-radius: 8px;
                    }

                    .badge-location {
                        background: rgba(14, 165, 233, 0.1);
                        color: var(--secondary);
                        font-weight: 600;
                        padding: 6px 14px;
                        border-radius: 8px;
                    }

                    .badge-status-open {
                        background: rgba(16, 185, 129, 0.1);
                        color: var(--success);
                    }

                    /* ─── Cards General ──────────────────────────────────── */
                    .card-modern {
                        background: var(--card-bg);
                        border: 1px solid rgba(0, 0, 0, 0.04);
                        border-radius: var(--radius);
                        box-shadow: var(--shadow);
                        transition: all 0.3s ease;
                    }

                    .card-modern:hover {
                        box-shadow: var(--shadow-lg);
                    }

                    /* ─── Footer ─────────────────────────────────────────── */
                    .footer {
                        background: var(--dark);
                        color: rgba(255, 255, 255, 0.7);
                        padding: 60px 0 30px;
                    }

                    .footer h5 {
                        color: white;
                        font-weight: 700;
                        margin-bottom: 20px;
                    }

                    .footer a {
                        color: rgba(255, 255, 255, 0.5);
                        text-decoration: none;
                        transition: all 0.2s ease;
                    }

                    .footer a:hover {
                        color: var(--primary-light);
                        padding-left: 4px;
                    }

                    .footer-bottom {
                        border-top: 1px solid rgba(255, 255, 255, 0.08);
                        padding-top: 24px;
                        margin-top: 40px;
                    }

                    /* ─── Animations ─────────────────────────────────────── */
                    @keyframes fadeInUp {
                        from {
                            opacity: 0;
                            transform: translateY(20px);
                        }

                        to {
                            opacity: 1;
                            transform: translateY(0);
                        }
                    }

                    @keyframes fadeInDown {
                        from {
                            opacity: 0;
                            transform: translateY(-20px);
                        }

                        to {
                            opacity: 1;
                            transform: translateY(0);
                        }
                    }

                    @keyframes pulse {

                        0%,
                        100% {
                            opacity: 1;
                        }

                        50% {
                            opacity: 0.7;
                        }
                    }

                    .fade-in-up {
                        animation: fadeInUp 0.5s ease forwards;
                        opacity: 0;
                    }

                    .fade-in-up:nth-child(1) {
                        animation-delay: 0.1s;
                    }

                    .fade-in-up:nth-child(2) {
                        animation-delay: 0.2s;
                    }

                    .fade-in-up:nth-child(3) {
                        animation-delay: 0.3s;
                    }

                    .fade-in-up:nth-child(4) {
                        animation-delay: 0.4s;
                    }

                    .fade-in-up:nth-child(5) {
                        animation-delay: 0.5s;
                    }

                    .fade-in-up:nth-child(6) {
                        animation-delay: 0.6s;
                    }

                    /* ─── Responsive ─────────────────────────────────────── */
                    @media (max-width: 768px) {
                        .hero-title {
                            font-size: 2.2rem;
                        }

                        .hero-section {
                            padding: 60px 0 80px;
                        }

                        .stats-bar {
                            margin-top: -30px;
                        }
                    }

                    /* ─── Pagination ─────────────────────────────────────── */
                    .pagination .page-link {
                        border: none;
                        color: var(--gray);
                        font-weight: 600;
                        border-radius: 10px !important;
                        margin: 0 3px;
                        padding: 10px 16px;
                        transition: all 0.2s ease;
                    }

                    .pagination .page-link:hover {
                        background: rgba(99, 102, 241, 0.1);
                        color: var(--primary);
                    }

                    .pagination .page-item.active .page-link {
                        background: var(--gradient-primary);
                        color: white;
                        box-shadow: 0 4px 10px rgba(99, 102, 241, 0.3);
                    }

                    /* ─── Form inputs ────────────────────────────────────── */
                    .form-control:focus,
                    .form-select:focus {
                        border-color: var(--primary-light);
                        box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.1);
                    }

                    .form-control-lg {
                        border-radius: 12px;
                    }

                    /* ─── Dropdown ───────────────────────────────────────── */
                    .dropdown-menu {
                        border: 1px solid rgba(0, 0, 0, 0.06);
                        border-radius: 12px;
                        box-shadow: var(--shadow-lg);
                        padding: 8px;
                    }

                    .dropdown-item {
                        border-radius: 8px;
                        padding: 10px 16px;
                        font-weight: 500;
                        transition: all 0.15s ease;
                    }

                    .dropdown-item:hover {
                        background: rgba(99, 102, 241, 0.06);
                    }
                </style>
            </head>

            <body>

                <nav class="navbar navbar-expand-lg sticky-top" id="mainNav">
                    <div class="container">
                        <a class="navbar-brand" href="<c:url value='/'/>"><i
                                class="bi bi-briefcase-fill me-2"></i>JobPortal</a>
                        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse"
                            data-bs-target="#navbarNav">
                            <span class="navbar-toggler-icon"></span>
                        </button>
                        <div class="collapse navbar-collapse" id="navbarNav">
                            <ul class="navbar-nav me-auto">
                                <li class="nav-item">
                                    <a class="nav-link" href="<c:url value='/jobs'/>"><i
                                            class="bi bi-search me-1"></i>Find Jobs</a>
                                </li>
                            </ul>
                            <ul class="navbar-nav align-items-center">
                                <!-- Dark Mode Toggle Button -->
                                <li class="nav-item me-2">
                                    <button id="themeToggleBtn" class="btn btn-sm btn-outline-secondary rounded-circle"
                                        style="width:36px;height:36px;display:flex;align-items:center;justify-content:center;border:none;">
                                        <i class="bi bi-moon-stars-fill" id="themeIcon"></i>
                                    </button>
                                </li>
                                <c:choose>
                                    <c:when test="${not empty sessionScope.user}">
                                        <li class="nav-item dropdown">
                                            <a class="nav-link dropdown-toggle d-flex align-items-center gap-2" href="#"
                                                role="button" data-bs-toggle="dropdown">
                                                <div class="rounded-circle d-flex align-items-center justify-content-center"
                                                    style="width:32px;height:32px;background:var(--gradient-primary);color:#fff;font-size:0.8rem;font-weight:700;">
                                                    <c:choose>
                                                        <c:when test="${not empty sessionScope.user.name}">
                                                            <c:out value="${fn:substring(sessionScope.user.name, 0, 1)}" />
                                                        </c:when>
                                                        <c:otherwise>?</c:otherwise>
                                                    </c:choose>
                                                </div>
                                                <c:out value="${not empty sessionScope.user.name ? sessionScope.user.name : 'User'}" />
                                            </a>
                                            <ul class="dropdown-menu dropdown-menu-end">
                                                <c:if test="${sessionScope.role == 'ADMIN'}">
                                                    <li><a class="dropdown-item"
                                                            href="<c:url value='/admin/dashboard'/>"><i
                                                                class="bi bi-shield-lock me-2 text-danger"></i>Admin
                                                            Panel</a></li>
                                                    <li><a class="dropdown-item" href="<c:url value='/admin/users'/>"><i
                                                                class="bi bi-people me-2"></i>Manage Users</a></li>
                                                    <li><a class="dropdown-item"
                                                            href="<c:url value='/admin/settings'/>"><i
                                                                class="bi bi-sliders me-2 text-primary"></i>Platform
                                                            Settings</a></li>
                                                    <li>
                                                        <hr class="dropdown-divider">
                                                    </li>
                                                </c:if>
                                                <c:if test="${sessionScope.role == 'RECRUITER'}">
                                                    <li><a class="dropdown-item"
                                                            href="<c:url value='/recruiter/dashboard'/>"><i
                                                                class="bi bi-speedometer2 me-2"></i>Dashboard</a></li>
                                                    <li><a class="dropdown-item"
                                                            href="<c:url value='/recruiter/post-job'/>"><i
                                                                class="bi bi-plus-circle me-2"></i>Post a Job</a></li>
                                                    <li>
                                                        <hr class="dropdown-divider">
                                                    </li>
                                                </c:if>
                                                <c:if test="${sessionScope.role == 'USER'}">
                                                    <li><a class="dropdown-item"
                                                            href="<c:url value='/user/dashboard'/>"><i
                                                                class="bi bi-file-earmark-text me-2"></i>My
                                                            Applications</a></li>
                                                    <li><a class="dropdown-item"
                                                            href="<c:url value='/user/profile'/>"><i
                                                                class="bi bi-person me-2"></i>My Profile</a></li>
                                                    <li><a class="dropdown-item"
                                                            href="<c:url value='/user/saved-jobs'/>"><i
                                                                class="bi bi-bookmark-heart me-2"></i>Saved Jobs</a>
                                                    </li>
                                                    <li>
                                                        <hr class="dropdown-divider">
                                                    </li>
                                                </c:if>
                                                <li><a class="dropdown-item text-danger"
                                                        href="<c:url value='/logout'/>"><i
                                                            class="bi bi-box-arrow-right me-2"></i>Logout</a></li>
                                            </ul>
                                        </li>
                                    </c:when>
                                    <c:otherwise>
                                        <li class="nav-item">
                                            <a class="nav-link" href="<c:url value='/login'/>">Sign In</a>
                                        </li>
                                        <li class="nav-item ms-2">
                                            <a class="btn btn-nav-primary" href="<c:url value='/register'/>">Get
                                                Started</a>
                                        </li>
                                    </c:otherwise>
                                </c:choose>
                            </ul>
                        </div>
                    </div>
                </nav>

                <!-- System Global Announcement Banner -->
                <c:if test="${not empty globalAnnouncement}">
                    <div class="container-fluid bg-warning text-dark text-center py-2 fw-bold shadow-sm"
                        style="font-size:0.95rem; z-index:900;">
                        <i class="bi bi-megaphone-fill me-2"></i>
                        <c:out value="${globalAnnouncement}" />
                    </div>
                </c:if>

                <!-- Alert messages -->
                <div class="container mt-3">
                    <c:if test="${not empty success}">
                        <div class="alert alert-success alert-dismissible fade show"
                            style="border-radius:12px;border:none;background:rgba(16,185,129,0.1);color:#065f46;">
                            <i class="bi bi-check-circle-fill me-2"></i>
                            <c:out value="${success}" />
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger alert-dismissible fade show"
                            style="border-radius:12px;border:none;background:rgba(239,68,68,0.1);color:#991b1b;">
                            <i class="bi bi-exclamation-triangle-fill me-2"></i>
                            <c:out value="${error}" />
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>
                    <c:if test="${not empty info}">
                        <div class="alert alert-info alert-dismissible fade show"
                            style="border-radius:12px;border:none;background:rgba(14,165,233,0.1);color:#0c4a6e;">
                            <i class="bi bi-info-circle-fill me-2"></i>
                            <c:out value="${info}" />
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>
                </div>

                <script>
                    // Navbar scroll effect
                    window.addEventListener('scroll', function () {
                        const nav = document.getElementById('mainNav');
                        if (window.scrollY > 20) {
                            nav.classList.add('scrolled');
                        } else {
                            nav.classList.remove('scrolled');
                        }
                    });

                    // Dark Mode Logic
                    const themeBtn = document.getElementById('themeToggleBtn');
                    const themeIcon = document.getElementById('themeIcon');
                    const currentTheme = localStorage.getItem('theme') ? localStorage.getItem('theme') : null;

                    if (currentTheme) {
                        document.documentElement.setAttribute('data-theme', currentTheme);
                        if (currentTheme === 'dark') {
                            themeIcon.classList.replace('bi-moon-stars-fill', 'bi-sun-fill');
                            themeIcon.style.color = '#f59e0b';
                        }
                    }

                    themeBtn.addEventListener('click', () => {
                        let theme = document.documentElement.getAttribute('data-theme');
                        if (theme === 'dark') {
                            document.documentElement.setAttribute('data-theme', 'light');
                            localStorage.setItem('theme', 'light');
                            themeIcon.classList.replace('bi-sun-fill', 'bi-moon-stars-fill');
                            themeIcon.style.color = 'currentColor';
                        } else {
                            document.documentElement.setAttribute('data-theme', 'dark');
                            localStorage.setItem('theme', 'dark');
                            themeIcon.classList.replace('bi-moon-stars-fill', 'bi-sun-fill');
                            themeIcon.style.color = '#f59e0b';
                        }
                    });
                </script>

                <!-- Toast Container for WebSockets -->
                <div aria-live="polite" aria-atomic="true" class="position-relative">
                    <div class="toast-container position-fixed bottom-0 end-0 p-3" style="z-index: 9999;"
                        id="toastContainer">
                        <!-- Toasts dynamically appended here -->
                    </div>
                </div>

                <c:if test="${not empty sessionScope.user}">
                    <script>
                        var stompClient = null;
                        function connectWS() {
                            var socket = new SockJS('<c:url value="/ws"/>');
                            stompClient = Stomp.over(socket);
                            stompClient.debug = null; // Disable debug logging
                            stompClient.connect({}, function (frame) {
                                console.log('Connected WS');
                                stompClient.subscribe('/topic/user/${sessionScope.user.id}', function (notification) {
                                    showToastNotification(notification.body);
                                });
                            });
                        }

                        function showToastNotification(message) {
                            const toastContainer = document.getElementById('toastContainer');
                            const toastId = 'toast' + Date.now();
                            const toastHtml = `
            <div id="\${toastId}" class="toast align-items-center text-white bg-primary border-0" role="alert" aria-live="assertive" aria-atomic="true">
              <div class="d-flex">
                <div class="toast-body">
                  <i class="bi bi-bell-fill me-2"></i> \${message}
                </div>
                <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
              </div>
            </div>
        `;
                            toastContainer.insertAdjacentHTML('beforeend', toastHtml);
                            const toastElement = document.getElementById(toastId);
                            const toast = new bootstrap.Toast(toastElement, { delay: 5000 });
                            toast.show();
                        }

                        document.addEventListener("DOMContentLoaded", function () {
                            connectWS();
                        });
                    </script>
                </c:if>