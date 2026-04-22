<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="container py-5" style="min-height:80vh;">
    <div class="mb-4">
        <a href="<c:url value='/admin/dashboard'/>" class="text-decoration-none fw-600" style="color:var(--primary);"><i class="bi bi-arrow-left me-1"></i>Back to Dashboard</a>
    </div>
    
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold mb-0">Platform Settings</h2>
        <span class="badge bg-danger">Advanced Controls</span>
    </div>

    <form action="<c:url value='/admin/settings/update'/>" method="POST">
        <div class="row g-4">
            <!-- Systems Card -->
            <div class="col-md-6">
                <div class="card-modern p-4 h-100">
                    <h5 class="fw-bold mb-4"><i class="bi bi-gear-fill me-2 text-secondary"></i> Core Systems</h5>
                    
                    <div class="form-check form-switch mb-4" style="padding-left:3rem;">
                        <input class="form-check-input" type="checkbox" name="registrationEnabled" id="registrationEnabled" value="true" ${registrationEnabled ? 'checked' : ''} style="width:3em; height:1.5em; margin-left:-3rem;">
                        <label class="form-check-label fw-bold mt-1 ms-2" for="registrationEnabled">Enable User Registrations</label>
                        <p class="small text-muted mb-0 ms-2">Allow new users and recruiters to sign up. Turn off to freeze the platform.</p>
                    </div>

                    <div class="form-check form-switch mb-4" style="padding-left:3rem;">
                        <input class="form-check-input" type="checkbox" name="otpEnabled" id="otpEnabled" value="true" ${otpEnabled ? 'checked' : ''} style="width:3em; height:1.5em; margin-left:-3rem;">
                        <label class="form-check-label fw-bold mt-1 ms-2" for="otpEnabled">Two-Factor OTP Security</label>
                        <p class="small text-muted mb-0 ms-2">Mandate email OTP verification during login sequences.</p>
                    </div>

                    <div class="form-check form-switch mb-4" style="padding-left:3rem;">
                        <input class="form-check-input" type="checkbox" name="emailNotificationsEnabled" id="emailNote" value="true" ${emailNotificationsEnabled ? 'checked' : ''} style="width:3em; height:1.5em; margin-left:-3rem;">
                        <label class="form-check-label fw-bold mt-1 ms-2" for="emailNote">Enable Outgoing Emails</label>
                        <p class="small text-muted mb-0 ms-2">Toggle global email delivery (OTP, welcomes, updates).</p>
                    </div>

                    <div class="form-check form-switch mb-4" style="padding-left:3rem;">
                        <input class="form-check-input" type="checkbox" name="aiEngineEnabled" id="aiEngine" value="true" ${aiEngineEnabled ? 'checked' : ''} style="width:3em; height:1.5em; margin-left:-3rem;">
                        <label class="form-check-label fw-bold mt-1 ms-2" for="aiEngine">AI Match Engine Configuration</label>
                        <p class="small text-muted mb-0 ms-2">Enable or disable the Applicant Tracking System AI scoring metric simulation.</p>
                    </div>

                    <hr class="my-4" style="opacity:0.1;">

                    <div class="form-check form-switch mb-2" style="padding-left:3rem;">
                        <input class="form-check-input" type="checkbox" name="maintenanceMode" id="maintenance" value="true" ${maintenanceMode ? 'checked' : ''} style="width:3em; height:1.5em; margin-left:-3rem;">
                        <label class="form-check-label fw-bold mt-1 ms-2 text-danger" for="maintenance">Maintenance Mode</label>
                        <p class="small text-muted mb-0 ms-2">Locks down all non-admin account access preventing job application or profile updates.</p>
                    </div>
                </div>
            </div>

            <!-- Business / Payment Card -->
            <div class="col-md-6">
                <div class="card-modern p-4 h-100">
                    <h5 class="fw-bold mb-4"><i class="bi bi-wallet-fill me-2 text-success"></i> Business Automation</h5>

                    <div class="form-check form-switch mb-4" style="padding-left:3rem;">
                        <input class="form-check-input" type="checkbox" name="autoApproveJobs" id="autoApproveJobs" value="true" ${autoApproveJobs ? 'checked' : ''} style="width:3em; height:1.5em; margin-left:-3rem;">
                        <label class="form-check-label fw-bold mt-1 ms-2" for="autoApproveJobs">Auto-Approve Jobs</label>
                        <p class="small text-muted mb-0 ms-2">If off, new jobs are set to PENDING and require manual review.</p>
                    </div>

                    <div class="form-check form-switch mb-4" style="padding-left:3rem;">
                        <input class="form-check-input" type="checkbox" name="showSalary" id="showSalary" value="true" ${showSalary ? 'checked' : ''} style="width:3em; height:1.5em; margin-left:-3rem;">
                        <label class="form-check-label fw-bold mt-1 ms-2" for="showSalary">Show Global Salaries</label>
                        <p class="small text-muted mb-0 ms-2">Display exact job salary amounts on listings instead of 'Contact us'.</p>
                    </div>

                    <div class="form-check form-switch mb-4" style="padding-left:3rem;">
                        <input class="form-check-input" type="checkbox" name="forceResumeUpload" id="forceResume" value="true" ${forceResumeUpload ? 'checked' : ''} style="width:3em; height:1.5em; margin-left:-3rem;">
                        <label class="form-check-label fw-bold mt-1 ms-2 text-primary" for="forceResume">Force Resume URL</label>
                        <p class="small text-muted mb-0 ms-2">If enabled, application form requires a valid resume link.</p>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-bold small">Recruiter Free Tier Limit</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light"><i class="bi bi-briefcase"></i></span>
                            <input type="number" name="freeJobLimit" class="form-control bg-light fw-bold" value="${freeJobLimit}" min="0" required>
                            <span class="input-group-text bg-light">Jobs</span>
                        </div>
                        <p class="small text-muted mt-2 mb-0">Max jobs a recruiter can post before hitting the Stripe paywall.</p>
                    </div>

                    <div class="mb-2">
                        <label class="form-label fw-bold small">Premium Cost Display (Monthly)</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light"><i class="bi bi-currency-dollar"></i></span>
                            <input type="number" name="stripeMonthlyPrice" class="form-control bg-light fw-bold text-success" value="${stripeMonthlyPrice}" required>
                        </div>
                        <p class="small text-muted mt-2 mb-0">Updates UI pricing logic automatically. (Changes exact Stripe API separately).</p>
                    </div>
                </div>
            </div>
            
            <!-- Global Settings -->
            <div class="col-12 mt-4">
                <div class="card-modern p-4">
                    <h5 class="fw-bold mb-4"><i class="bi bi-megaphone-fill me-2 text-warning"></i> Global Broadcasts</h5>
                    
                    <div>
                        <label class="form-label fw-bold small">System Announcement Banner (Leave empty to disable)</label>
                        <input type="text" name="systemAnnouncement" class="form-control bg-light" value="${systemAnnouncement}" placeholder="E.g., We are currently doing scheduled maintenance tomorrow at 5PM EST.">
                        <p class="small text-muted mt-2 mb-0">This banner will display globally at the absolute top of the page across all users.</p>
                    </div>
                </div>
            </div>
            
            <div class="col-12 text-end mt-4">
                <button type="submit" class="btn btn-primary-gradient btn-lg px-5">Deploy Updates Directly <i class="bi bi-cloud-arrow-up ms-2"></i></button>
            </div>
        </div>
    </form>
</div>

<jsp:include page="footer.jsp" />
