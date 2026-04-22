<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height:80vh;">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-1">
                Recruiter Dashboard
                <c:if test="${recruiter.premium}">
                    <span class="badge bg-warning text-dark ms-2 fs-6" style="vertical-align: middle;"><i class="bi bi-star-fill me-1"></i>Premium</span>
                </c:if>
            </h2>
            <p class="text-muted mb-0">Manage your job listings</p>
        </div>
        <div>
            <c:if test="${!recruiter.premium}">
                <a href="<c:url value='/payment/pricing'/>" class="btn btn-outline-warning me-2 fw-bold">
                    <i class="bi bi-lightning-charge-fill text-warning me-1"></i>Upgrade
                </a>
            </c:if>
            <a href="<c:url value='/recruiter/post-job'/>" class="btn btn-primary-gradient">
                <i class="bi bi-plus-circle me-2"></i>Post New Job
            </a>
        </div>
    </div>

    <!-- Analytics Dashboard -->
    <div class="row g-4 mb-5">
        <div class="col-md-3 fade-in-up">
            <div class="card-modern p-4 text-center h-100">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mx-auto mb-3" style="width:50px;height:50px;background:rgba(99,102,241,0.1);color:var(--primary);font-size:1.5rem;">
                    <i class="bi bi-briefcase-fill"></i>
                </div>
                <h3 class="fw-bold mb-0 text-dark"><c:out value="${totalJobs}"/></h3>
                <small class="text-muted fw-bold text-uppercase">Total Jobs</small>
            </div>
        </div>
        <div class="col-md-3 fade-in-up">
            <div class="card-modern p-4 text-center h-100">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mx-auto mb-3" style="width:50px;height:50px;background:rgba(16,185,129,0.1);color:var(--success);font-size:1.5rem;">
                    <i class="bi bi-check-circle-fill"></i>
                </div>
                <h3 class="fw-bold mb-0 text-dark"><c:out value="${openJobs}"/></h3>
                <small class="text-muted fw-bold text-uppercase">Open Jobs</small>
            </div>
        </div>
        <div class="col-md-3 fade-in-up">
            <div class="card-modern p-4 text-center h-100">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mx-auto mb-3" style="width:50px;height:50px;background:rgba(239,68,68,0.1);color:var(--danger);font-size:1.5rem;">
                    <i class="bi bi-x-circle-fill"></i>
                </div>
                <h3 class="fw-bold mb-0 text-dark"><c:out value="${closedJobs}"/></h3>
                <small class="text-muted fw-bold text-uppercase">Closed Jobs</small>
            </div>
        </div>
        <div class="col-md-3 fade-in-up">
            <div class="card-modern p-4 text-center h-100">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mx-auto mb-3" style="width:50px;height:50px;background:rgba(245,158,11,0.1);color:var(--accent);font-size:1.5rem;">
                    <i class="bi bi-file-earmark-text-fill"></i>
                </div>
                <h3 class="fw-bold mb-0 text-dark"><c:out value="${totalApplications}"/></h3>
                <small class="text-muted fw-bold text-uppercase">Total Applications</small>
            </div>
        </div>
    </div>
    
    <c:if test="${totalJobs > 0}">
        <div class="row mb-5">
            <div class="col-md-4">
                <div class="card-modern p-4">
                    <h5 class="fw-bold mb-3"><i class="bi bi-pie-chart-fill me-2" style="color:var(--primary);"></i>Job Status</h5>
                    <%-- Wrapper MUST have a fixed height when maintainAspectRatio:false is set in Chart.js --%>
                    <div style="position: relative; height: 260px; width: 100%;">
                        <canvas id="jobStatusChart"></canvas>
                    </div>
                </div>
            </div>
        </div>
    </c:if>


    <h4 class="fw-bold mb-4 border-bottom pb-2">Your Job Listings</h4>

    <c:if test="${empty jobs}">
        <div class="card-modern text-center py-5">
            <i class="bi bi-briefcase display-1 d-block mb-3" style="color:var(--gray-light);"></i>
            <h4 class="fw-bold text-muted">No jobs posted yet</h4>
            <p class="text-muted mb-4">Post your first job to start receiving applications.</p>
            <a href="<c:url value='/recruiter/post-job'/>" class="btn btn-primary-gradient">Post a Job</a>
        </div>
    </c:if>

    <c:if test="${not empty jobs}">
        <div class="row g-4">
            <c:forEach var="job" items="${jobs}">
                <div class="col-md-6 col-lg-4 fade-in-up">
                    <div class="job-card h-100">
                        <div class="p-4">
                            <div class="d-flex justify-content-between align-items-start mb-3">
                                <c:choose>
                                    <c:when test="${job.status == 'OPEN'}">
                                        <span class="badge badge-status-open px-3 py-2" style="border-radius:8px;font-weight:600;">
                                            <c:out value="${job.status}"/>
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-danger bg-opacity-10 text-danger px-3 py-2" style="border-radius:8px;font-weight:600;">
                                            <c:out value="${job.status}"/>
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                                <c:if test="${job.status == 'OPEN'}">
                                    <form action="<c:url value='/recruiter/close-job/${job.id}'/>" method="POST">
                                        <button type="submit" class="btn btn-sm text-danger border-0" title="Close Job"><i class="bi bi-x-circle"></i></button>
                                    </form>
                                </c:if>
                            </div>
                            <h5 class="fw-bold mb-1"><c:out value="${job.title}"/></h5>
                            <div class="d-flex flex-wrap gap-2 mt-2 mb-3">
                                <span class="badge-location small"><i class="bi bi-geo-alt"></i> <c:out value="${job.location}"/></span>
                                <span class="badge-salary small"><i class="bi bi-currency-dollar"></i> <c:out value="${job.salary}"/></span>
                            </div>
                            <a href="<c:url value='/recruiter/job/${job.id}/applications'/>" class="btn btn-outline-modern w-100 mt-auto">
                                <i class="bi bi-people me-1"></i>View Applications
                            </a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:if>
</div>

<!-- Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    <c:if test="${totalJobs > 0}">
    document.addEventListener("DOMContentLoaded", function() {
        var ctx = document.getElementById('jobStatusChart');
        if (!ctx) return; // safety guard
        new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: ['Open', 'Closed'],
                datasets: [{
                    data: [${openJobs}, ${closedJobs}],
                    backgroundColor: ['#10b981', '#ef4444'],
                    borderWidth: 0,
                    hoverOffset: 4
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,  // requires parent div to have fixed height — set above
                plugins: {
                    legend: { position: 'bottom' }
                },
                cutout: '70%'
            }
        });
    });
    </c:if>

</script>

<jsp:include page="footer.jsp" />
