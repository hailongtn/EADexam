<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SIS - Quản lý Sinh Viên</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background-color: #f0f2f5; }
        .navbar-brand { font-weight: 700; letter-spacing: 1px; }
        .card { border: none; border-radius: 12px; box-shadow: 0 2px 12px rgba(0,0,0,0.08); }
        .card-header { border-radius: 12px 12px 0 0 !important; }
        .table th { font-size: 0.85rem; text-transform: uppercase; letter-spacing: 0.5px; }
        .btn-action { min-width: 120px; }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="scores">
            <i class="bi bi-mortarboard-fill me-2"></i>SIS System
        </a>
        <div class="navbar-nav ms-auto">
            <a class="nav-link active" href="students"><i class="bi bi-people-fill me-1"></i>Students</a>
            <a class="nav-link" href="subjects"><i class="bi bi-book-fill me-1"></i>Subjects</a>
            <a class="nav-link" href="scores"><i class="bi bi-clipboard-data-fill me-1"></i>Scores</a>
        </div>
    </div>
</nav>

<div class="container py-4">

    <!-- Alert messages -->
    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle-fill me-2"></i>${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="bi bi-exclamation-triangle-fill me-2"></i>${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="row g-4">
        <!-- Form thêm sinh viên -->
        <div class="col-lg-4">
            <div class="card">
                <div class="card-header bg-primary text-white py-3">
                    <h5 class="mb-0"><i class="bi bi-person-plus-fill me-2"></i>Add Student</h5>
                </div>
                <div class="card-body p-4">
                    <form action="students" method="post" novalidate>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Student Code <span class="text-danger">*</span></label>
                            <input type="text" name="studentCode" class="form-control" placeholder="e.g. SV001" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Full Name <span class="text-danger">*</span></label>
                            <input type="text" name="fullName" class="form-control" placeholder="Nguyen Van A" required>
                        </div>
                        <div class="mb-4">
                            <label class="form-label fw-semibold">Address</label>
                            <input type="text" name="address" class="form-control" placeholder="Ha Noi">
                        </div>
                        <button type="submit" class="btn btn-primary w-100 btn-action">
                            <i class="bi bi-plus-circle me-1"></i>Add Student
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Danh sách sinh viên -->
        <div class="col-lg-8">
            <div class="card">
                <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                    <h5 class="mb-0 text-primary"><i class="bi bi-people me-2"></i>Student List</h5>
                    <span class="badge bg-primary rounded-pill">${students.size()} students</span>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th class="ps-4">#</th>
                                    <th>Student Code</th>
                                    <th>Full Name</th>
                                    <th>Address</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty students}">
                                        <tr>
                                            <td colspan="4" class="text-center text-muted py-5">
                                                <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                                No students found. Add one above!
                                            </td>
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="s" items="${students}" varStatus="loop">
                                            <tr>
                                                <td class="ps-4 text-muted">${s.studentId}</td>
                                                <td><span class="badge bg-light text-dark border">${s.studentCode}</span></td>
                                                <td class="fw-semibold">${s.fullName}</td>
                                                <td class="text-muted">${s.address}</td>
                                            </tr>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div><!-- /row -->
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

