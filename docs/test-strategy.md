# Performance Test Strategy — DemoBlaze E-Commerce

## 1. Objective
Validate that the DemoBlaze e-commerce application can handle expected and peak user loads while maintaining acceptable response times, throughput, and error rates.

## 2. Scope

### In Scope
- Homepage load performance
- Product browsing and detail pages
- Product Details API response times
- Add to Cart API performance
- Cart page load time
- Login API authentication performance
- End-to-end user journey under load

### Out of Scope
- Payment gateway performance (third-party)
- Database-level performance tuning
- Network infrastructure testing
- CDN performance

## 3. Test Environment
- **Application URL:** https://www.demoblaze.com
- **API Server:** https://api.demoblaze.com
- **Test Tool:** Apache JMeter 5.6.3
- **Test Machine:** Windows 10/11, 8GB+ RAM, Java JDK 24
- **Network:** Broadband internet connection

## 4. Performance Acceptance Criteria

| Metric | Target | Critical |
|--------|--------|----------|
| Average Response Time | < 1 sec | > 3 sec |
| 95th Percentile | < 2 sec | > 5 sec |
| Error Rate | < 1% | > 5% |
| Throughput | > 10 req/sec | < 2 req/sec |
| APDEX Score | > 0.75 | < 0.50 |

## 5. Test Types & Execution Plan

### 5.1 Smoke Test
- **Purpose:** Verify test scripts work correctly
- **Users:** 2
- **Duration:** 1 minute
- **When:** Before every test cycle

### 5.2 Load Test
- **Purpose:** Validate performance under expected traffic
- **Users:** 50 (ramp-up over 30 seconds)
- **Duration:** 10 minutes
- **When:** Every sprint / release

### 5.3 Stress Test
- **Purpose:** Find the system's breaking point
- **Users:** 200 (ramp-up over 60 seconds)
- **Duration:** 15 minutes
- **When:** Before major releases

### 5.4 Spike Test
- **Purpose:** Validate system recovery from sudden traffic burst
- **Users:** 500 (ramp-up over 5 seconds)
- **Duration:** 5 minutes
- **When:** Before sale events / marketing campaigns

### 5.5 Soak Test
- **Purpose:** Detect memory leaks and performance degradation
- **Users:** 20 (constant)
- **Duration:** 60 minutes
- **When:** Monthly / before major releases

## 6. Test Data Strategy
- Product IDs: Parameterized via CSV (products.csv) — 9 products
- User credentials: Parameterized via CSV (users.csv) — 5 users
- Data recycled when all rows are consumed (Recycle on EOF = True)

## 7. Monitoring
- JMeter HTML Dashboard for test results
- Response time trends over test duration
- Throughput graphs
- Error rate analysis
- APDEX score tracking

## 8. Defect Classification

| Severity | Criteria |
|----------|----------|
| Critical | System crash, > 10% error rate, response time > 10 sec |
| High | Response time > 5 sec, error rate > 5%, throughput drop > 50% |
| Medium | Response time > 3 sec, error rate > 1%, inconsistent performance |
| Low | Response time > 2 sec under normal load, minor throughput fluctuations |

## 9. Reporting
After each test execution:
1. HTML Dashboard report generated automatically
2. Key metrics captured: Avg/90th/95th/99th percentile response times, throughput, error rate
3. APDEX score calculated
4. Error breakdown by type and endpoint
5. Comparison with previous test run (manual)

## 10. Risks & Mitigations

| Risk | Mitigation |
|------|------------|
| DemoBlaze rate limiting | Use realistic think times (2 sec), limit concurrent users |
| Network variance affecting results | Run tests from consistent network, multiple iterations |
| Test data exhaustion | Recycle CSV data, create sufficient test records |
| JMeter memory issues under heavy load | Run in CLI mode, increase JVM heap size |
