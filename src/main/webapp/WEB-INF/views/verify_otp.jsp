<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height:80vh;display:flex;align-items:center;">
    <div class="row justify-content-center w-100">
        <div class="col-md-5">
            <div class="card-modern p-5 text-center">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-3" 
                     style="width:80px;height:80px;background:rgba(99,102,241,0.1);font-size:2rem;color:var(--primary);">
                    <i class="bi bi-shield-lock"></i>
                </div>
                <h3 class="fw-bold mb-2">Verify Your Identity</h3>
                <p class="text-muted">We sent a 6-digit code to <strong><c:out value="${maskedEmail}"/></strong></p>
                
                <form action="<c:url value='/verify-otp'/>" method="POST" class="text-start mt-4">
                    <input type="hidden" name="type" value="${type}">
                    <div class="mb-4">
                        <label class="form-label fw-bold small">Enter OTP Code</label>
                        <input type="text" name="otp" class="form-control form-control-lg text-center bg-light fw-bold" 
                               required maxlength="6" autofocus placeholder="0 0 0 0 0 0"
                               style="border-radius:12px;font-size:1.5rem;letter-spacing:12px;">
                    </div>
                    <button type="submit" class="btn btn-primary-gradient btn-lg w-100 mb-3">Verify <i class="bi bi-check-lg ms-1"></i></button>
                </form>
                
                <p class="text-muted small mt-3">
                    Didn't receive the code? 
                    <a href="<c:url value='/resend-otp?type=${type}'/>" class="fw-bold text-decoration-none" style="color:var(--primary);">Resend OTP</a>
                </p>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
