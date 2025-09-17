<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>도서 수정 - 도서 관리 시스템</title>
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
                <div class="card-header bg-warning text-dark">
                    <h4 class="mb-0">📝 도서 정보 수정</h4>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${empty book}">
                            <div class="alert alert-warning text-center">
                                <i class="fas fa-exclamation-triangle"></i><br>
                                수정할 도서를 찾을 수 없습니다.
                            </div>
                            <div class="text-center">
                                <a href="/book/list" class="btn btn-secondary">목록으로 돌아가기</a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <form method="post" action="/book/edit/${book.id}" onsubmit="return validateForm()">
                                <div class="mb-3">
                                    <label for="id" class="form-label">도서 번호</label>
                                    <input type="text" class="form-control" id="id" value="${book.id}" readonly>
                                </div>

                                <div class="mb-3">
                                    <label for="title" class="form-label">제목 <span class="text-danger">*</span></label>
                                    <input type="text" class="form-control" id="title" name="title" value="${book.title}" required>
                                    <div class="invalid-feedback">제목을 입력해주세요.</div>
                                </div>

                                <div class="mb-3">
                                    <label for="author" class="form-label">저자 <span class="text-danger">*</span></label>
                                    <input type="text" class="form-control" id="author" name="author" value="${book.author}" required>
                                    <div class="invalid-feedback">저자를 입력해주세요.</div>
                                </div>

                                <div class="mb-3">
                                    <label for="publisher" class="form-label">출판사</label>
                                    <input type="text" class="form-control" id="publisher" name="publisher" value="${book.publisher}">
                                </div>

                                <div class="mb-3">
                                    <label for="price" class="form-label">가격</label>
                                    <div class="input-group">
                                        <input type="number" class="form-control" id="price" name="price" value="${book.price}" min="0" step="100">
                                        <span class="input-group-text">원</span>
                                    </div>
                                </div>

                                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                    <a href="/book/detail/${book.id}" class="btn btn-secondary me-md-2">취소</a>
                                    <a href="/book/list" class="btn btn-outline-secondary me-md-2">목록으로</a>
                                    <button type="submit" class="btn btn-warning">수정 완료</button>
                                </div>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function validateForm() {
        const title = document.getElementById('title').value.trim();
        const author = document.getElementById('author').value.trim();

        if(!title) {
            alert('제목을 입력해주세요.');
            document.getElementById('title').focus();
            return false;
        }

        if(!author) {
            alert('저자를 입력해주세요.');
            document.getElementById('author').focus();
            return false;
        }

        if(confirm('도서 정보를 수정하시겠습니까?')) {
            return true;
        }

        return false;
    }
</script>
</body>
</html>
