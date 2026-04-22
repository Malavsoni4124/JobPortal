<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height:80vh;">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-1">My Applications</h2>
            <p class="text-muted mb-0">Track your job applications</p>
        </div>
        <a href="<c:url value='/jobs'/>" class="btn btn-primary-gradient"><i class="bi bi-search me-2"></i>Browse Jobs</a>
    </div>

    <c:if test="${empty applications}">
        <div class="card-modern text-center py-5">
            <i class="bi bi-inbox display-1 d-block mb-3" style="color:var(--gray-light);"></i>
            <h4 class="fw-bold text-muted">No applications yet</h4>
            <p class="text-muted mb-4">Start browsing jobs and apply to your dream positions.</p>
            <a href="<c:url value='/jobs'/>" class="btn btn-primary-gradient">Find Jobs</a>
        </div>
    </c:if>

    <c:if test="${not empty applications}">
        <div class="card-modern overflow-hidden">
            <div class="table-responsive">
                <table class="table table-hover mb-0 align-middle">
                    <thead>
                        <tr style="background:var(--bg);">
                            <th class="py-3 px-4 fw-bold small text-uppercase text-muted">Job</th>
                            <th class="py-3 fw-bold small text-uppercase text-muted">Company</th>
                            <th class="py-3 fw-bold small text-uppercase" style="color:var(--primary);">ATS Match</th>
                            <th class="py-3 fw-bold small text-uppercase text-muted">Status</th>
                            <th class="py-3 fw-bold small text-uppercase text-muted">Applied</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="app" items="${applications}">
                            <tr>
                                <td class="px-4 py-3">
                                    <a href="<c:url value='/job/${app.job.id}'/>" class="fw-bold text-decoration-none text-dark">
                                        <c:out value="${app.job.title}"/>
                                    </a>
                                </td>
                                <td class="py-3">
                                    <div class="d-flex align-items-center gap-2">
                                        <div class="company-avatar" style="width:32px;height:32px;font-size:0.75rem;border-radius:8px;">
                                            <c:out value="${fn:substring(app.job.recruiter.companyName, 0, 1)}"/>
                                        </div>
                                        <c:out value="${app.job.recruiter.companyName}"/>
                                    </div>
                                </td>
                                <td class="py-3">
                                    <div class="d-flex align-items-center gap-2">
                                        <div class="progress" style="height: 6px; width: 60px;">
                                            <div class="progress-bar ${app.aiMatchScore >= 80 ? 'bg-success' : (app.aiMatchScore >= 70 ? 'bg-warning' : 'bg-danger')}" 
                                                 role="progressbar" style="width: ${app.aiMatchScore}%"></div>
                                        </div>
                                        <span class="fw-bold small text-muted"><c:out value="${app.aiMatchScore}"/>%</span>
                                    </div>
                                </td>
                                <td class="py-3">
                                    <c:choose>
                                        <c:when test="${app.status == 'APPLIED'}">
                                            <span class="badge-type px-3 py-2">Applied</span>
                                        </c:when>
                                        <c:when test="${app.status == 'SHORTLISTED'}">
                                            <span class="badge px-3 py-2" style="background:rgba(245,158,11,0.1);color:var(--accent);border-radius:8px;">Shortlisted</span>
                                        </c:when>
                                        <c:when test="${app.status == 'ACCEPTED'}">
                                            <span class="badge px-3 py-2" style="background:rgba(16,185,129,0.1);color:var(--success);border-radius:8px;">Accepted</span>
                                        </c:when>
                                        <c:when test="${app.status == 'REJECTED'}">
                                            <span class="badge px-3 py-2" style="background:rgba(239,68,68,0.1);color:var(--danger);border-radius:8px;">Rejected</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-secondary px-3 py-2" style="border-radius:8px;"><c:out value="${app.status}"/></span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="py-3 text-muted small"><c:out value="${app.appliedAt}"/></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </c:if>
</div>

<jsp:include page="footer.jsp" />
