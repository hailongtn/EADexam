package com.example.eadexam.servlet;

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

@WebServlet(name = "SubjectServlet", urlPatterns = {"/subjects"})
public class SubjectServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/scores");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();

        String subjectCode = request.getParameter("subjectCode");
        String subjectName = request.getParameter("subjectName");
        String creditStr   = request.getParameter("credit");

        if (subjectCode == null || subjectCode.trim().isEmpty()
                || subjectName == null || subjectName.trim().isEmpty()
                || creditStr == null || creditStr.trim().isEmpty()) {
            session.setAttribute("error", "Vui lòng điền đầy đủ thông tin môn học!");
            response.sendRedirect(request.getContextPath() + "/scores");
            return;
        }

        EntityManager em = JPAUtil.getEntityManager();
        try {
            int credit = Integer.parseInt(creditStr);
            em.getTransaction().begin();
            Subject subject = new Subject(subjectCode.trim(), subjectName.trim(), credit);
            em.persist(subject);
            em.getTransaction().commit();
            session.setAttribute("success", "✔ Thêm môn học thành công: " + subjectName.trim());
        } catch (NumberFormatException e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            session.setAttribute("error", "Số tín chỉ không hợp lệ!");
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            session.setAttribute("error", "Lỗi: " + e.getMessage());
        } finally {
            em.close();
        }

        response.sendRedirect(request.getContextPath() + "/scores");
    }
}

