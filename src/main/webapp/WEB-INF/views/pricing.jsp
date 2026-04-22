<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height: 80vh;">
    
    <div class="text-center mb-5 fade-in-up">
        <h1 class="fw-bold"><span class="gradient-text">Premium Recruiter Plan</span></h1>
        <p class="text-muted fs-5">Unlock unlimited job postings, real-time tracking, and verified candidate alerts.</p>
    </div>

    <div class="row justify-content-center fade-in-up" style="animation-delay: 0.1s;">
        <div class="col-lg-5 col-md-7">
            <div class="card-modern p-5 position-relative overflow-hidden text-center">
                <!-- Decorative background elements -->
                <div class="position-absolute top-0 end-0 p-3" style="font-size: 8rem; color: rgba(99,102,241,0.05); transform: translate(20%, -20%); z-index: 0;">
                    <i class="bi bi-star-fill"></i>
                </div>
                
                <h3 class="fw-bold text-dark position-relative z-1">Enterprise Access</h3>
                <div class="my-4 position-relative z-1">
                    <span class="fs-1 fw-bold text-dark">$99</span>
                    <span class="text-muted">/ month</span>
                </div>
                
                <ul class="list-unstyled text-start mb-5 position-relative z-1">
                    <li class="mb-3"><i class="bi bi-check-circle-fill text-success me-2"></i> Unlimited Active Job Postings</li>
                    <li class="mb-3"><i class="bi bi-check-circle-fill text-success me-2"></i> Real-time Application Alerts via WebSockets</li>
                    <li class="mb-3"><i class="bi bi-check-circle-fill text-success me-2"></i> Analytics Dashboard (Chart.js included)</li>
                    <li class="mb-3"><i class="bi bi-check-circle-fill text-success me-2"></i> Dedicated Support & AI Matching (Soon)</li>
                </ul>
                
                <c:choose>
                    <c:when test="${not empty sessionScope.user and sessionScope.role == 'RECRUITER'}">
                        <button id="checkout-button" class="btn btn-primary-gradient w-100 py-3 fw-bold fs-5 position-relative z-1">
                            Subscribe via Stripe <i class="bi bi-arrow-right ms-1"></i>
                        </button>
                    </c:when>
                    <c:otherwise>
                        <a href="<c:url value='/login'/>" class="btn btn-secondary w-100 py-3 fw-bold fs-5 position-relative z-1">
                            Login as Recruiter to Checkout
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
            <div class="text-center mt-3 text-muted small fade-in-up" style="animation-delay: 0.2s;">
                <i class="bi bi-shield-lock-fill me-1"></i> Secure checkout powered by Stripe. You can cancel anytime.
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function() {
        const btn = document.getElementById("checkout-button");
        if (btn) {
            btn.addEventListener("click", function() {
                // Disable button
                btn.disabled = true;
                btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2" role="status" aria-hidden="true"></span> Processing...';
                
                fetch("<c:url value='/payment/create-checkout-session'/>", {
                    method: "POST",
                    headers: {
                        "Accept": "application/json"
                    }
                })
                .then(response => response.json())
                .then(data => {
                    if (data.url) {
                        window.location.href = data.url;
                    } else if (data.error) {
                        alert(data.error);
                        btn.disabled = false;
                        btn.innerHTML = 'Subscribe via Stripe <i class="bi bi-arrow-right ms-1"></i>';
                    }
                })
                .catch(err => {
                    console.error("Error creating checkout session:", err);
                    alert("A network error occurred. Please try again.");
                    btn.disabled = false;
                    btn.innerHTML = 'Subscribe via Stripe <i class="bi bi-arrow-right ms-1"></i>';
                });
            });
        }
    });
</script>

<jsp:include page="footer.jsp" />
