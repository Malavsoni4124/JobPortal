<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height:80vh;">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-1"><i class="bi bi-bookmark-heart-fill me-2" style="color:var(--danger);"></i>Saved Jobs</h2>
            <p class="text-muted mb-0">Jobs you've bookmarked for later</p>
        </div>
        <a href="<c:url value='/jobs'/>" class="btn btn-primary-gradient"><i class="bi bi-search me-2"></i>Find More Jobs</a>
    </div>

    <c:if test="${empty savedJobs}">
        <div class="card-modern text-center py-5">
            <i class="bi bi-journal-bookmark display-1 d-block mb-3" style="color:var(--gray-light);"></i>
            <h4 class="fw-bold text-muted">No saved jobs yet</h4>
            <p class="text-muted mb-4">Browse opportunities and click the bookmark icon to save them here.</p>
            <a href="<c:url value='/jobs'/>" class="btn btn-primary-gradient px-4">Browse Jobs</a>
        </div>
    </c:if>

    <c:if test="${not empty savedJobs}">
        <div class="row g-4">
            <c:forEach var="sj" items="${savedJobs}">
                <div class="col-md-6 col-lg-4 fade-in-up">
                    <div class="job-card h-100">
                        <div class="p-4">
                            <div class="d-flex justify-content-between align-items-start mb-3">
                                <span class="badge ${sj.job.status == 'OPEN' ? 'badge-status-open' : 'bg-danger bg-opacity-10 text-danger'} px-3 py-2" style="border-radius:8px;font-weight:600;">
                                    <c:out value="${sj.job.status}"/>
                                </span>
                                <form action="<c:url value='/user/unsave-job/${sj.job.id}'/>" method="POST">
                                    <button type="submit" class="btn btn-sm text-danger border-0" title="Remove from saved"><i class="bi bi-bookmark-x-fill fs-5"></i></button>
                                </form>
                            </div>
                            
                            <div class="d-flex align-items-center gap-3 mb-3">
                                <div class="company-avatar" style="width:40px;height:40px;font-size:0.9rem;border-radius:10px;">
                                    <c:out value="${fn:substring(sj.job.recruiter.companyName, 0, 1)}"/>
                                </div>
                                <div>
                                    <h5 class="fw-bold mb-0" style="font-size:1.1rem;"><c:out value="${sj.job.title}"/></h5>
                                    <small class="text-muted"><c:out value="${sj.job.recruiter.companyName}"/></small>
                                </div>
                            </div>
                            
                            <div class="d-flex flex-wrap gap-2 mt-3 mb-4">
                                <span class="badge-location small"><i class="bi bi-geo-alt"></i> <c:out value="${sj.job.location}"/></span>
                                <span class="badge-salary small"><i class="bi bi-currency-dollar"></i> <c:out value="${sj.job.salary}"/></span>
                            </div>
                            
                            <a href="<c:url value='/job/${sj.job.id}'/>" class="btn btn-outline-modern w-100">
                                View Details <i class="bi bi-arrow-right ms-1"></i>
                            </a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:if>
</div>

<jsp:include page="footer.jsp" />
