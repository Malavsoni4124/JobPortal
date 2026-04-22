<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height:80vh;display:flex;align-items:center;">
    <div class="row justify-content-center w-100">
        <div class="col-md-5">
            <div class="card-modern p-5">
                <div class="text-center mb-4">
                    <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-3" 
                         style="width:64px;height:64px;background:rgba(99,102,241,0.1);font-size:1.5rem;color:var(--primary);">
                        <i class="bi bi-lock-fill"></i>
                    </div>
                    <h2 class="fw-bold">Welcome Back</h2>
                    <p class="text-muted">Sign in to continue your journey</p>
                </div>
                
                <form action="<c:url value='/login'/>" method="POST" id="loginForm">
                    <div class="mb-3">
                        <label class="form-label fw-bold small text-uppercase" style="letter-spacing:0.5px;color:var(--gray);">Email</label>
                        <input type="email" name="email" class="form-control form-control-lg bg-light" required placeholder="you@example.com" style="border-radius:12px;">
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-bold small text-uppercase" style="letter-spacing:0.5px;color:var(--gray);">Password</label>
                        <input type="password" name="password" class="form-control form-control-lg bg-light" required style="border-radius:12px;">
                    </div>
                    <button type="submit" id="btnSignIn" class="btn btn-primary-gradient btn-lg w-100 mb-3">Sign In <i class="bi bi-arrow-right ms-2"></i></button>
                </form>
                


                <div class="text-center">
                    <a href="<c:url value='/forgot-password'/>" class="text-muted small text-decoration-none d-block mb-2">Forgot Password?</a>
                    <span class="text-muted small">Don't have an account?</span> 
                    <a href="<c:url value='/register'/>" class="fw-bold text-decoration-none" style="color:var(--primary);">Sign Up</a>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
