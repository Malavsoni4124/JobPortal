<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-7">
            <div class="card-modern p-5">
                <div class="text-center mb-4">
                    <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-3" 
                         style="width:64px;height:64px;background:rgba(99,102,241,0.1);font-size:1.5rem;color:var(--primary);">
                        <i class="bi bi-person-plus-fill"></i>
                    </div>
                    <h2 class="fw-bold">Create Account</h2>
                    <p class="text-muted">Join thousands of professionals</p>
                </div>
                
                <form action="<c:url value='/register'/>" method="POST" id="registerForm">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-bold small text-uppercase" style="letter-spacing:0.5px;color:var(--gray);">Full Name</label>
                            <input type="text" name="name" class="form-control form-control-lg bg-light" required style="border-radius:12px;">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-bold small text-uppercase" style="letter-spacing:0.5px;color:var(--gray);">Email</label>
                            <input type="email" name="email" class="form-control form-control-lg bg-light" required style="border-radius:12px;">
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label fw-bold small text-uppercase" style="letter-spacing:0.5px;color:var(--gray);">Password</label>
                        <input type="password" name="passwordHash" class="form-control form-control-lg bg-light" required minlength="8" style="border-radius:12px;">
                        <div class="form-text">Must be at least 8 characters long.</div>
                    </div>

                    <!-- Role Selector -->
                    <div class="mb-4">
                        <label class="form-label fw-bold small text-uppercase" style="letter-spacing:0.5px;color:var(--gray);">I am a</label>
                        <div class="row g-2">
                            <div class="col-6">
                                <input type="radio" name="roleType" value="USER" id="roleUser" class="btn-check" checked>
                                <label for="roleUser" class="btn btn-outline-secondary w-100 py-3 fw-bold" style="border-radius:12px;">
                                    <i class="bi bi-person me-2"></i>Job Seeker
                                </label>
                            </div>
                            <div class="col-6">
                                <input type="radio" name="roleType" value="RECRUITER" id="roleRecruiter" class="btn-check">
                                <label for="roleRecruiter" class="btn btn-outline-secondary w-100 py-3 fw-bold" style="border-radius:12px;">
                                    <i class="bi bi-building me-2"></i>Recruiter
                                </label>
                            </div>
                        </div>
                    </div>

                    <!-- Recruiter Fields (toggled by JS) -->
                    <div id="recruiterFields" style="display:none;">
                        <div class="mb-3">
                            <label class="form-label fw-bold small text-uppercase" style="letter-spacing:0.5px;color:var(--gray);">Company Name</label>
                            <input type="text" name="companyName" class="form-control form-control-lg bg-light" style="border-radius:12px;">
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold small text-uppercase" style="letter-spacing:0.5px;color:var(--gray);">Website</label>
                                <input type="url" name="website" class="form-control bg-light" style="border-radius:12px;" placeholder="https://...">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold small text-uppercase" style="letter-spacing:0.5px;color:var(--gray);">Overview</label>
                                <input type="text" name="overview" class="form-control bg-light" style="border-radius:12px;">
                            </div>
                        </div>
                    </div>

                    <button type="submit" id="signupBtn" class="btn btn-primary-gradient btn-lg w-100 mb-3">Create Account <i class="bi bi-arrow-right ms-2"></i></button>
                </form>
                
                <div class="text-center">
                    <span class="text-muted small">Already have an account?</span> 
                    <a href="<c:url value='/login'/>" class="fw-bold text-decoration-none" style="color:var(--primary);">Sign In</a>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
document.querySelectorAll('input[name="roleType"]').forEach(r => {
    r.addEventListener('change', () => {
        document.getElementById('recruiterFields').style.display = 
            document.getElementById('roleRecruiter').checked ? 'block' : 'none';
    });
});
// Enter key support
document.getElementById('registerForm').addEventListener('keydown', function(e) {
    if (e.key === 'Enter') { e.preventDefault(); document.getElementById('signupBtn').click(); }
});
</script>

<jsp:include page="footer.jsp" />
