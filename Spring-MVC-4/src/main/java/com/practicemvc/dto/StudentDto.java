package com.practicemvc.dto;

import jakarta.persistence.Column;
import lombok.Data;

@Data
public class StudentDto {
	
	private Integer id;

	private String name;

	private String email;

	private String qualification;

	private String gender;

	private String mobno;

	private String address;

	private String course;

	private String timming;

	private String courseDuration;
}
