package com.cognizant.AdventureAtlas.blog.service;

import java.util.List;

import com.cognizant.AdventureAtlas.blog.entity.Blog;

public interface BlogService {
	public boolean insertBlog(Blog blog);
	public boolean insertIntoRequestBlog(Blog blog);
	public int getTotalBlogCount();
	public List<Blog> selectAllBlogs();
	public Blog selectRecentBlog();
	public boolean deleteBlogsByBlogId(List<Integer> blogIdsToDelete);
}
