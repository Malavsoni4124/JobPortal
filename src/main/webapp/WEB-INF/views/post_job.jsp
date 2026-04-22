<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card-modern p-5">
                <div class="mb-4">
                    <a href="<c:url value='/recruiter/dashboard'/>" class="text-decoration-none fw-600" style="color:var(--primary);"><i class="bi bi-arrow-left me-1"></i>Back to Dashboard</a>
                </div>
                <h2 class="fw-bold mb-1">Post a New Job</h2>
                <p class="text-muted mb-4">Fill in the details to attract the best candidates</p>
                
                <form action="<c:url value='/recruiter/post-job'/>" method="POST">
                    <div class="mb-4">
                        <label class="form-label fw-bold">Job Title</label>
                        <input type="text" name="title" class="form-control form-control-lg bg-light" placeholder="e.g. Senior Software Engineer" required style="border-radius:12px;">
                    </div>
                    
                    <div class="row">
                        <div class="col-md-6 mb-4">
                            <label class="form-label fw-bold">Location</label>
                            <input type="text" name="location" class="form-control bg-light" placeholder="e.g. San Francisco, Remote" required style="border-radius:10px;">
                        </div>
                        <div class="col-md-6 mb-4">
                            <label class="form-label fw-bold">Salary (USD)</label>
                            <input type="number" step="0.01" name="salary" class="form-control bg-light" placeholder="e.g. 120000" required style="border-radius:10px;">
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-4 mb-4">
                            <label class="form-label fw-bold">Job Type</label>
                            <select name="jobType" class="form-select bg-light" style="border-radius:10px;">
                                <option value="FULL_TIME">Full Time</option>
                                <option value="PART_TIME">Part Time</option>
                                <option value="CONTRACT">Contract</option>
                                <option value="INTERNSHIP">Internship</option>
                                <option value="REMOTE">Remote</option>
                            </select>
                        </div>
                        <div class="col-md-4 mb-4">
                            <label class="form-label fw-bold">Experience</label>
                            <select name="experienceLevel" class="form-select bg-light" style="border-radius:10px;">
                                <option value="ENTRY">Entry Level</option>
                                <option value="MID">Mid Level</option>
                                <option value="SENIOR">Senior Level</option>
                                <option value="LEAD">Lead / Manager</option>
                            </select>
                        </div>
                        <div class="col-md-4 mb-4">
                            <label class="form-label fw-bold">Category</label>
                            <select name="category" class="form-select bg-light" style="border-radius:10px;">
                                <option value="IT">IT & Software</option>
                                <option value="Marketing">Marketing</option>
                                <option value="Finance">Finance</option>
                                <option value="Sales">Sales</option>
                                <option value="Engineering">Engineering</option>
                                <option value="Design">Design</option>
                                <option value="HR">Human Resources</option>
                                <option value="Operations">Operations</option>
                                <option value="Other">Other</option>
                            </select>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-bold">Job Description</label>
                        <textarea name="description" class="form-control bg-light" rows="8" placeholder="Outline the role, responsibilities, and requirements..." required style="border-radius:12px;"></textarea>
                    </div>

                    <button type="submit" class="btn btn-primary-gradient btn-lg w-100">
                        <i class="bi bi-send-fill me-2"></i>Publish Job
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
