#!/bin/bash


codes=(200 201 400 401 403 404 500 501 502 503)
methods=(GET POST PUT PATCH DELETE)
agents=(
  "Mozilla/5.0 (X11; Linux x86_64)"
  "Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/90.0"
  "Opera/9.80 (Windows NT 6.0) Presto/2.12"
  "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) Safari/605.1.15"
  "Mozilla/4.0 (compatible; MSIE 8.0; Windows NT 6.0)"
  "Mozilla/5.0 (Windows NT 10.0) Edge/18.19041"
)

proto=("HTTP/1.1")
url=("/google.com" "/edu.21-school.ru" "/ya.ru" "/apple.com")
#200 - OK (успешный запрос)
#201 - Created (ресурс создан)
#400 - Bad Request (неверный синтаксис запроса)
#401 - Unauthorized (требуется аутентификация)
#403 - Forbidden (доступ запрещен)
#404 - Not Found (ресурс не найден)
#500 - Internal Server Error (внутренняя ошибка сервера)
#501 - Not Implemented (метод не поддерживается)
#502 - Bad Gateway (ошибка шлюза)
#503 - Service Unavailable (сервис недоступен)
