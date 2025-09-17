<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${book.title} - 도서 관리 시스템</title>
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
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header bg-info text-white">
                    <h4 class="mb-0">📖 도서 상세 정보</h4>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${empty book}">
                            <div class="alert alert-warning text-center">
                                <i class="fas fa-exclamation-triangle"></i><br>
                                요청하신 도서를 찾을 수 없습니다.
                            </div>
                        </c:when>
                        <c:otherwise>
                            <table class="table table-borderless">
                                <tr>
                                    <th style="width: 120px;" class="text-muted">도서 번호</th>
                                    <td><span class="badge bg-primary">${book.id}</span></td>
                                </tr>
                                <tr>
                                    <th class="text-muted">제목</th>
                                    <td><h5 class="mb-0">${book.title}</h5></td>
                                </tr>
                                <tr>
                                    <th class="text-muted">저자</th>
                                    <td>${book.author}</td>
                                </tr>
                                <tr>
                                    <th class="text-muted">출판사</th>
                                    <td>
                                        <c:choose>
                                            <c:when test="${empty book.publisher}">
                                                <span class="text-muted">정보 없음</span>
                                            </c:when>
                                            <c:otherwise>
                                                ${book.publisher}
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                                <tr>
                                    <th class="text-muted">가격</th>
                                    <td>
                                        <c:choose>
                                            <c:when test="${book.price > 0}">
                                                <strong class="text-success">
                                                    <fmt:formatNumber value="${book.price}" type="number" />원
                                                </strong>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">가격 정보 없음</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                                <tr>
                                    <th class="text-muted">등록일</th>
                                    <td><fmt:formatDate value="${book.createdAt}" pattern="yyyy년 MM월 dd일 HH:mm"/></td>
                                </tr>
                            </table>

                            <hr>

                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="/book/list" class="btn btn-secondary me-md-2">목록으로</a>
                                <a href="/book/edit/${book.id}" class="btn btn-warning me-md-2">수정</a>
                                <button onclick="deleteBook(${book.id})" class="btn btn-danger">삭제</button>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function deleteBook(id) {
        if(confirm('이 도서를 삭제하시겠습니까?\n삭제된 데이터는 복구할 수 없습니다.')) {
            location.href = '/book/delete/' + id;
        }
    }
</script>
</body>
</html>
