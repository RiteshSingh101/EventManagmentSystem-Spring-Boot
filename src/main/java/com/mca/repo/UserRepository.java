package com.mca.repo;

import org.springframework.data.jpa.repository.JpaRepository;

import com.mca.entity.User;

public interface UserRepository extends JpaRepository<User, Integer> {
	User findByEmail(String email);
	boolean existsByEmail(String email);
}

