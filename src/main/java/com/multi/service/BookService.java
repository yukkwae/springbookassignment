package com.multi.service;

import com.multi.dto.BookDTO;
import com.multi.mapper.BookMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class BookService {

    @Autowired
    private BookMapper mapper;

    public List<BookDTO> getBooks(String searchType, String keyword, int page, int pageSize) {
        int offset = (page - 1) * pageSize;
        return mapper.selectBooks(searchType, keyword, offset, pageSize);
    }

    public int getBookCount(String searchType, String keyword) {
        return mapper.countBooks(searchType, keyword);
    }

    public BookDTO getBookById(int id) {
        return mapper.selectBookById(id);
    }

    public void insertBook(BookDTO book) {
        mapper.insertBook(book);
    }

    public void updateBook(BookDTO book) {
        mapper.updateBook(book);
    }

    public void deleteBook(int id) {
        mapper.deleteBook(id);
    }
}
