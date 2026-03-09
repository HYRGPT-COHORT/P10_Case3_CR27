package com.deloitte.exception;

public class InvalidRouteException extends RuntimeException {

    private String source;

    public InvalidRouteException(String message, String source) {
        super(message);
        this.source = source;
    }

    public String getSource() {
        return source;
    }
}