package com.practicemvc.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.practicemvc.dto.StudentDto;
import com.practicemvc.entity.Student;
import com.practicemvc.service.StudentService;

@Controller
public class StudentController {

	@Autowired
	StudentService service;

	@GetMapping({ "/student-enrollment-form" })
	public String enrollmentForm(Model model) {

		Student s1 = new Student();
		model.addAttribute("student", s1);
		return "student-enrollment-form";
	}

	@GetMapping("/edit")
	public String editForm(@RequestParam int id, Model model) {

		Student student = service.getStudenByid(id);
		// Student s1 = new Student(); //Empty student
		model.addAttribute("student", student);
		return "edit-student";
	}

	@PostMapping("/update")
	public String updateStudent(Student student, Model model) {

		service.saveStudent(student);// Existing id = update
		model.addAttribute("msg", "Student Updated Successfully");
		List<StudentDto> students = service.getAll();
		model.addAttribute("students", students);
		return "students-list";
	}
	
	@GetMapping("/delete")
	public String delete(@RequestParam int id,Model model) {
		service.deleteById(id);
		List<StudentDto> students = service.getAll();
		model.addAttribute("students", students);
		return "students-list";
	}

	@GetMapping("/")
	public String homePage() {
		return "home";
	}

	@GetMapping("/students-list")
	public String getAllStudents(Model model) {

		List<StudentDto> students = service.getAll();
		model.addAttribute("students", students);
		return "students-list";
	}

	@PostMapping("/save")
	public String saveStudent(Student student, Model model) {

		String msg = service.saveStudent(student);
		model.addAttribute("msg", msg);
		return "student-enrollment-form";
	}
	
	@GetMapping("/about")
	public String aboutForm() {
		
		return "about";
	}
	
	@GetMapping("/contact")
	public String contactApp() {
		
		return "contact";
	}
}
