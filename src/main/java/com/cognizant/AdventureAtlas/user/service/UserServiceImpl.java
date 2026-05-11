package com.cognizant.AdventureAtlas.user.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.cognizant.AdventureAtlas.user.dao.UserDao;
import com.cognizant.AdventureAtlas.user.entity.User;

@Service
public class UserServiceImpl implements UserService{
	private UserDao userDao;
	
	@Autowired
	public UserServiceImpl(UserDao userDao) {
		this.userDao = userDao;
	}
	
	@Override
	public boolean signUpUser(User user) {
		return userDao.insertUser(user);
	}
	
	@Override
	public boolean signInUser(User user) {
		return userDao.validateUser(user);
	}
	
	@Override
	public boolean updateName(String userName, int userId){
		return userDao.updateName(userName , userId);
	}
	
	@Override
	public boolean updateEmail(String userEmail, int userId){
		return userDao.updateEmail(userEmail , userId);
	}
	
	@Override
	public boolean updatePassword(int userId, String newPassword) {
		return userDao.updatePassword(userId, newPassword);
	}
	
}
