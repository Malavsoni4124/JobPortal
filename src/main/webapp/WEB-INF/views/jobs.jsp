<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<jsp:include page="header.jsp" />

<div class="py-5" style="background:var(--gradient-hero);">
    <div class="container">
        <h2 class="fw-bold text-white mb-4">Search Jobs</h2>
        <form action="<c:url value='/jobs'/>" method="GET" class="search-box d-flex align-items-center">
            <span class="input-group-text"><i class="bi bi-search"></i></span>
            <input type="text" name="keyword" value="${keyword}" class="form-control" placeholder="Job title or keyword">
            <span class="input-group-text border-start border-secondary border-opacity-25"><i class="bi bi-geo-alt"></i></span>
            <input type="text" name="location" value="${location}" class="form-control" placeholder="Location">
            <button type="submit" class="btn btn-search">Find Jobs</button>
        </form>
    </div>
</div>

<div class="container py-5" style="min-height:60vh;">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h5 class="fw-bold text-muted mb-0"><c:out value="${totalJobs}"/> jobs found</h5>
    </div>
    
    <div class="row g-4">
        <c:forEach var="job" items="${jobs}">
            <div class="col-12 fade-in-up">
                <div class="job-card">
                    <div class="p-4">
                        <div class="row align-items-center">
                            <div class="col-md-1 d-none d-md-block">
                                <div class="company-avatar mx-auto">
                                    <c:out value="${fn:substring(job.recruiter.companyName, 0, 1)}"/>
                                </div>
                            </div>
                            <div class="col-md-7">
                                <h4 class="fw-bold mb-1">
                                    <a href="<c:url value='/job/${job.id}'/>" class="text-decoration-none text-dark"><c:out value="${job.title}"/></a>
                                </h4>
                                <span class="fw-600" style="color:var(--primary);"><c:out value="${job.recruiter.companyName}"/></span>
                                <div class="d-flex flex-wrap gap-2 mt-2">
                                    <span class="badge-location"><i class="bi bi-geo-alt"></i> <c:out value="${job.location}"/></span>
                                    <c:choose>
                                        <c:when test="${globalShowSalary}">
                                            <span class="badge-salary"><i class="bi bi-currency-dollar"></i> <c:out value="${job.salary}"/></span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge-salary" style="background:rgba(99,102,241,0.1); color:var(--primary);"><i class="bi bi-chat-dots"></i> Contact Us</span>
                                        </c:otherwise>
                                    </c:choose>
                                    <c:if test="${not empty job.jobType}">
                                        <span class="badge-type"><c:out value="${job.jobType}"/></span>
                                    </c:if>
                                </div>
                            </div>
                            <div class="col-md-4 text-md-end mt-3 mt-md-0">
                                <span class="text-muted small d-block mb-2"><i class="bi bi-clock"></i> <c:out value="${job.postedAt}"/></span>
                                <a href="<c:url value='/job/${job.id}'/>" class="btn btn-primary-gradient px-4">View Details</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <%-- Pagination --%>
    <c:if test="${totalPages > 1}">
        <nav class="mt-5 d-flex justify-content-center">
            <ul class="pagination">
                <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                    <a class="page-link" href="<c:url value='/jobs?page=${currentPage - 1}'/>">
                        <i class="bi bi-chevron-left"></i>
                    </a>
                </li>
                <c:forEach var="i" begin="0" end="${totalPages - 1}">
                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                        <a class="page-link" href="<c:url value='/jobs?page=${i}'/>"><c:out value="${i + 1}"/></a>
                    </li>
                </c:forEach>
                <li class="page-item ${currentPage >= totalPages - 1 ? 'disabled' : ''}">
                    <a class="page-link" href="<c:url value='/jobs?page=${currentPage + 1}'/>">
                        <i class="bi bi-chevron-right"></i>
                    </a>
                </li>
            </ul>
        </nav>
    </c:if>
</div>

<jsp:include page="footer.jsp" />
