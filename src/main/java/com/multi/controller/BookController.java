package com.multi.controller;

import com.multi.dto.BookDTO;
import com.multi.service.BookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
//@RequestMapping("/book") ... 이 부분은 세부화 하기 위해서 존재하는 기능
public class BookController {
    @Autowired
    private BookService service;

    // 1. 도서 목록 + 페이징 + 검색
    @GetMapping("/list")
    public String bookList(Model model,
                           @RequestParam(defaultValue="1") int page,
                           @RequestParam(required = false) String searchType,
                           @RequestParam(required = false) String keyword) {
        int pageSize = 10;
        List<BookDTO> list = service.getBooks(searchType, keyword, page, pageSize);
        int total = service.getBookCount(searchType, keyword);
        model.addAttribute("bookList", list);
        model.addAttribute("page", page);
        model.addAttribute("totalPages", (total + pageSize - 1) / pageSize);
        model.addAttribute("searchType", searchType);
        model.addAttribute("keyword", keyword);
        return "list";
    }

    // 2. 도서 등록 폼
    @GetMapping("/insert")
    public String insertForm() {
        return "insert";
    }

    // 3. 도서 등록 처리
    @PostMapping("/insert")
    public String insertBook(BookDTO book) {
        service.insertBook(book);
        return "redirect:/book/list";
    }

    // 4. 도서 상세보기
    @GetMapping("/detail/{id}")
    public String detailBook(@PathVariable int id, Model model) {
        BookDTO book = service.getBookById(id);
        if (book == null) {
            return "redirect:/book/list";
        }
        model.addAttribute("book", book);
        return "detail";
    }

    // 5. 도서 수정 폼
    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable int id, Model model) {
        BookDTO book = service.getBookById(id);
        if (book == null) {
            return "redirect:/book/list";
        }
        model.addAttribute("book", book);
        return "edit";
    }

    // 6. 도서 수정 처리
    @PostMapping("/edit/{id}")
    public String editBook(@PathVariable int id, BookDTO book) {
        book.setId(id);
        service.updateBook(book);
        return "redirect:/book/detail/" + id;
    }

    // 7. 도서 삭제
    @GetMapping("/delete/{id}")
    public String deleteBook(@PathVariable int id) {
        service.deleteBook(id);
        return "redirect:/book/list";
    }
}
