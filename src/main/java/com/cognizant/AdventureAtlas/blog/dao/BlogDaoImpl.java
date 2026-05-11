package com.cognizant.AdventureAtlas.blog.dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.cognizant.AdventureAtlas.blog.entity.Blog;

@Repository
public class BlogDaoImpl implements BlogDao {
	private JdbcTemplate jdbcTemplate;

	@Autowired
	public BlogDaoImpl(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	@Override
	public boolean insertBlog(Blog blog) {
		boolean status = false;
		String sql;
		int noOfRows;

		// The Blog object already has userId and userName set by the controller.
		// It also has imageUrl, which might be null if no image was uploaded.
		if (blog.getImageUrl() != null && !blog.getImageUrl().isEmpty()) {
			sql = "INSERT INTO blog (user_id, title, content, username, image_url) VALUES(?,?,?,?,?)";
			noOfRows = jdbcTemplate.update(sql,
					blog.getUserId(),
					blog.getTitle(),
					blog.getContent(),
					blog.getUserName(),
					blog.getImageUrl());
		} else {
			sql = "INSERT INTO blog (user_id, title, content, username) VALUES(?,?,?,?)";
			noOfRows = jdbcTemplate.update(sql,
					blog.getUserId(),
					blog.getTitle(),
					blog.getContent(),
					blog.getUserName());
		}

		if (noOfRows > 0) {
			status = true;
		}

		return status;
	}


	@Override
	public boolean insertIntoRequestBlog(Blog blog) {
		boolean status = false;
		String sql;
		int noOfRows;

		if (blog.getImageUrl() != null && !blog.getImageUrl().isEmpty()) {
			sql = "INSERT INTO blog_request (blog_id, user_id, title, content, image_url, created_at, updated_at, username) VALUES(?,?,?,?,?,?,?,?)";
			noOfRows = jdbcTemplate.update(sql,
					blog.getBlogId(),
					blog.getUserId(),
					blog.getTitle(),
					blog.getContent(),
					blog.getImageUrl(),
					blog.getCreatedAt(),
					blog.getUpdatedAt(),
					blog.getUserName());
		} else {
			sql = "INSERT INTO blog_request (blog_id, user_id, title, content, created_at, updated_at, username) VALUES(?,?,?,?,?,?,?)";
			noOfRows = jdbcTemplate.update(sql,
					blog.getBlogId(),
					blog.getUserId(),
					blog.getTitle(),
					blog.getContent(),
					blog.getCreatedAt(),
					blog.getUpdatedAt(),
					blog.getUserName());
		}

		if (noOfRows > 0) {
			status = true;
		}

		return status;
	}


	@Override
	public int getTotalBlogCount() {
		Integer count = jdbcTemplate.queryForObject("SELECT COUNT(*) FROM blog", Integer.class);
		return count != null ? count : 0;
	}

	@Override
	public List<Blog> selectAllBlogs(){
		String sql = "SELECT blog_id, user_id, title, content, image_url, created_at, updated_at, username FROM blog ORDER BY created_at DESC";

		List<Blog> blogList = jdbcTemplate.query(sql, getBlogRowMapper() );

		System.out.println("Blog list created of size: " + blogList.size());
		return blogList;
	}

	@Override
	public Blog selectRecentBlog(){
		String sql = "SELECT blog_id, user_id, title, content, image_url, created_at, updated_at, username FROM blog ORDER BY created_at DESC LIMIT 1";
		Blog createdBlog = null;

		createdBlog = jdbcTemplate.queryForObject(sql, getBlogRowMapper());

		return createdBlog;
	}

	@Override
	public boolean deleteBlogsByBlogId(List<Integer> blogIdsToDelete) {
		if (blogIdsToDelete == null || blogIdsToDelete.isEmpty()) {
			return true;
		}

		System.out.println("blog ids to be deleted: " + blogIdsToDelete);
		int[][] updateCounts = jdbcTemplate.batchUpdate("DELETE FROM blog WHERE blog_id=?", blogIdsToDelete, blogIdsToDelete.size(), (ps, blogId) -> ps.setInt(1, blogId));

		for (int count[] : updateCounts) {
			if (count.length <= 0) {
				return false;
			}
		}

		return true;
	}

	private RowMapper<Blog> getBlogRowMapper() {
		RowMapper<Blog> blogRowMapper = new RowMapper<Blog>() {
			@Override
			public Blog mapRow(ResultSet rs, int rowNum) throws SQLException {
				Blog blog = new Blog();
				blog.setBlogId(rs.getInt(1));
				blog.setUserId(rs.getInt(2));
				blog.setTitle(rs.getString(3));
				blog.setContent(rs.getString(4));
				blog.setImageUrl(rs.getString(5));
				blog.setCreatedAt(rs.getTimestamp(6));
				blog.setUpdatedAt(rs.getTimestamp(7));
				blog.setUserName(rs.getString(8));

				return blog;
			}
		};

		return blogRowMapper;
	}

}
