<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height:80vh;">
    <div class="mb-4">
        <a href="<c:url value='/admin/dashboard'/>" class="text-decoration-none fw-600" style="color:var(--primary);"><i class="bi bi-arrow-left me-1"></i>Back to Dashboard</a>
    </div>
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold mb-0">User Management</h2>
        <button class="btn btn-primary-gradient" data-bs-toggle="modal" data-bs-target="#addUserModal"><i class="bi bi-plus-lg me-1"></i> Add User</button>
    </div>

    <div class="card-modern overflow-hidden">
        <div class="table-responsive">
            <table class="table table-hover mb-0 align-middle">
                <thead>
                    <tr style="background:var(--bg);">
                        <th class="py-3 px-4 fw-bold small text-uppercase text-muted">ID</th>
                        <th class="py-3 fw-bold small text-uppercase text-muted">Name</th>
                        <th class="py-3 fw-bold small text-uppercase text-muted">Email</th>
                        <th class="py-3 fw-bold small text-uppercase text-muted">Role</th>
                        <th class="py-3 fw-bold small text-uppercase text-muted">Joined</th>
                        <th class="py-3 fw-bold small text-uppercase text-muted text-end pe-4">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="u" items="${users}">
                        <tr>
                            <td class="px-4 py-3 text-muted">#<c:out value="${u.id}"/></td>
                            <td class="py-3 fw-bold"><c:out value="${u.name}"/></td>
                            <td class="py-3 text-muted"><c:out value="${u.email}"/></td>
                            <td class="py-3">
                                <c:choose>
                                    <c:when test="${u.role == 'ADMIN'}">
                                        <span class="badge px-3 py-2" style="background:rgba(239,68,68,0.1);color:var(--danger);border-radius:8px;">Admin</span>
                                    </c:when>
                                    <c:when test="${u.role == 'RECRUITER'}">
                                        <span class="badge px-3 py-2" style="background:rgba(245,158,11,0.1);color:var(--accent);border-radius:8px;">Recruiter</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge-type px-3 py-2">User</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="py-3 text-muted small"><c:out value="${u.createdAt}"/></td>
                            <td class="py-3 text-end pe-4">
                                <c:if test="${u.role != 'ADMIN'}">
                                    <button class="btn btn-sm text-primary me-2" data-bs-toggle="modal" data-bs-target="#editUserModal${u.id}">
                                        <i class="bi bi-pencil-square"></i>
                                    </button>
                                    <form action="<c:url value='/admin/users/${u.id}/delete'/>" method="POST" class="d-inline"
                                          onsubmit="return confirm('Delete this user permanently?');">
                                        <button type="submit" class="btn btn-sm" style="color:var(--danger);"><i class="bi bi-trash3"></i></button>
                                    </form>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Add User Modal -->
<div class="modal fade" id="addUserModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius:16px; border:none; box-shadow:0 10px 30px rgba(0,0,0,0.1);">
            <div class="modal-header border-0 pb-0">
                <h5 class="modal-title fw-bold">Create New User</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form action="<c:url value='/admin/users/create'/>" method="POST">
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label small fw-bold text-muted">Full Name</label>
                        <input type="text" name="name" class="form-control bg-light" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-bold text-muted">Email Address</label>
                        <input type="email" name="email" class="form-control bg-light" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-bold text-muted">Temporary Password</label>
                        <input type="password" name="password" class="form-control bg-light" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-bold text-muted">Account Role</label>
                        <select name="role" class="form-select bg-light" required>
                            <option value="USER">User (Candidate)</option>
                            <option value="RECRUITER">Recruiter</option>
                            <option value="ADMIN">Admin</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer border-0 pt-0">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary-gradient">Create Account</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Generate Edit Modals for Each User -->
<c:forEach var="u" items="${users}">
    <c:if test="${u.role != 'ADMIN'}">
        <div class="modal fade" id="editUserModal${u.id}" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content" style="border-radius:16px; border:none; box-shadow:0 10px 30px rgba(0,0,0,0.1);">
                    <div class="modal-header border-0 pb-0">
                        <h5 class="modal-title fw-bold">Edit User Details</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <form action="<c:url value='/admin/users/${u.id}/edit'/>" method="POST">
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-muted">Full Name</label>
                                <input type="text" name="name" class="form-control bg-light" value="${u.name}" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-muted">Account Role</label>
                                <select name="role" class="form-select bg-light" required>
                                    <option value="USER" ${u.role == 'USER' ? 'selected' : ''}>User (Candidate)</option>
                                    <option value="RECRUITER" ${u.role == 'RECRUITER' ? 'selected' : ''}>Recruiter</option>
                                    <option value="ADMIN" ${u.role == 'ADMIN' ? 'selected' : ''}>Admin</option>
                                </select>
                            </div>
                            <p class="small text-muted mb-0"><i class="bi bi-info-circle me-1"></i> Passwords must be reset by the user via Forgot Password.</p>
                        </div>
                        <div class="modal-footer border-0 pt-0">
                            <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                            <button type="submit" class="btn btn-primary-gradient">Save Changes</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </c:if>
</c:forEach>

<jsp:include page="footer.jsp" />
