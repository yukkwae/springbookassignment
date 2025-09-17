package com.multi.mapper;

import com.multi.dto.BookDTO;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface BookMapper {
    List<BookDTO> selectBooks(@Param("searchType") String searchType, @Param("keyword") String keyword, @Param("offset") int offset, @Param("limit") int limit);
    int countBooks(@Param("searchType") String searchType, @Param("keyword") String keyword);
    BookDTO selectBookById(int id);
    void insertBook(BookDTO book);
    void updateBook(BookDTO book);
    void deleteBook(int id);
}
