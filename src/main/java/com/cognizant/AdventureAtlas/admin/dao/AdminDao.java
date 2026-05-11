package com.cognizant.AdventureAtlas.admin.dao;

import java.util.List;

import com.cognizant.AdventureAtlas.blog.entity.Blog;
import com.cognizant.AdventureAtlas.user.entity.User;

public interface AdminDao {
	public List<User> selectAllUser();
	public boolean deleteUsersByUserId(List<Integer> userIdsToDelete);
	public boolean deleteBlogsByBlogIds(List<Integer> blogIdsToDelete);
	public List<Blog> selectBlogRequests();
	public boolean removeRecordFromBlogRequest(int blogId);
	public boolean deleteBlogByBlogId(int blogId);
}
