<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height: 80vh;">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card-modern p-5 text-center fade-in-up">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mx-auto mb-4" style="width:80px;height:80px;background:rgba(16,185,129,0.1);color:var(--success);font-size:2.5rem;">
                    <i class="bi bi-check-lg"></i>
                </div>
                <h2 class="fw-bold text-dark mb-3">Payment Successful!</h2>
                <p class="text-muted fs-5 mb-4"><c:out value="${message != null ? message : 'Thank you for upgrading your recruiter account.'}"/></p>
                <a href="<c:url value='/recruiter/dashboard'/>" class="btn btn-primary-gradient px-4 py-2">
                    Go to Dashboard <i class="bi bi-arrow-right ms-1"></i>
                </a>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
