package com.bubbletea.kitchen;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

/** Tests of the time to wait: 2 minutes for each WAITING ticket, 30 minutes at most. */
class EtaTest {

    @Test
    void noWaitingTicketIsNoWait() {
        assertEquals(0, Kitchen.etaMinutes(0));
    }

    @Test
    void threeWaitingTicketsAreSixMinutes() {
        assertEquals(6, Kitchen.etaMinutes(3));
    }

    @Test
    void sixteenWaitingTicketsAreThirtyMinutes() {
        assertEquals(30, Kitchen.etaMinutes(16));
    }

    @Test
    void twentyWaitingTicketsAreStillThirtyMinutes() {
        assertEquals(30, Kitchen.etaMinutes(20));
    }
}