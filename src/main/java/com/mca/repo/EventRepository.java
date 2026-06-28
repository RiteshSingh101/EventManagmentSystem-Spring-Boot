package com.mca.repo;

import org.springframework.data.jpa.repository.JpaRepository;

import com.mca.entity.Event;

public interface EventRepository extends JpaRepository<Event, Integer>{

}
