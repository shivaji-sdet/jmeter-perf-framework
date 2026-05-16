# Performance Metrics Guide

## Key Metrics Explained

### 1. Response Time
The total time from when a request is sent to when the complete response is received.

- **Average:** Mean of all response times — gives a general idea but can be misleading if there are outliers
- **Median (50th percentile):** The middle value — 50% of requests are faster, 50% are slower
- **90th Percentile (p90):** 90% of requests completed within this time — the standard reporting metric
- **95th Percentile (p95):** 95% of requests completed within this time — used for SLA definitions
- **99th Percentile (p99):** 99% of requests completed within this time — catches the worst cases
- **Min:** Fastest response — best case scenario
- **Max:** Slowest response — worst case scenario

**Why percentiles matter more than averages:**
Average can hide problems. If 99 requests take 100ms and 1 request takes 10,000ms, the average is 199ms which looks fine. But the 99th percentile (10,000ms) reveals the problem.

### 2. Throughput
Number of requests the server processes per unit of time (requests/second or transactions/second).

- Higher throughput = server can handle more traffic
- Throughput should stay stable or increase as users ramp up
- If throughput plateaus or drops while users increase = bottleneck found

### 3. Error Rate
Percentage of requests that failed out of total requests.

- **0-1%:** Acceptable for most applications
- **1-5%:** Warning — needs investigation
- **>5%:** Critical — system is struggling

Common error types:
- **HTTP 4xx:** Client errors (404 Not Found, 401 Unauthorized)
- **HTTP 5xx:** Server errors (500 Internal Server Error, 503 Service Unavailable)
- **Connection timeout:** Server didn't respond in time
- **Socket exception:** Connection was dropped

### 4. APDEX Score (Application Performance Index)
A standardized measure of user satisfaction based on response time.

- **1.0:** Perfect — all users satisfied
- **0.75-1.0:** Good
- **0.50-0.75:** Fair — some users frustrated
- **0.25-0.50:** Poor
- **0.0-0.25:** Unacceptable

Calculated using:
- **Satisfied:** Response time <= T (Toleration threshold, default 500ms)
- **Tolerating:** Response time between T and F (Frustration threshold, default 1500ms)
- **Frustrated:** Response time > F

Formula: APDEX = (Satisfied + Tolerating/2) / Total Samples

### 5. Standard Deviation
Measures how much response times vary from the average.

- **Low Std Dev:** Consistent performance — good
- **High Std Dev:** Unpredictable response times — bad user experience

### 6. Latency vs Connect Time vs Load Time
- **Connect Time:** Time to establish TCP connection with server
- **Latency:** Time from request sent to first byte received (TTFB)
- **Load Time:** Total time including receiving full response body

## How to Read the JMeter HTML Dashboard

### Dashboard Section
- **APDEX table:** Shows satisfaction score per endpoint
- **Requests Summary pie chart:** Quick pass/fail ratio

### Statistics Table
- Most important columns: Average, 90th pct, 95th pct, Error %, Throughput
- Compare endpoints to find the slowest ones

### Charts Section (left sidebar)
- **Response Times Over Time:** Look for upward trends (degradation)
- **Active Threads Over Time:** Verify ramp-up pattern is correct
- **Throughput:** Should be stable or increasing
- **Response Time vs Threads:** Shows if adding users increases response time (it shouldn't under normal load)

## Benchmarking Guidelines

| Application Type | Acceptable Response Time |
|-----------------|-------------------------|
| Static pages | < 500ms |
| Dynamic pages | < 1 second |
| REST API calls | < 500ms |
| Database queries | < 200ms |
| File uploads | < 3 seconds |
| Report generation | < 5 seconds |
| Authentication | < 1 second |
