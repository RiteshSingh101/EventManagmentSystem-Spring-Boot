package com.mca.repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.mca.entity.Booking;

public interface BookingRepository extends JpaRepository<Booking, Integer> {

    List<Booking> findByUser_Id(Integer userId);

    List<Booking> findByEvent_Id(Integer eventId);
    
    Booking findByUser_IdAndEvent_Id(Integer userId, Integer eventId);

}


