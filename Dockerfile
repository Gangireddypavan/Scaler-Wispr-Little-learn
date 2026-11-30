# Serves the Little Learners website (one static HTML file) on port 3000.
FROM python:3.12-alpine
WORKDIR /app
COPY index.html .
EXPOSE 3000
CMD ["python", "-m", "http.server", "3000", "--bind", "0.0.0.0"]
