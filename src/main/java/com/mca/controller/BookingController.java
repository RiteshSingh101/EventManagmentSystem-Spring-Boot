package com.mca.controller;

import java.util.List;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.mca.entity.Booking;
import com.mca.entity.User;
import com.mca.service.BookingService;

@Controller
public class BookingController {

    @Autowired
    private BookingService bookingService;

    // User books an event
    @PostMapping("/book")
    public String bookEvent(@RequestParam Integer userId,
                            @RequestParam Integer eventId,
                            RedirectAttributes redirectAttributes) {

        Booking booking = bookingService.bookEvent(userId, eventId);

        if (booking == null) {
            redirectAttributes.addFlashAttribute("msg",
                    "You have already booked this event.");
        } else {
            redirectAttributes.addFlashAttribute("msg",
                    "Event booked successfully.");
        }

        return "redirect:/events";
    }
    // Admin views users registered for an event
    @GetMapping("/registeredUsers")
    public String registeredUsers(@RequestParam Integer eventId,
                                  Model model) {

        List<User> users = bookingService.getUsersByEvent(eventId);

        model.addAttribute("users", users);

        return "registered-users";
    }

}