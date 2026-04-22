<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="py-5" style="background:var(--gradient-hero); color:white;">
    <div class="container text-center">
        <h1 class="fw-bold mb-3">Help Center & Support</h1>
        <p class="text-white-50 mx-auto" style="max-width:600px;">Have questions or need assistance? Our team is here to help you navigate your career journey.</p>
    </div>
</div>

<div class="container py-5" style="min-height:70vh;">
    <div class="row g-5">
        <div class="col-lg-6">
            <div class="card-modern p-5">
                <h4 class="fw-bold mb-4">Send a Message</h4>
                <form action="<c:url value='/support/send'/>" method="POST">
                    <div class="row g-3">
                        <div class="col-md-6 text-start">
                            <label class="form-label small fw-bold">Full Name</label>
                            <input type="text" name="name" class="form-control bg-light" required placeholder="John Doe">
                        </div>
                        <div class="col-md-6 text-start">
                            <label class="form-label small fw-bold">Email Address</label>
                            <input type="email" name="email" class="form-control bg-light" required placeholder="john@example.com">
                        </div>
                        <div class="col-12 text-start">
                            <label class="form-label small fw-bold">Subject</label>
                            <input type="text" name="subject" class="form-control bg-light" required placeholder="How can we help?">
                        </div>
                        <div class="col-12 text-start">
                            <label class="form-label small fw-bold">Message</label>
                            <textarea name="message" class="form-control bg-light" rows="5" required placeholder="Describe your issue in detail..."></textarea>
                        </div>
                        <div class="col-12">
                            <button type="submit" class="btn btn-primary-gradient btn-lg w-100 mt-2">Submit Request <i class="bi bi-send ms-1"></i></button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
        
        <div class="col-lg-6">
            <h4 class="fw-bold mb-4 mt-2">Common Questions</h4>
            <div class="accordion accordion-flush" id="supportFaq">
                <div class="accordion-item bg-transparent mb-3 border-0">
                    <h2 class="accordion-header">
                        <button class="accordion-button collapsed card-modern p-4 fw-bold" type="button" data-bs-toggle="collapse" data-bs-target="#q1" style="border-radius:12px;">
                            How do I post a job as a recruiter?
                        </button>
                    </h2>
                    <div id="q1" class="accordion-collapse collapse" data-bs-parent="#supportFaq">
                        <div class="accordion-body text-muted small px-2">
                            After creating a Recruiter account, you can access your dashboard and click "Post a Job". Note that free tiers have limits set by the Administrator.
                        </div>
                    </div>
                </div>
                
                <div class="accordion-item bg-transparent mb-3 border-0">
                    <h2 class="accordion-header">
                        <button class="accordion-button collapsed card-modern p-4 fw-bold" type="button" data-bs-toggle="collapse" data-bs-target="#q2" style="border-radius:12px;">
                            Is my data secure?
                        </button>
                    </h2>
                    <div id="q2" class="accordion-collapse collapse" data-bs-parent="#supportFaq">
                        <div class="accordion-body text-muted small px-2">
                            Yes, we use industry-standard encryption and optional Two-Factor Authentication (OTP) to protect your account.
                        </div>
                    </div>
                </div>

                <div class="accordion-item bg-transparent mb-3 border-0">
                    <h2 class="accordion-header">
                        <button class="accordion-button collapsed card-modern p-4 fw-bold" type="button" data-bs-toggle="collapse" data-bs-target="#q3" style="border-radius:12px;">
                            Why is my job PENDING?
                        </button>
                    </h2>
                    <div id="q3" class="accordion-collapse collapse" data-bs-parent="#supportFaq">
                        <div class="accordion-body text-muted small px-2">
                            The Administrator may have enabled "Manual Review" for all new listings to ensure quality. Your job will appear on the board once approved.
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="card-modern p-4 mt-5 border-0" style="background:rgba(99,102,241,0.05);">
                <div class="d-flex align-items-center gap-3">
                    <div class="rounded-circle d-flex align-items-center justify-content-center" style="width:48px;height:48px;background:var(--primary);color:white;">
                        <i class="bi bi-chat-heart"></i>
                    </div>
                    <div>
                        <h6 class="fw-bold mb-0">Direct Contact</h6>
                        <p class="small text-muted mb-0">support@jobportal.com</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
