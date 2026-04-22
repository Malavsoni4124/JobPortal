<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height:80vh;">
    <div class="mb-4">
        <a href="<c:url value='/recruiter/dashboard'/>" class="text-decoration-none fw-600" style="color:var(--primary);"><i class="bi bi-arrow-left me-1"></i>Back to Dashboard</a>
    </div>
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-1">Applications for "<c:out value="${job.title}"/>"</h2>
            <p class="text-muted mb-0"><c:out value="${applications.size()}"/> applicants</p>
        </div>
    </div>

    <c:if test="${empty applications}">
        <div class="card-modern text-center py-5">
            <i class="bi bi-people display-1 d-block mb-3" style="color:var(--gray-light);"></i>
            <h4 class="fw-bold text-muted">No applications yet</h4>
        </div>
    </c:if>

    <c:if test="${not empty applications}">
        <div class="card-modern overflow-hidden">
            <div class="table-responsive">
                <table class="table table-hover mb-0 align-middle">
                    <thead>
                        <tr style="background:var(--bg);">
                            <th class="py-3 px-4 fw-bold small text-uppercase text-muted">Applicant</th>
                            <th class="py-3 fw-bold small text-uppercase text-muted">Email</th>
                            <th class="py-3 fw-bold small text-uppercase text-muted">Resume</th>
                            <th class="py-3 fw-bold small text-uppercase" style="color:var(--primary);">AI Match</th>
                            <th class="py-3 fw-bold small text-uppercase text-muted">Status</th>
                            <th class="py-3 fw-bold small text-uppercase text-muted text-end pe-4">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="app" items="${applications}">
                            <tr>
                                <td class="px-4 py-3">
                                    <div class="d-flex align-items-center gap-2">
                                        <div class="rounded-circle d-flex align-items-center justify-content-center" 
                                             style="width:36px;height:36px;background:var(--gradient-primary);color:white;font-size:0.8rem;font-weight:700;">
                                            <c:out value="${fn:substring(app.user.name, 0, 1)}"/>
                                        </div>
                                        <span class="fw-bold"><c:out value="${app.user.name}"/></span>
                                    </div>
                                </td>
                                <td class="py-3 text-muted"><c:out value="${app.user.email}"/></td>
                                <td class="py-3">
                                    <c:if test="${not empty app.resumeUrl}">
                                        <a href="${app.resumeUrl}" target="_blank" class="text-decoration-none fw-bold" style="color:var(--primary);">
                                            <i class="bi bi-file-earmark-text me-1"></i>View
                                        </a>
                                    </c:if>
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
                                            <span class="badge-type px-3 py-2"><c:out value="${app.status}"/></span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="py-3 text-end pe-4">
                                    <form action="<c:url value='/recruiter/application/${app.id}/status'/>" method="POST" class="d-inline-flex gap-1">
                                        <input type="hidden" name="jobId" value="${job.id}">
                                        <select name="status" class="form-select form-select-sm" style="width:auto;border-radius:8px;">
                                            <option value="SHORTLISTED" ${app.status == 'SHORTLISTED' ? 'selected' : ''}>Shortlist</option>
                                            <option value="ACCEPTED" ${app.status == 'ACCEPTED' ? 'selected' : ''}>Accept</option>
                                            <option value="REJECTED" ${app.status == 'REJECTED' ? 'selected' : ''}>Reject</option>
                                        </select>
                                        <button type="submit" class="btn btn-sm btn-primary-gradient">Update</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </c:if>
</div>

<jsp:include page="footer.jsp" />
