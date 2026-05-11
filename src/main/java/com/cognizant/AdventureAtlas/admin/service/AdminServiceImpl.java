package com.cognizant.AdventureAtlas.admin.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.cognizant.AdventureAtlas.admin.dao.AdminDao;
import com.cognizant.AdventureAtlas.blog.entity.Blog;
import com.cognizant.AdventureAtlas.user.entity.User;

@Service
public class AdminServiceImpl implements AdminService{
	private AdminDao adminDao;

	@Autowired
	public AdminServiceImpl(AdminDao adminDao) {
		this.adminDao = adminDao;
	}

	@Override
	public List<User> selectAllUser(){
		return adminDao.selectAllUser();
	}


	@Override
	public boolean deleteUsersByUserId(List<Integer> userIdsToDelete) {
		return adminDao.deleteUsersByUserId(userIdsToDelete);
	}

	@Override
	public boolean deleteBlogsByBlogIds(List<Integer> blogIdsToDelete) {
		return adminDao.deleteBlogsByBlogIds(blogIdsToDelete);
	}

	@Override
	public List<Blog> selectBlogRequests(){
		return adminDao.selectBlogRequests();
	}

	@Override
	public boolean removeRecordFromBlogRequest(int blogId) {
		return adminDao.removeRecordFromBlogRequest(blogId);
	}

	@Override
	public boolean deleteBlogByBlogId(int blogId) {
		return adminDao.deleteBlogByBlogId(blogId);
	}
}
