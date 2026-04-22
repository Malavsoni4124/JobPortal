<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<jsp:include page="header.jsp" />

<!-- Hero Section -->
<section class="hero-section">
    <div class="container position-relative" style="z-index:5;">
        <div class="row align-items-center">
            <div class="col-lg-7">
                <div class="hero-badge"><i class="bi bi-lightning-charge-fill me-1"></i> #1 Career Platform for Professionals</div>
                <h1 class="hero-title">Find Your Next<br><span class="gradient-text">Dream Career</span></h1>
                <p class="hero-subtitle mb-5">Connect with top companies, discover opportunities that match your skills, and take the next step in your career journey.</p>
                
                <form action="<c:url value='/jobs'/>" method="GET" class="search-box d-flex align-items-center">
                    <span class="input-group-text"><i class="bi bi-search"></i></span>
                    <input type="text" name="keyword" class="form-control" placeholder="Job title, keywords...">
                    <span class="input-group-text border-start border-secondary border-opacity-25"><i class="bi bi-geo-alt"></i></span>
                    <input type="text" name="location" class="form-control" placeholder="Location">
                    <button class="btn btn-search" type="submit">Search</button>
                </form>

                <div class="d-flex gap-4 mt-4" style="animation: fadeInUp 0.6s ease 0.4s both;">
                    <span class="text-white-50 small"><i class="bi bi-check-circle-fill text-success me-1"></i><c:out value="${stats.openJobs}"/>+ Open Jobs</span>
                    <span class="text-white-50 small"><i class="bi bi-check-circle-fill text-success me-1"></i><c:out value="${stats.totalRecruiters}"/>+ Active Companies</span>
                    <span class="text-white-50 small"><i class="bi bi-check-circle-fill text-success me-1"></i>Free to Use</span>
                </div>
            </div>
            <div class="col-lg-5 text-center d-none d-lg-block" style="animation: fadeInUp 0.8s ease 0.3s both;">
                <div style="font-size: 12rem; opacity: 0.15; color: white; line-height: 1;">
                    <i class="bi bi-briefcase-fill"></i>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Stats Bar -->
<div class="container">
    <div class="stats-bar">
        <div class="row">
            <div class="col-6 col-md-3">
                <div class="stat-item">
                    <div class="stat-number"><c:out value="${stats.openJobs}"/></div>
                    <div class="stat-label">Active Jobs</div>
                </div>
            </div>
            <div class="col-6 col-md-3">
                <div class="stat-item">
                    <div class="stat-number"><c:out value="${stats.totalRecruiters}"/></div>
                    <div class="stat-label">Companies</div>
                </div>
            </div>
            <div class="col-6 col-md-3">
                <div class="stat-item">
                    <div class="stat-number"><c:out value="${stats.totalCandidates}"/></div>
                    <div class="stat-label">Candidates</div>
                </div>
            </div>
            <div class="col-6 col-md-3">
                <div class="stat-item">
                    <div class="stat-number"><c:out value="${stats.totalApplications}"/></div>
                    <div class="stat-label">Applications</div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Browse by Category -->
<section class="py-5 mt-4">
    <div class="container">
        <div class="text-center mb-5">
            <h2 class="section-title">Browse by Category</h2>
            <p class="section-subtitle mx-auto">Explore opportunities across industries</p>
        </div>
        <div class="row g-3">
            <div class="col-6 col-md-3 fade-in-up">
                <a href="<c:url value='/jobs?keyword=IT'/>" class="text-decoration-none">
                    <div class="category-card">
                        <div class="icon-box" style="background:rgba(99,102,241,0.1);color:var(--primary);"><i class="bi bi-code-slash"></i></div>
                        <h6 class="fw-bold text-dark mb-0">IT & Software</h6>
                    </div>
                </a>
            </div>
            <div class="col-6 col-md-3 fade-in-up">
                <a href="<c:url value='/jobs?keyword=Marketing'/>" class="text-decoration-none">
                    <div class="category-card">
                        <div class="icon-box" style="background:rgba(245,158,11,0.1);color:var(--accent);"><i class="bi bi-megaphone"></i></div>
                        <h6 class="fw-bold text-dark mb-0">Marketing</h6>
                    </div>
                </a>
            </div>
            <div class="col-6 col-md-3 fade-in-up">
                <a href="<c:url value='/jobs?keyword=Finance'/>" class="text-decoration-none">
                    <div class="category-card">
                        <div class="icon-box" style="background:rgba(16,185,129,0.1);color:var(--success);"><i class="bi bi-graph-up-arrow"></i></div>
                        <h6 class="fw-bold text-dark mb-0">Finance</h6>
                    </div>
                </a>
            </div>
            <div class="col-6 col-md-3 fade-in-up">
                <a href="<c:url value='/jobs?keyword=Design'/>" class="text-decoration-none">
                    <div class="category-card">
                        <div class="icon-box" style="background:rgba(236,72,153,0.1);color:#ec4899;"><i class="bi bi-palette"></i></div>
                        <h6 class="fw-bold text-dark mb-0">Design</h6>
                    </div>
                </a>
            </div>
        </div>
    </div>
