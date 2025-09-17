package com.multi.dto;

import lombok.Data;
import java.sql.Timestamp;

@Data
public class BookDTO {
    private int id;
    private String title;
    private String author;
    private String publisher;
    private int price;
    private Timestamp createdAt;
}
