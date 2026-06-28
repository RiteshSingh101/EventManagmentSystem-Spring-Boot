package com.mca.service;

import com.mca.entity.User;

public interface UserService {

    User register(User user);

    User login(String email, String password);

}