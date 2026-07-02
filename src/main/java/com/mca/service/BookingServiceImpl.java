package com.mca.service;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mca.entity.Booking;
import com.mca.entity.Event;
import com.mca.entity.User;
import com.mca.repo.BookingRepository;
import com.mca.repo.EventRepository;
import com.mca.repo.UserRepository;



@Service
public class BookingServiceImpl implements BookingService {

    @Autowired
    private BookingRepository bookingRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private EventRepository eventRepository;

    @Override
    public Booking bookEvent(Integer userId, Integer eventId) {

        User user = userRepository.findById(userId).orElse(null);
        Event event = eventRepository.findById(eventId).orElse(null);

        if (user == null || event == null) {
            return null;
        }

        // Check if already booked
        Booking existingBooking =
                bookingRepository.findByUser_IdAndEvent_Id(userId, eventId);

        if (existingBooking != null) {
            return null;   // Already booked
        }

        Booking booking = new Booking();

        booking.setUser(user);
        booking.setEvent(event);
        booking.setBookingDate(LocalDate.now());

        return bookingRepository.save(booking);
    }

    @Override
    public List<User> getUsersByEvent(Integer eventId) {

        List<Booking> bookings = bookingRepository.findByEvent_Id(eventId);

        List<User> users = new ArrayList<>();

        for (Booking booking : bookings) {
            users.add(booking.getUser());
        }

        return users;
    }

}