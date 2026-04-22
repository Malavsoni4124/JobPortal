<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height:80vh;">
    <div class="row g-4">
        <!-- Profile Sidebar -->
        <div class="col-lg-4">
            <div class="card-modern text-center p-5 mb-4">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-3" 
                     style="width:120px;height:120px;background:var(--gradient-primary);color:white;font-size:3rem;font-weight:700;box-shadow:0 10px 25px rgba(99,102,241,0.4);">
                    <c:out value="${fn:substring(profile.name, 0, 1)}"/>
                </div>
                <h3 class="fw-bold mb-1"><c:out value="${profile.name}"/></h3>
                <p class="text-muted"><c:out value="${profile.email}"/></p>
                <c:if test="${not empty profile.phone}">
                    <p class="text-muted small mb-2"><i class="bi bi-telephone-fill me-2" style="color:var(--primary);"></i><c:out value="${profile.phone}"/></p>
                </c:if>
                <c:if test="${not empty profile.linkedinUrl}">
                    <a href="${profile.linkedinUrl}" target="_blank" class="btn btn-outline-modern btn-sm mt-2 w-100">
                        <i class="bi bi-linkedin me-2"></i>LinkedIn Profile
                    </a>
                </c:if>
                <hr class="my-4 text-muted">
                <div class="text-start">
                    <h6 class="fw-bold text-uppercase small text-muted mb-3" style="letter-spacing:1px;">Resume Status</h6>
                    <c:choose>
                        <c:when test="${not empty profile.resumePath}">
                            <div class="d-flex align-items-center gap-3">
                                <div class="rounded-circle d-flex align-items-center justify-content-center" style="width:40px;height:40px;background:rgba(16,185,129,0.1);color:var(--success);">
                                    <i class="bi bi-check-circle-fill"></i>
                                </div>
                                <div>
                                    <h6 class="mb-0 fw-bold" style="color:var(--success);">Uploaded</h6>
                                    <small class="text-muted">Ready to apply</small>
                                </div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="d-flex align-items-center gap-3">
                                <div class="rounded-circle d-flex align-items-center justify-content-center" style="width:40px;height:40px;background:rgba(245,158,11,0.1);color:var(--accent);">
                                    <i class="bi bi-exclamation-circle-fill"></i>
                                </div>
                                <div>
                                    <h6 class="mb-0 fw-bold text-dark">Not Uploaded</h6>
                                    <small class="text-muted">Required for applying</small>
                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
            
            <!-- Resume Upload Card -->
            <div class="card-modern p-4">
                <h5 class="fw-bold mb-3"><i class="bi bi-cloud-arrow-up-fill me-2" style="color:var(--primary);"></i>Upload Resume</h5>
                <form action="<c:url value='/user/upload-resume'/>" method="POST" enctype="multipart/form-data">
                    <div class="mb-3">
                        <input type="file" name="resumeFile" class="form-control bg-light" accept=".pdf,.doc,.docx" required style="border-radius:10px;">
                        <div class="form-text mt-2 small">Accepted formats: PDF, DOC, DOCX. Max size: 5MB.</div>
                    </div>
                    <button type="submit" class="btn btn-outline-modern w-100"><i class="bi bi-upload me-2"></i>Upload File</button>
                </form>
            </div>
        </div>

        <!-- Edit Profile Form -->
        <div class="col-lg-8">
            <div class="card-modern p-5 mb-4">
                <h4 class="fw-bold mb-4"><i class="bi bi-person-lines-fill me-2" style="color:var(--primary);"></i>Edit Profile Details</h4>
                <form action="<c:url value='/user/profile'/>" method="POST">
                    <div class="mb-4">
                        <label class="form-label fw-bold small text-uppercase" style="letter-spacing:0.5px;color:var(--gray);">Full Name</label>
                        <input type="text" name="name" class="form-control form-control-lg bg-light" value="<c:out value='${profile.name}'/>" required style="border-radius:12px;">
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-4">
                            <label class="form-label fw-bold small text-uppercase" style="letter-spacing:0.5px;color:var(--gray);">Phone Number</label>
                            <input type="text" name="phone" class="form-control bg-light" value="<c:out value='${profile.phone}'/>" style="border-radius:10px;">
                        </div>
                        <div class="col-md-6 mb-4">
                            <label class="form-label fw-bold small text-uppercase" style="letter-spacing:0.5px;color:var(--gray);">LinkedIn URL</label>
                            <input type="url" name="linkedinUrl" class="form-control bg-light" value="<c:out value='${profile.linkedinUrl}'/>" placeholder="https://linkedin.com/in/..." style="border-radius:10px;">
                        </div>
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-bold small text-uppercase" style="letter-spacing:0.5px;color:var(--gray);">Bio / Summary</label>
                        <textarea name="bio" class="form-control bg-light" rows="5" placeholder="Tell recruiters about your experience and goals..." style="border-radius:12px;"><c:out value="${profile.bio}"/></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary-gradient btn-lg px-5">Save Changes <i class="bi bi-save2 ms-2"></i></button>
                </form>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
