package com.mca.service;

import java.util.List;

import com.mca.entity.Booking;
import com.mca.entity.User;

public interface BookingService {

    Booking bookEvent(Integer userId, Integer eventId);

    List<User> getUsersByEvent(Integer eventId);

}