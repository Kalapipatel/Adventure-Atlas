package com.cognizant.AdventureAtlas.blog.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.cognizant.AdventureAtlas.blog.dao.BlogDao;
import com.cognizant.AdventureAtlas.blog.entity.Blog;

@Service
public class BlogServiceImpl implements BlogService {
	private BlogDao blogDao;

	@Autowired
	public BlogServiceImpl(BlogDao blogDao) {
		this.blogDao = blogDao;
	}

	@Override
	public boolean insertBlog(Blog blog){
		return blogDao.insertBlog(blog);
	}

	@Override
	public boolean insertIntoRequestBlog(Blog blog) {
		return blogDao.insertIntoRequestBlog(blog);
	}

	@Override
	public int getTotalBlogCount() {
		return blogDao.getTotalBlogCount();
	}

	@Override
	public List<Blog> selectAllBlogs(){
		return blogDao.selectAllBlogs();
	}

	@Override
	public Blog selectRecentBlog() {
		return blogDao.selectRecentBlog();
	}

	@Override
	public boolean deleteBlogsByBlogId(List<Integer> blogIdsToDelete) {
		return blogDao.deleteBlogsByBlogId(blogIdsToDelete);
	}
}
