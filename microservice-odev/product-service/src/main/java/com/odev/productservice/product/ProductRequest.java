package com.odev.productservice.product;

import java.math.BigDecimal;

public record ProductRequest(
        String name,
        BigDecimal price,
        Integer stock
) {
}
