<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!-- Footer -->
<footer class="footer">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-4 mb-3">
                <h5><i class="bi bi-briefcase-fill me-2" style="color:var(--primary-light);"></i>JobPortal</h5>
                <p class="small" style="max-width:300px;">
                    Connecting talented professionals with top companies worldwide. Your next career move starts here.
                </p>
                <div class="d-flex gap-3 mt-3">
                    <a href="https://linkedin.com/in/malav-soni" target="_blank" class="d-inline-flex align-items-center justify-content-center rounded-circle text-white text-decoration-none" 
                       style="width:36px;height:36px;background:rgba(255,255,255,0.08);"><i class="bi bi-linkedin"></i></a>
                    <a href="https://twitter.com/malavsoni" target="_blank" class="d-inline-flex align-items-center justify-content-center rounded-circle text-white text-decoration-none" 
                       style="width:36px;height:36px;background:rgba(255,255,255,0.08);"><i class="bi bi-twitter-x"></i></a>
                    <a href="https://github.com/malavsoni" target="_blank" class="d-inline-flex align-items-center justify-content-center rounded-circle text-white text-decoration-none" 
                       style="width:36px;height:36px;background:rgba(255,255,255,0.08);"><i class="bi bi-github"></i></a>
                </div>
            </div>
            <div class="col-6 col-lg-2">
                <h6 class="text-white fw-bold mb-3">For Candidates</h6>
                <ul class="list-unstyled small d-flex flex-column gap-2 mb-0">
                    <li><a href="<c:url value='/jobs'/>" class="text-white text-opacity-75 text-decoration-none">Browse Jobs</a></li>
                    <li><a href="<c:url value='/register'/>" class="text-white text-opacity-75 text-decoration-none">Create Account</a></li>
                    <li><a href="<c:url value='/jobs'/>" class="text-white text-opacity-75 text-decoration-none">Career Tips</a></li>
                </ul>
            </div>
            <div class="col-6 col-lg-2">
                <h6 class="text-white fw-bold mb-3">For Recruiters</h6>
                <ul class="list-unstyled small d-flex flex-column gap-2 mb-0">
                    <li><a href="<c:url value='/register'/>" class="text-white text-opacity-75 text-decoration-none">Post a Job</a></li>
                    <li><a href="<c:url value='/payment/pricing'/>" class="text-white text-opacity-75 text-decoration-none">Pricing</a></li>
                    <li><a href="<c:url value='/support'/>" class="text-white text-opacity-75 text-decoration-none">Help & Support</a></li>
                </ul>
            </div>
            <div class="col-lg-4">
                <h6 class="text-white fw-bold mb-3">Stay Updated</h6>
                <p class="small">Get the latest job alerts delivered to your inbox.</p>
                <div class="input-group" style="max-width:340px;">
                    <input type="email" class="form-control" placeholder="your@email.com"
                           style="border-radius:12px 0 0 12px;border:1px solid rgba(255,255,255,0.1);background:rgba(255,255,255,0.05);color:white;">
                    <button class="btn" onclick="alert('Thanks for subscribing!');" style="background:var(--gradient-primary);color:white;border-radius:0 12px 12px 0;font-weight:600;padding:0 20px;">Subscribe</button>
                </div>
            </div>
        </div>
        <div class="footer-bottom d-flex flex-wrap justify-content-between align-items-center">
            <p class="mb-0 small">&copy; 2026 JobPortal. All rights reserved.</p>
            <div class="d-flex gap-3 small">
                <a href="<c:url value='/'/>" class="text-white text-opacity-75 text-decoration-none">Privacy Policy</a>
                <a href="<c:url value='/'/>" class="text-white text-opacity-75 text-decoration-none">Terms of Service</a>
            </div>
        </div>
    </div>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
