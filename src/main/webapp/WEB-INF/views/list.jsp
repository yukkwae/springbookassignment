<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>도서 관리 시스템</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<!-- 네비게이션 바 -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="/book/list">📚 도서 관리 시스템</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="/book/list">도서 목록</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/book/insert">도서 등록</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <h2 class="mb-4">📖 도서 목록</h2>

    <!-- 검색 폼 -->
    <div class="row mb-3">
        <div class="col-md-6">
            <form class="d-flex" method="get" action="/book/list">
                <select name="searchType" class="form-select me-2" style="width: 120px;">
                    <option value="title" <c:if test="${param.searchType eq 'title'}">selected</c:if>>제목</option>
                    <option value="author" <c:if test="${param.searchType eq 'author'}">selected</c:if>>저자</option>
                    <option value="publisher" <c:if test="${param.searchType eq 'publisher'}">selected</c:if>>출판사</option>
                </select>
                <input type="text" name="keyword" class="form-control me-2" placeholder="검색어를 입력하세요" value="${param.keyword}">
                <button type="submit" class="btn btn-outline-primary">검색</button>
            </form>
        </div>
        <div class="col-md-6 text-end">
            <a href="/book/insert" class="btn btn-success">📝 새 도서 등록</a>
        </div>
    </div>

    <!-- 도서 목록 테이블 -->
    <table class="table table-hover table-striped">
        <thead class="table-dark">
        <tr>
            <th style="width: 80px;">번호</th>
            <th>제목</th>
            <th style="width: 150px;">저자</th>
            <th style="width: 150px;">출판사</th>
            <th style="width: 100px;">가격</th>
            <th style="width: 120px;">등록일</th>
            <th style="width: 100px;">관리</th>
        </tr>
        </thead>
        <tbody>
        <c:choose>
            <c:when test="${empty bookList}">
                <tr>
                    <td colspan="7" class="text-center py-4">
                        <i class="fas fa-book"></i><br>
                        등록된 도서가 없습니다.
                    </td>
                </tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="book" items="${bookList}" varStatus="status">
                    <tr onclick="location.href='/book/detail/${book.id}'" style="cursor:pointer;">
                        <td>${book.id}</td>
                        <td class="fw-bold">${book.title}</td>
                        <td>${book.author}</td>
                        <td>${book.publisher}</td>
                        <td><fmt:formatNumber value="${book.price}" type="number" />원</td>
                        <td><fmt:formatDate value="${book.createdAt}" pattern="yyyy-MM-dd"/></td>
                        <td onclick="event.stopPropagation();">
                            <a href="/book/edit/${book.id}" class="btn btn-sm btn-outline-primary">수정</a>
                            <button onclick="deleteBook(${book.id})" class="btn btn-sm btn-outline-danger">삭제</button>
                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>

    <!-- 페이징 -->
    <c:if test="${totalPages > 1}">
        <nav aria-label="페이지 네비게이션">
            <ul class="pagination justify-content-center">
                <c:if test="${currentPage > 1}">
                    <li class="page-item">
                        <a class="page-link" href="?page=${currentPage-1}&searchType=${param.searchType}&keyword=${param.keyword}">이전</a>
                    </li>
                </c:if>

                <c:forEach begin="1" end="${totalPages}" var="i">
                    <li class="page-item <c:if test='${i == currentPage}'>active</c:if>">
                        <a class="page-link" href="?page=${i}&searchType=${param.searchType}&keyword=${param.keyword}">${i}</a>
                    </li>
                </c:forEach>

                <c:if test="${currentPage < totalPages}">
                    <li class="page-item">
                        <a class="page-link" href="?page=${currentPage+1}&searchType=${param.searchType}&keyword=${param.keyword}">다음</a>
                    </li>
                </c:if>
            </ul>
        </nav>
    </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function deleteBook(id) {
        if(confirm('이 도서를 삭제하시겠습니까?')) {
            location.href = '/book/delete/' + id;
        }
    }
</script>
</body>
</html>
