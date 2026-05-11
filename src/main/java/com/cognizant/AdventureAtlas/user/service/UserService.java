package com.cognizant.AdventureAtlas.user.service;

import com.cognizant.AdventureAtlas.user.entity.User;

public interface UserService {
	public boolean signUpUser(User user);
	
	public boolean signInUser(User user);
	
	public boolean updateName(String userName, int userId);
	public boolean updateEmail(String userEmail, int userId);
	public boolean updatePassword(int userId, String newPassword);
	
}
