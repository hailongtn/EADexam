package com.example.eadexam.servlet;

import com.example.eadexam.entity.Student;
import com.example.eadexam.entity.StudentScore;
import com.example.eadexam.entity.Subject;
import com.example.eadexam.util.JPAUtil;
import jakarta.persistence.EntityManager;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "ScoreServlet", urlPatterns = {"/scores"})
public class ScoreServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Flash messages từ session (sau redirect)
        HttpSession session = request.getSession(false);
        if (session != null) {
            String msg = (String) session.getAttribute("success");
            if (msg != null) { request.setAttribute("success", msg); session.removeAttribute("success"); }
            msg = (String) session.getAttribute("error");
            if (msg != null) { request.setAttribute("error", msg); session.removeAttribute("error"); }
        }

        EntityManager em = JPAUtil.getEntityManager();
        try {
            // Danh sách tất cả điểm (JOIN FETCH để tránh LazyInitializationException)
            List<StudentScore> scores = em.createQuery(
                    "SELECT ss FROM StudentScore ss " +
                    "JOIN FETCH ss.student st " +
                    "JOIN FETCH ss.subject sub " +
                    "ORDER BY ss.studentScoreId", StudentScore.class)
                    .getResultList();

            List<Student> students = em.createQuery(
                    "SELECT s FROM Student s ORDER BY s.studentId", Student.class)
                    .getResultList();

            List<Subject> subjects = em.createQuery(
                    "SELECT sub FROM Subject sub ORDER BY sub.subjectId", Subject.class)
                    .getResultList();

            request.setAttribute("scores", scores);
            request.setAttribute("students", students);
            request.setAttribute("subjects", subjects);
            request.getRequestDispatcher("/index.jsp").forward(request, response);

        } finally {
            em.close();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();

        String studentIdStr = request.getParameter("studentId");
        String subjectIdStr = request.getParameter("subjectId");
        String score1Str    = request.getParameter("score1");
        String score2Str    = request.getParameter("score2");

        EntityManager em = JPAUtil.getEntityManager();
        try {
            Long studentId = Long.parseLong(studentIdStr);
            Long subjectId = Long.parseLong(subjectIdStr);
            double score1  = Double.parseDouble(score1Str);
            double score2  = Double.parseDouble(score2Str);

            if (score1 < 0 || score1 > 10 || score2 < 0 || score2 > 10) {
                session.setAttribute("error", "Điểm phải trong khoảng 0 - 10!");
                response.sendRedirect(request.getContextPath() + "/scores");
                return;
            }

            Student student = em.find(Student.class, studentId);
            Subject subject = em.find(Subject.class, subjectId);

            if (student == null || subject == null) {
                session.setAttribute("error", "Sinh viên hoặc Môn học không tồn tại!");
                response.sendRedirect(request.getContextPath() + "/scores");
                return;
            }

            em.getTransaction().begin();
            StudentScore scoreEntry = new StudentScore(student, subject, score1, score2);
            em.persist(scoreEntry);
            em.getTransaction().commit();
            session.setAttribute("success", "✔ Nhập điểm thành công! Grade: " + scoreEntry.getGrade());
        } catch (NumberFormatException e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            session.setAttribute("error", "Dữ liệu không hợp lệ!");
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            session.setAttribute("error", "Lỗi: " + e.getMessage());
        } finally {
            em.close();
        }

        response.sendRedirect(request.getContextPath() + "/scores");
    }
}

