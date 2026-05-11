package com.cognizant.AdventureAtlas.user.entity;

public class User {
	private int userId;
	private String name;
	private String email;
	private String dob;
	private String password;
	
	public User() {
		
	}
	
	public User(int userId, String name, String email, String dob, String password) {
		this.userId = userId;
		this.name = name;
		this.email = email;
		this.dob = dob;
		this.password = password;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int id) {
		this.userId = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getDob() {
		return dob;
	}

	public void setDob(String dob) {
		this.dob = dob;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}
	
	
}
