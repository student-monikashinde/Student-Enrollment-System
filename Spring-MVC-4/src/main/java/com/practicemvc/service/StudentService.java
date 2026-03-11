package com.practicemvc.service;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.practicemvc.dto.StudentDto;
import com.practicemvc.entity.Student;
import com.practicemvc.repository.StudentRepository;

@Service
public class StudentService {

	@Autowired
	StudentRepository repository;

	public String saveStudent(Student student) {

		if (student.getCourse().equals("Full Stack Java") || student.getCourse().equals("Full Stack Python")) {
			student.setCourseDuration("6 Months");
		}

		else if (student.getCourse().equals("Core Java") || student.getCourse().equals("Core Python")
				|| student.getCourse().equals("React")) {

			student.setCourseDuration("1 Month");
		}

		else if (student.getCourse().equals("Spring Boot Microservices")) {
			student.setCourseDuration("3 Months");
		} else {
			student.setCourseDuration("2 Months");
		}

		StudentDto dto = new StudentDto();

		BeanUtils.copyProperties(student, dto);

		dto.setTimming(Arrays.toString(student.getTimming()));

		repository.save(student);
		return "Student saved Successfully.";
	}

	public List<StudentDto> getAll() {

		List<Student> students = repository.findAll();

		List<StudentDto> dtoStudent = new ArrayList<StudentDto>();

		for (Student student : students) {

			StudentDto dto = new StudentDto();

			BeanUtils.copyProperties(student, dto);

			dto.setTimming(Arrays.toString(student.getTimming()));

			dtoStudent.add(dto);
		}

		return dtoStudent;
	}
	
	
	public Student getStudenByid(int id) {
		Student student = null;
	Optional<Student> op = repository.findById(id);
	
	if(op.isPresent()) {
		 student = op.get();
	}
	return student;
	}
	
	
	public void deleteById(int id) {
		
		repository.deleteById(id);
	}
}
