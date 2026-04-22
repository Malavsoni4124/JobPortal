<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height:80vh;display:flex;align-items:center;">
    <div class="row justify-content-center w-100">
        <div class="col-md-5">
            <div class="card-modern p-5 text-center">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-3" 
                     style="width:80px;height:80px;background:rgba(245,158,11,0.1);font-size:2rem;color:var(--accent);">
                    <i class="bi bi-key"></i>
                </div>
                <h3 class="fw-bold mb-2">Forgot Password?</h3>
                <p class="text-muted">Enter your email and we'll send you a verification code.</p>
                
                <form action="<c:url value='/forgot-password'/>" method="POST" class="text-start mt-4">
                    <div class="mb-4">
                        <label class="form-label fw-bold small">Email Address</label>
                        <input type="email" name="email" class="form-control form-control-lg bg-light" required placeholder="you@example.com" style="border-radius:12px;">
                    </div>
                    <button type="submit" class="btn btn-primary-gradient btn-lg w-100 mb-3">Send Verification Code <i class="bi bi-envelope ms-1"></i></button>
                </form>
                
                <a href="<c:url value='/login'/>" class="text-muted small text-decoration-none"><i class="bi bi-arrow-left me-1"></i>Back to Login</a>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
