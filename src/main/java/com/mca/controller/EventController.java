package com.mca.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.mca.entity.Event;
import com.mca.service.EventService;

@Controller
public class EventController {

    @Autowired
    private EventService eventService;

    // Open Create Event Page
    @GetMapping("/createEvent")
    public String createEventPage() {
        return "create-event";
    }

    // Save Event
    @PostMapping("/createEvent")
    public String createEvent(Event event, Model model) {

        eventService.createEvent(event);

        model.addAttribute("msg", "Event Created Successfully");

        return "admin-dashboard";
    }

    // Display All Events
    @GetMapping("/events")
    public String getAllEvents(Model model) {

        List<Event> events = eventService.getAllEvents();

        model.addAttribute("events", events);

        return "event-list";
    }
    
    @GetMapping("/admin-dashboard")
    public String adminDashboard() {
        return "admin-dashboard";
    }

}