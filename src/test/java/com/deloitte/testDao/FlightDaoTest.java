package com.deloitte.testDao;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.List;

import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import com.deloitte.config.TestConfig;
import com.deloitte.dao.FlightDao;
import com.deloitte.model.Flight;

class FlightDaoTest {
	static ApplicationContext context;
    static FlightDao flightDao;

    @BeforeAll
    static void setUp() {

        context = new AnnotationConfigApplicationContext(TestConfig.class);

        flightDao = context.getBean(FlightDao.class);
    }

    @Test
    void testExistsByFlightNumber() {

        boolean exists = flightDao.existsByFlightNumber("AI101");

        assertTrue(exists, "Flight number should exist in database");
    }

    @Test
    void testSearchFlights() {

        List<Flight> flights =
                flightDao.searchFlights("Chennai", "Delhi");

        assertNotNull(flights, "Flight list should not be null");
    }

    @Test
    void testGetAllFlights() {

        List<Flight> flights = flightDao.getAllFlights();

        assertNotNull(flights, "Should return list of flights");
    }


}