</section>

<!-- Latest Jobs Section -->
<section class="py-5" style="background: rgba(99,102,241,0.02);">
    <div class="container">
        <div class="d-flex justify-content-between align-items-end mb-4">
            <div>
                <h2 class="section-title mb-1">Latest Opportunities</h2>
                <p class="section-subtitle mb-0">Your next career move starts here</p>
            </div>
            <a href="<c:url value='/jobs'/>" class="btn btn-outline-modern d-none d-md-inline-flex align-items-center gap-2">
                View All <i class="bi bi-arrow-right"></i>
            </a>
        </div>

        <div class="row g-4">
            <c:forEach var="job" items="${jobs}">
                <div class="col-md-6 col-lg-4 fade-in-up">
                    <div class="job-card h-100">
                        <div class="p-4">
                            <div class="d-flex align-items-start gap-3 mb-3">
                                <div class="company-avatar">
                                    <c:out value="${fn:substring(job.recruiter.companyName, 0, 1)}"/>
                                </div>
                                <div class="flex-grow-1">
                                    <h5 class="fw-bold mb-0" style="font-size:1.05rem;"><c:out value="${job.title}"/></h5>
                                    <span class="text-muted small"><c:out value="${job.recruiter.companyName}"/></span>
                                </div>
                            </div>
                            
                            <p class="text-muted small mb-3" style="display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;">
                                <c:out value="${job.description}"/>
                            </p>
                            
                            <div class="d-flex flex-wrap gap-2 mb-3">
                                <span class="badge-salary"><i class="bi bi-currency-dollar"></i> <c:out value="${job.salary}"/></span>
                                <span class="badge-location"><i class="bi bi-geo-alt"></i> <c:out value="${job.location}"/></span>
                                <c:if test="${not empty job.jobType}">
                                    <span class="badge-type"><c:out value="${job.jobType}"/></span>
                                </c:if>
                            </div>
                        </div>
                        <div class="px-4 pb-4">
                            <a href="<c:url value='/job/${job.id}'/>" class="btn btn-primary-gradient w-100">View Details <i class="bi bi-arrow-right ms-1"></i></a>
                        </div>
                    </div>
                </div>
            </c:forEach>
            <c:if test="${empty jobs}">
                <div class="col-12 text-center py-5">
                    <i class="bi bi-briefcase display-1 text-muted mb-3 d-block" style="opacity:0.2;"></i>
                    <h4 class="text-muted">No jobs posted yet.</h4>
                    <p class="text-muted">Check back later for exciting new opportunities.</p>
                </div>
            </c:if>
        </div>

        <div class="text-center mt-4 d-md-none">
            <a href="<c:url value='/jobs'/>" class="btn btn-outline-modern">View All Jobs <i class="bi bi-arrow-right ms-1"></i></a>
        </div>
    </div>
</section>

<!-- How It Works -->
<section class="py-5">
    <div class="container">
        <div class="text-center mb-5">
            <h2 class="section-title">How It Works</h2>
            <p class="section-subtitle mx-auto">Land your dream job in 3 simple steps</p>
        </div>
        <div class="row g-4">
            <div class="col-md-4 fade-in-up">
                <div class="text-center p-4">
                    <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-3" 
                         style="width:80px;height:80px;background:rgba(99,102,241,0.1);font-size:2rem;color:var(--primary);">
                        <i class="bi bi-person-plus"></i>
                    </div>
                    <h5 class="fw-bold">1. Create Profile</h5>
                    <p class="text-muted">Sign up, build your profile, and upload your resume to get discovered by top employers.</p>
                </div>
            </div>
            <div class="col-md-4 fade-in-up">
                <div class="text-center p-4">
                    <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-3" 
                         style="width:80px;height:80px;background:rgba(14,165,233,0.1);font-size:2rem;color:var(--secondary);">
                        <i class="bi bi-search-heart"></i>
                    </div>
                    <h5 class="fw-bold">2. Find Jobs</h5>
                    <p class="text-muted">Browse thousands of opportunities filtered by your skills, location, and preferences.</p>
                </div>
            </div>
            <div class="col-md-4 fade-in-up">
                <div class="text-center p-4">
                    <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-3" 
                         style="width:80px;height:80px;background:rgba(16,185,129,0.1);font-size:2rem;color:var(--success);">
                        <i class="bi bi-rocket-takeoff"></i>
                    </div>
                    <h5 class="fw-bold">3. Get Hired</h5>
                    <p class="text-muted">Apply with one click, track your progress, and land your dream career.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<jsp:include page="footer.jsp" />
