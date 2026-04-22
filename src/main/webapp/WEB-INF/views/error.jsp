<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="container py-5 text-center flex-grow-1 d-flex flex-column justify-content-center" style="min-height:75vh;">
    <div style="font-size: 8rem; color: var(--danger); opacity: 0.1; line-height: 1;"><i class="bi bi-exclamation-triangle-fill"></i></div>
    <h1 class="display-3 fw-bold text-dark mt-n4 mb-1">Oops!</h1>
    <h3 class="fw-normal text-muted mb-4">Something went wrong. <c:if test="${not empty errorCode}"><span class="badge bg-danger bg-opacity-10 text-danger fs-6">Error ${errorCode}</span></c:if></h3>
    <c:if test="${not empty errorMessage}">
        <p class="lead text-danger bg-danger bg-opacity-10 d-inline-block px-4 py-3 rounded-pill">
            <i class="bi bi-x-circle-fill me-2"></i><c:out value="${errorMessage}"/>
        </p>
    </c:if>
    <div class="mt-5">
        <a href="<c:url value='/'/>" class="btn btn-primary-gradient btn-lg px-5"><i class="bi bi-house-door-fill me-2"></i>Return Home</a>
    </div>
</div>

<jsp:include page="footer.jsp" />
