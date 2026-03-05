package com.example.eadexam.servlet;

import com.example.eadexam.entity.Student;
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

@WebServlet(name = "StudentServlet", urlPatterns = {"/students"})
public class StudentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect về trang chủ duy nhất
        response.sendRedirect(request.getContextPath() + "/scores");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();

        String studentCode = request.getParameter("studentCode");
        String fullName    = request.getParameter("fullName");
        String address     = request.getParameter("address");

        if (studentCode == null || studentCode.trim().isEmpty()
                || fullName == null || fullName.trim().isEmpty()) {
            session.setAttribute("error", "Student Code và Full Name không được để trống!");
            response.sendRedirect(request.getContextPath() + "/scores");
            return;
        }

        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Student student = new Student(studentCode.trim(), fullName.trim(),
                    address != null ? address.trim() : "");
            em.persist(student);
            em.getTransaction().commit();
            session.setAttribute("success", "✔ Thêm sinh viên thành công: " + fullName.trim());
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            session.setAttribute("error", "Lỗi: " + e.getMessage());
        } finally {
            em.close();
        }

        response.sendRedirect(request.getContextPath() + "/scores");
    }
}



