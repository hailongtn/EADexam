package com.example.eadexam.entity;

import jakarta.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "student_score_t")
public class StudentScore implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "student_score_id")
    private Long studentScoreId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "student_id", nullable = false)
    private Student student;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "subject_id", nullable = false)
    private Subject subject;

    @Column(name = "score1", nullable = false)
    private Double score1;

    @Column(name = "score2", nullable = false)
    private Double score2;

    public StudentScore() {}

    public StudentScore(Student student, Subject subject, Double score1, Double score2) {
        this.student = student;
        this.subject = subject;
        this.score1 = score1;
        this.score2 = score2;
    }

    /**
     * Tính Grade Score = 0.3 * score1 + 0.7 * score2
     */
    public double calculateGradeScore() {
        return 0.3 * score1 + 0.7 * score2;
    }

    /**
     * Chuyển đổi điểm số sang Grade chữ:
     * A: 8.0 - 10
     * B: 6.0 - 7.9
     * D: 4.0 - 5.9
     * F: < 4.0
     */
    public String getGrade() {
        double gradeScore = calculateGradeScore();
        if (gradeScore >= 8.0) return "A";
        else if (gradeScore >= 6.0) return "B";
        else if (gradeScore >= 4.0) return "D";
        else return "F";
    }

    // Getters & Setters
    public Long getStudentScoreId() { return studentScoreId; }
    public void setStudentScoreId(Long studentScoreId) { this.studentScoreId = studentScoreId; }

    public Student getStudent() { return student; }
    public void setStudent(Student student) { this.student = student; }

    public Subject getSubject() { return subject; }
    public void setSubject(Subject subject) { this.subject = subject; }

    public Double getScore1() { return score1; }
    public void setScore1(Double score1) { this.score1 = score1; }

    public Double getScore2() { return score2; }
    public void setScore2(Double score2) { this.score2 = score2; }
}

