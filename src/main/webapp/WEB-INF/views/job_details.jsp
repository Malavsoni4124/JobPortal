<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<jsp:include page="header.jsp" />

<!-- Hero Banner -->
<div class="pt-5 pb-5" style="background:var(--gradient-hero);color:white;">
    <div class="container">
        <nav class="mb-3" style="font-size:0.85rem;">
            <a href="<c:url value='/'/>" class="text-white-50 text-decoration-none">Home</a>
            <span class="text-white-50 mx-2">/</span>
            <a href="<c:url value='/jobs'/>" class="text-white-50 text-decoration-none">Jobs</a>
            <span class="text-white-50 mx-2">/</span>
            <span class="text-white"><c:out value="${job.title}"/></span>
        </nav>
        <h1 class="fw-bold mb-3" style="font-size:2.2rem;"><c:out value="${job.title}"/></h1>
        <div class="d-flex flex-wrap gap-3 align-items-center mb-3">
            <span><i class="bi bi-building me-1"></i> <c:out value="${job.recruiter.companyName}"/></span>
            <span><i class="bi bi-geo-alt me-1"></i> <c:out value="${job.location}"/></span>
            <c:choose>
                <c:when test="${globalShowSalary}">
                    <span><i class="bi bi-currency-dollar me-1"></i> <c:out value="${job.salary}"/></span>
                </c:when>
                <c:otherwise>
                    <span class="badge bg-white bg-opacity-25 ms-1"><i class="bi bi-chat-dots me-1"></i>Contact Us for Salary</span>
                </c:otherwise>
            </c:choose>
        </div>
        <div class="d-flex flex-wrap gap-2">
            <c:if test="${not empty job.jobType}">
                <span class="badge bg-white bg-opacity-10 border border-white border-opacity-25 px-3 py-2 rounded-pill"><c:out value="${job.jobType}"/></span>
            </c:if>
            <c:if test="${not empty job.experienceLevel}">
                <span class="badge bg-white bg-opacity-10 border border-white border-opacity-25 px-3 py-2 rounded-pill"><c:out value="${job.experienceLevel}"/></span>
            </c:if>
            <c:if test="${not empty job.category}">
                <span class="badge bg-white bg-opacity-10 border border-white border-opacity-25 px-3 py-2 rounded-pill"><c:out value="${job.category}"/></span>
            </c:if>
            <span class="badge ${job.status == 'OPEN' ? 'bg-success' : 'bg-danger'} px-3 py-2 rounded-pill"><c:out value="${job.status}"/></span>
        </div>
    </div>
</div>

<div class="container py-5" style="min-height:50vh;">
    <div class="row">
        <!-- Main Content -->
        <div class="col-lg-8">
            <div class="card-modern p-4 mb-4">
                <h4 class="fw-bold mb-3 pb-2 border-bottom">Job Description</h4>
                <div style="white-space:pre-wrap;line-height:1.9;color:var(--gray);"><c:out value="${job.description}"/></div>
            </div>
            
            <div class="card-modern p-4">
                <h5 class="fw-bold mb-3">About <c:out value="${job.recruiter.companyName}"/></h5>
                <p style="color:var(--gray);"><c:out value="${job.recruiter.overview}"/></p>
                <c:if test="${not empty job.recruiter.website}">
                    <a href="${job.recruiter.website}" target="_blank" class="text-decoration-none fw-bold" style="color:var(--primary);">
                        <i class="bi bi-link-45deg me-1"></i>Visit Website
                    </a>
                </c:if>
            </div>
        </div>
        
        <!-- Sidebar -->
        <div class="col-lg-4 mt-4 mt-lg-0">
            <div class="card-modern sticky-top p-4" style="top:100px;">
                <h5 class="fw-bold mb-3 text-center">Interested in this job?</h5>
                <p class="text-muted text-center small mb-4">Apply now and take the next step in your career.</p>
                
                <c:choose>
                    <c:when test="${job.status == 'CLOSED'}">
                        <button class="btn btn-secondary btn-lg w-100 py-3 disabled" style="border-radius:12px;"><i class="bi bi-x-circle me-1"></i>Job Closed</button>
                    </c:when>
                    <c:when test="${empty sessionScope.user}">
                        <a href="<c:url value='/login'/>" class="btn btn-primary-gradient btn-lg w-100 py-3">Login to Apply</a>
                    </c:when>
                    <c:when test="${sessionScope.role == 'RECRUITER'}">
                        <button class="btn btn-secondary btn-lg w-100 py-3 disabled" style="border-radius:12px;">Recruiters Cannot Apply</button>
                    </c:when>
                    <c:otherwise>
                        <form action="<c:url value='/user/apply/${job.id}'/>" method="POST" class="mt-3 border-top pt-3">
                            <div class="mb-3">
                                <label class="form-label fw-bold small">Resume Link</label>
                                <input type="url" name="resumeUrl" class="form-control bg-light" required placeholder="https://drive.google.com/..." style="border-radius:10px;">
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold small">Cover Letter</label>
                                <textarea name="coverLetter" class="form-control bg-light" rows="3" placeholder="Why are you a good fit?" style="border-radius:10px;"></textarea>
                            </div>
                            <button type="submit" class="btn btn-primary-gradient btn-lg w-100">
                                Submit Application <i class="bi bi-send ms-1"></i>
                            </button>
                        </form>
                    </c:otherwise>
                </c:choose>
            </div>

            <c:if test="${not empty sessionScope.user && sessionScope.role == 'USER'}">
                <div class="card-modern mt-3 p-3 text-center">
                    <form action="<c:url value='/user/save-job/${job.id}'/>" method="POST">
                        <button type="submit" class="btn btn-outline-modern w-100">
                            <i class="bi bi-bookmark-heart me-2"></i>Save This Job
                        </button>
                    </form>
                </div>
            </c:if>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
