package com.mca.service;

import java.util.List;

import com.mca.entity.Event;

public interface EventService {

    Event createEvent(Event event);

    List<Event> getAllEvents();

}