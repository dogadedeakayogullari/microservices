package com.odev.productservice.common;

import java.time.Instant;

public record ErrorResponse(
        String message,
        Instant timestamp
) {
}
