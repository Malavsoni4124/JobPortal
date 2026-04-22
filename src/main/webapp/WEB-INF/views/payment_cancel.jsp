<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height: 80vh;">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card-modern p-5 text-center fade-in-up">
                <div class="rounded-circle d-inline-flex align-items-center justify-content-center mx-auto mb-4" style="width:80px;height:80px;background:rgba(239,68,68,0.1);color:var(--danger);font-size:2.5rem;">
                    <i class="bi bi-x-lg"></i>
                </div>
                <h2 class="fw-bold text-dark mb-3">Payment Cancelled</h2>
                <p class="text-muted fs-5 mb-4">Your checkout process was cancelled. You have not been charged.</p>
                <a href="<c:url value='/payment/pricing'/>" class="btn btn-secondary px-4 py-2">
                    Back to Pricing
                </a>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
