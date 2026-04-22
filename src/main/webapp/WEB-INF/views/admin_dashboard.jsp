<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height:80vh;">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-1"><i class="bi bi-shield-lock-fill me-2" style="color:var(--primary);"></i>Admin Dashboard</h2>
            <p class="text-muted mb-0">Platform overview at a glance</p>
        </div>
        <a href="<c:url value='/admin/users'/>" class="btn btn-outline-modern"><i class="bi bi-people me-1"></i>Manage Users</a>
    </div>

    <div class="row g-4 mb-5">
        <div class="col-6 col-md-4 col-lg-2 fade-in-up">
            <div class="card-modern text-center p-4">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-2" 
                     style="width:48px;height:48px;background:rgba(99,102,241,0.1);color:var(--primary);font-size:1.2rem;">
                    <i class="bi bi-people-fill"></i>
                </div>
                <h3 class="fw-bold mb-0" style="color:var(--primary);"><c:out value="${stats.totalUsers}"/></h3>
                <small class="text-muted fw-500">Total Users</small>
            </div>
        </div>
        <div class="col-6 col-md-4 col-lg-2 fade-in-up">
            <div class="card-modern text-center p-4">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-2" 
                     style="width:48px;height:48px;background:rgba(14,165,233,0.1);color:var(--secondary);font-size:1.2rem;">
                    <i class="bi bi-person-fill"></i>
                </div>
                <h3 class="fw-bold mb-0" style="color:var(--secondary);"><c:out value="${stats.totalCandidates}"/></h3>
                <small class="text-muted fw-500">Candidates</small>
            </div>
        </div>
        <div class="col-6 col-md-4 col-lg-2 fade-in-up">
            <div class="card-modern text-center p-4">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-2" 
                     style="width:48px;height:48px;background:rgba(245,158,11,0.1);color:var(--accent);font-size:1.2rem;">
                    <i class="bi bi-building"></i>
                </div>
                <h3 class="fw-bold mb-0" style="color:var(--accent);"><c:out value="${stats.totalRecruiters}"/></h3>
                <small class="text-muted fw-500">Recruiters</small>
            </div>
        </div>
        <div class="col-6 col-md-4 col-lg-2 fade-in-up">
            <div class="card-modern text-center p-4">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-2" 
                     style="width:48px;height:48px;background:rgba(99,102,241,0.1);color:var(--primary);font-size:1.2rem;">
                    <i class="bi bi-briefcase-fill"></i>
                </div>
                <h3 class="fw-bold mb-0" style="color:var(--primary);"><c:out value="${stats.totalJobs}"/></h3>
                <small class="text-muted fw-500">Total Jobs</small>
            </div>
        </div>
        <div class="col-6 col-md-4 col-lg-2 fade-in-up">
            <div class="card-modern text-center p-4">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-2" 
                     style="width:48px;height:48px;background:rgba(16,185,129,0.1);color:var(--success);font-size:1.2rem;">
                    <i class="bi bi-check-circle-fill"></i>
                </div>
                <h3 class="fw-bold mb-0" style="color:var(--success);"><c:out value="${stats.openJobs}"/></h3>
                <small class="text-muted fw-500">Open Jobs</small>
            </div>
        </div>
        <div class="col-6 col-md-4 col-lg-2 fade-in-up">
            <div class="card-modern text-center p-4">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-2" 
                     style="width:48px;height:48px;background:rgba(239,68,68,0.1);color:var(--danger);font-size:1.2rem;">
                    <i class="bi bi-file-earmark-text-fill"></i>
                </div>
                <h3 class="fw-bold mb-0" style="color:var(--danger);"><c:out value="${stats.totalApplications}"/></h3>
                <small class="text-muted fw-500">Applications</small>
            </div>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-md-6">
            <div class="card-modern p-4">
                <h5 class="fw-bold mb-4"><i class="bi bi-cpu me-2" style="color:var(--primary);"></i>Platform Health Metrics</h5>
                
                <div class="mb-3">
                    <div class="d-flex justify-content-between mb-1">
                        <small class="fw-bold">System Performance</small>
                        <small class="text-success fw-bold">98%</small>
                    </div>
                    <div class="progress" style="height:8px; border-radius:10px; background:rgba(0,0,0,0.05);">
                        <div class="progress-bar bg-success" style="width: 98%; border-radius:10px;"></div>
                    </div>
                </div>

                <div class="mb-3">
                    <div class="d-flex justify-content-between mb-1">
                        <small class="fw-bold">Database Capacity</small>
                        <small class="text-primary fw-bold">42%</small>
                    </div>
                    <div class="progress" style="height:8px; border-radius:10px; background:rgba(0,0,0,0.05);">
                        <div class="progress-bar bg-primary" style="width: 42%; border-radius:10px;"></div>
                    </div>
                </div>

                <div class="mb-0">
                    <div class="d-flex justify-content-between mb-1">
                        <small class="fw-bold">User Conversion Rate</small>
                        <small class="text-warning fw-bold">67%</small>
                    </div>
                    <div class="progress" style="height:8px; border-radius:10px; background:rgba(0,0,0,0.05);">
                        <div class="progress-bar bg-warning" style="width: 67%; border-radius:10px;"></div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card-modern p-4">
                <h5 class="fw-bold mb-3 d-flex justify-content-between align-items-center">
                    <span><i class="bi bi-clock-history me-2 text-warning"></i>Pending Approvals</span>
                    <span class="badge bg-warning text-dark"><c:out value="${fn:length(pendingJobs)}"/> Jobs</span>
                </h5>
                
                <c:choose>
                    <c:when test="${not empty pendingJobs}">
                        <div class="list-group list-group-flush mb-3">
                            <c:forEach var="job" items="${pendingJobs}">
                                <div class="list-group-item px-0 py-3 d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="fw-bold mb-0 text-dark"><c:out value="${job.title}"/></h6>
                                        <small class="text-muted"><c:out value="${job.recruiter.companyName}"/></small>
                                    </div>
                                    <form action="<c:url value='/admin/jobs/${job.id}/approve'/>" method="POST">
                                        <button type="submit" class="btn btn-sm btn-success"><i class="bi bi-check-lg me-1"></i>Approve</button>
                                    </form>
                                </div>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="text-center py-4">
                            <i class="bi bi-check-circle text-success fs-1 mb-2 opacity-50"></i>
                            <p class="text-muted mb-0">All clear! No jobs pending review.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
                
                <hr class="my-3 opacity-10">
                <div class="d-flex gap-2 flex-wrap">
                    <a href="<c:url value='/admin/users'/>" class="btn btn-outline-modern btn-sm">Manage Users</a>
                    <a href="<c:url value='/admin/settings'/>" class="btn btn-outline-modern btn-sm">Platform Settings</a>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
