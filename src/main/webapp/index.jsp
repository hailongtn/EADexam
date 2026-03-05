<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SIS – Student Information System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background: #f4f6fb; color: #1e293b; font-family: 'Segoe UI', sans-serif; }

        /* ── Navbar ── */
        .navbar { background: linear-gradient(135deg, #1e3a5f 0%, #2563eb 100%); }
        .navbar-brand { font-weight: 800; font-size: 1.2rem; letter-spacing: .5px; }

        /* ── Stat cards ── */
        .stat-card {
            border-radius: 16px;
            padding: 1.2rem 1.5rem;
            color: #fff;
            display: flex;
            align-items: center;
            gap: 1rem;
            box-shadow: 0 4px 18px rgba(0,0,0,.12);
        }
        .stat-card.sc-blue   { background: linear-gradient(135deg, #2563eb, #1d4ed8); }
        .stat-card.sc-indigo { background: linear-gradient(135deg, #7c3aed, #6d28d9); }
        .stat-card.sc-teal   { background: linear-gradient(135deg, #0891b2, #0e7490); }

        /* ── Cards ── */
        .card { border: none; border-radius: 16px; box-shadow: 0 2px 16px rgba(0,0,0,.07); }
        .card-header {
            border-radius: 16px 16px 0 0 !important;
            background: #fff !important;
            border-bottom: 1px solid #e8edf5;
            padding: .85rem 1.25rem;
        }

        /* ── Table ── */
        .table thead th {
            font-size: .75rem; text-transform: uppercase;
            letter-spacing: .6px; background: #f1f5f9;
            color: #64748b; white-space: nowrap;
        }
        .table-hover tbody tr:hover { background: #f8faff; }

        /* ── Grade badges ── */
        .grade-A { background: #dcfce7; color: #166534; font-weight: 700; }
        .grade-B { background: #dbeafe; color: #1e40af; font-weight: 700; }
        .grade-D { background: #fef9c3; color: #854d0e; font-weight: 700; }
        .grade-F { background: #fee2e2; color: #991b1b; font-weight: 700; }

        /* ── Navbar action buttons ── */
        .btn-nav-student { background:#fff; color:#2563eb; border:2px solid #2563eb; font-weight:600; }
        .btn-nav-student:hover { background:#2563eb; color:#fff; }
        .btn-nav-subject { background:#fff; color:#7c3aed; border:2px solid #7c3aed; font-weight:600; }
        .btn-nav-subject:hover { background:#7c3aed; color:#fff; }
        .btn-nav-score   { background:#fff; color:#0891b2; border:2px solid #0891b2; font-weight:600; }
        .btn-nav-score:hover   { background:#0891b2; color:#fff; }
        .btn-action { min-width: 130px; transition: all .2s; }

        /* ── Modal headers ── */
        .mh-student { background: linear-gradient(135deg,#2563eb,#1d4ed8); color:#fff; }
        .mh-subject { background: linear-gradient(135deg,#7c3aed,#6d28d9); color:#fff; }
        .mh-score   { background: linear-gradient(135deg,#0891b2,#0e7490); color:#fff; }

        /* ── Misc ── */
        .badge-credit { background:#e2e8f0; color:#475569; font-weight:600; }
        .badge-records { background:#1d4ed8; }
        footer { color: #94a3b8; }
    </style>
</head>
<body>

<%-- ══════ NAVBAR ══════ --%>
<nav class="navbar navbar-expand-lg navbar-dark shadow">
    <div class="container-fluid px-4">
        <span class="navbar-brand">
            <i class="bi bi-mortarboard-fill me-2"></i>SIS System
        </span>
        <div class="ms-auto d-flex gap-2 flex-wrap">
            <button class="btn btn-nav-student btn-sm btn-action rounded-pill"
                    data-bs-toggle="modal" data-bs-target="#modalStudent">
                <i class="bi bi-person-plus-fill me-1"></i>+ Student
            </button>
            <button class="btn btn-nav-subject btn-sm btn-action rounded-pill"
                    data-bs-toggle="modal" data-bs-target="#modalSubject">
                <i class="bi bi-book-fill me-1"></i>+ Subject
            </button>
            <button class="btn btn-nav-score btn-sm btn-action rounded-pill"
                    data-bs-toggle="modal" data-bs-target="#modalScore">
                <i class="bi bi-clipboard-plus-fill me-1"></i>+ Score
            </button>
        </div>
    </div>
</nav>

<%-- ══════ MAIN ══════ --%>
<div class="container-fluid px-4 py-4">

    <%-- Flash alerts --%>
    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show shadow-sm rounded-3">
            <i class="bi bi-check-circle-fill me-2"></i>${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show shadow-sm rounded-3">
            <i class="bi bi-exclamation-triangle-fill me-2"></i>${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <%-- Stat cards --%>
    <div class="row g-3 mb-4">
        <div class="col-6 col-md-4">
            <div class="stat-card sc-blue">
                <i class="bi bi-people-fill fs-2 opacity-75"></i>
                <div>
                    <div class="fs-3 fw-bold lh-1">${students.size()}</div>
                    <div class="small opacity-75 mt-1">Total Students</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-md-4">
            <div class="stat-card sc-indigo">
                <i class="bi bi-book-fill fs-2 opacity-75"></i>
                <div>
                    <div class="fs-3 fw-bold lh-1">${subjects.size()}</div>
                    <div class="small opacity-75 mt-1">Total Subjects</div>
                </div>
            </div>
        </div>
        <div class="col-12 col-md-4">
            <div class="stat-card sc-teal">
                <i class="bi bi-clipboard-data-fill fs-2 opacity-75"></i>
                <div>
                    <div class="fs-3 fw-bold lh-1">${scores.size()}</div>
                    <div class="small opacity-75 mt-1">Score Records</div>
                </div>
            </div>
        </div>
    </div>

    <%-- Score Board --%>
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center flex-wrap gap-2">
            <h5 class="mb-0 text-primary fw-bold">
                <i class="bi bi-table me-2"></i>Score Board
            </h5>
            <div class="d-flex align-items-center gap-2 flex-wrap">
                <span class="badge badge-records rounded-pill">${scores.size()} records</span>
                <span class="badge grade-A rounded-pill px-3">A ≥ 8.0</span>
                <span class="badge grade-B rounded-pill px-3">B 6.0–7.9</span>
                <span class="badge grade-D rounded-pill px-3">D 4.0–5.9</span>
                <span class="badge grade-F rounded-pill px-3">F &lt; 4.0</span>
            </div>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead>
                        <tr>
                            <th class="ps-3">#</th>
                            <th>Student Code</th>
                            <th>Student Name</th>
                            <th>Subject Name</th>
                            <th class="text-center">Score 1</th>
                            <th class="text-center">Score 2</th>
                            <th class="text-center">Credit</th>
                            <th class="text-center">Grade Score</th>
                            <th class="text-center">Grade</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty scores}">
                                <tr>
                                    <td colspan="9" class="text-center text-muted py-5">
                                        <i class="bi bi-inbox fs-1 d-block mb-2 opacity-25"></i>
                                        No records yet — click <strong>+ Score</strong> to get started.
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="sc" items="${scores}">
                                    <tr>
                                        <td class="ps-3 text-muted small">${sc.studentScoreId}</td>
                                        <td><span class="badge bg-light text-dark border">${sc.student.studentCode}</span></td>
                                        <td class="fw-semibold">${sc.student.fullName}</td>
                                        <td class="text-muted">${sc.subject.subjectName}</td>
                                        <td class="text-center"><fmt:formatNumber value="${sc.score1}" pattern="0.0"/></td>
                                        <td class="text-center"><fmt:formatNumber value="${sc.score2}" pattern="0.0"/></td>
                                        <td class="text-center">
                                            <span class="badge badge-credit">${sc.subject.credit} cr</span>
                                        </td>
                                        <td class="text-center fw-bold text-dark">
                                            <fmt:formatNumber value="${sc.calculateGradeScore()}" pattern="0.00"/>
                                        </td>
                                        <td class="text-center">
                                            <span class="badge grade-${sc.grade} rounded-pill px-3 py-2">${sc.grade}</span>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

</div><%-- /container --%>

<%-- ══════ MODAL: ADD STUDENT ══════ --%>
<div class="modal fade" id="modalStudent" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content rounded-4 overflow-hidden">
            <form action="students" method="post">
                <div class="modal-header mh-student px-4 py-3">
                    <h5 class="modal-title fw-bold"><i class="bi bi-person-plus-fill me-2"></i>Add Student</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body px-4 py-3">
                    <div class="mb-3">
                        <label class="form-label fw-semibold small text-uppercase text-muted">Student Code <span class="text-danger">*</span></label>
                        <input type="text" name="studentCode" class="form-control form-control-lg" placeholder="e.g. SV001" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold small text-uppercase text-muted">Full Name <span class="text-danger">*</span></label>
                        <input type="text" name="fullName" class="form-control form-control-lg" placeholder="Nguyen Van A" required>
                    </div>
                    <div class="mb-1">
                        <label class="form-label fw-semibold small text-uppercase text-muted">Address</label>
                        <input type="text" name="address" class="form-control form-control-lg" placeholder="Ha Noi">
                    </div>
                </div>
                <div class="modal-footer px-4 border-top">
                    <button type="button" class="btn btn-light px-4" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary px-5 fw-semibold">
                        <i class="bi bi-plus-circle me-1"></i>Add
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<%-- ══════ MODAL: ADD SUBJECT ══════ --%>
<div class="modal fade" id="modalSubject" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content rounded-4 overflow-hidden">
            <form action="subjects" method="post">
                <div class="modal-header mh-subject px-4 py-3">
                    <h5 class="modal-title fw-bold"><i class="bi bi-book-fill me-2"></i>Add Subject</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body px-4 py-3">
                    <div class="mb-3">
                        <label class="form-label fw-semibold small text-uppercase text-muted">Subject Code <span class="text-danger">*</span></label>
                        <input type="text" name="subjectCode" class="form-control form-control-lg" placeholder="e.g. MATH101" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold small text-uppercase text-muted">Subject Name <span class="text-danger">*</span></label>
                        <input type="text" name="subjectName" class="form-control form-control-lg" placeholder="Mathematics" required>
                    </div>
                    <div class="mb-1">
                        <label class="form-label fw-semibold small text-uppercase text-muted">Credits <span class="text-danger">*</span></label>
                        <input type="number" name="credit" class="form-control form-control-lg" min="1" max="10" placeholder="3" required>
                    </div>
                </div>
                <div class="modal-footer px-4 border-top">
                    <button type="button" class="btn btn-light px-4" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn px-5 fw-semibold text-white" style="background:#7c3aed;">
                        <i class="bi bi-plus-circle me-1"></i>Add
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<%-- ══════ MODAL: ADD SCORE ══════ --%>
<div class="modal fade" id="modalScore" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content rounded-4 overflow-hidden">
            <form action="scores" method="post">
                <div class="modal-header mh-score px-4 py-3">
                    <h5 class="modal-title fw-bold"><i class="bi bi-clipboard-plus-fill me-2"></i>Add Score</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body px-4 py-3">
                    <div class="mb-3">
                        <label class="form-label fw-semibold small text-uppercase text-muted">Student <span class="text-danger">*</span></label>
                        <select name="studentId" class="form-select form-select-lg" required>
                            <option value="">— Select Student —</option>
                            <c:forEach var="s" items="${students}">
                                <option value="${s.studentId}">${s.studentCode} – ${s.fullName}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold small text-uppercase text-muted">Subject <span class="text-danger">*</span></label>
                        <select name="subjectId" class="form-select form-select-lg" required>
                            <option value="">— Select Subject —</option>
                            <c:forEach var="sub" items="${subjects}">
                                <option value="${sub.subjectId}">${sub.subjectCode} – ${sub.subjectName}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="row g-3 mb-2">
                        <div class="col-6">
                            <label class="form-label fw-semibold small text-uppercase text-muted">Score 1 <span class="text-danger">*</span></label>
                            <input type="number" name="score1" class="form-control form-control-lg"
                                   min="0" max="10" step="0.1" placeholder="0 – 10" required>
                        </div>
                        <div class="col-6">
                            <label class="form-label fw-semibold small text-uppercase text-muted">Score 2 <span class="text-danger">*</span></label>
                            <input type="number" name="score2" class="form-control form-control-lg"
                                   min="0" max="10" step="0.1" placeholder="0 – 10" required>
                        </div>
                    </div>
                    <div class="alert alert-info border-0 small py-2 mb-0 rounded-3">
                        <i class="bi bi-info-circle me-1"></i>
                        Grade Score = <strong>0.3 × Score1 + 0.7 × Score2</strong>
                    </div>
                </div>
                <div class="modal-footer px-4 border-top">
                    <button type="button" class="btn btn-light px-4" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn px-5 fw-semibold text-white" style="background:#0891b2;">
                        <i class="bi bi-plus-circle me-1"></i>Add
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<footer class="text-center py-3 mt-2">
    Student Information System &copy; 2026 — EAD Exam SET01
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

