<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height:80vh;display:flex;align-items:center;">
    <div class="row justify-content-center w-100">
        <div class="col-md-5">
            <div class="card-modern p-5 text-center">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-3" 
                     style="width:80px;height:80px;background:rgba(16,185,129,0.1);font-size:2rem;color:var(--success);">
                    <i class="bi bi-shield-check"></i>
                </div>
                <h3 class="fw-bold mb-2">Reset Password</h3>
                <p class="text-muted">Enter the code sent to <strong><c:out value="${maskedEmail}"/></strong> and set your new password.</p>
                
                <form action="<c:url value='/reset-password'/>" method="POST" class="text-start mt-4">
                    <div class="mb-3">
                        <label class="form-label fw-bold small text-uppercase" style="letter-spacing:1px; color:var(--gray);">Verification Code</label>
                        <input type="text" name="otp" class="form-control form-control-lg text-center bg-light fw-bold" 
                               required maxlength="6" placeholder="0 0 0 0 0 0"
                               style="border-radius:12px;font-size:1.8rem;letter-spacing:10px; border: 2px border-transparent; transition: all 0.3s ease; box-shadow: inset 0 2px 4px rgba(0,0,0,0.05);">
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold small">New Password</label>
                        <input type="password" name="newPassword" class="form-control form-control-lg bg-light" required minlength="8" style="border-radius:12px;">
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-bold small">Confirm Password</label>
                        <input type="password" name="confirmPassword" class="form-control form-control-lg bg-light" required minlength="8" style="border-radius:12px;">
                    </div>
                    <button type="submit" class="btn btn-primary-gradient btn-lg w-100 mb-3">Reset Password <i class="bi bi-check-lg ms-1"></i></button>
                </form>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
