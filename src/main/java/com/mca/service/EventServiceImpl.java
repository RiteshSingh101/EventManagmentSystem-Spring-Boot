package com.mca.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mca.entity.Event;
import com.mca.repo.EventRepository;

@Service
public class EventServiceImpl implements EventService {

    @Autowired
    private EventRepository eventRepository;

    @Override
    public Event createEvent(Event event) {

        return eventRepository.save(event);
    }

    @Override
    public List<Event> getAllEvents() {

        return eventRepository.findAll();
        
    }
    
    

}