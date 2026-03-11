package com.practicemvc.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.practicemvc.entity.Student;

public interface StudentRepository extends JpaRepository<Student, Integer>{

}
