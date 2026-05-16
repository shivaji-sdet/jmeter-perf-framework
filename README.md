# JMeter Performance Testing Framework

## Overview
A reusable, modular JMeter performance testing framework targeting DemoBlaze e-commerce application (https://www.demoblaze.com). Supports multiple test types — Smoke, Load, Stress, Spike, and Soak — with environment-based configuration, CSV parameterization, and automated HTML report generation.

## Tech Stack
- **Tool:** Apache JMeter 5.6.3
- **Runtime:** Java JDK 24
- **Target App:** DemoBlaze (www.demoblaze.com)
- **API Server:** api.demoblaze.com
- **Report:** JMeter HTML Dashboard
- **OS:** Windows 10/11

## Framework Structure

```
jmeter-perf-framework/
├── test-plans/                    # JMeter .jmx test plans
│   ├── smoke-test.jmx            # Quick sanity — 2 users, 1 min
│   ├── load-test.jmx             # Normal traffic — 50 users, 10 min
│   ├── stress-test.jmx           # Breaking point — 200 users, ramp
│   ├── spike-test.jmx            # Sudden burst — 500 users
│   └── soak-test.jmx             # Endurance — 20 users, 1 hour
├── test-data/                     # CSV files for parameterization
│   ├── products.csv              # Product IDs for browsing
│   └── users.csv                 # Login credentials
├── config/                        # Environment-specific properties
│   ├── dev.properties
│   ├── staging.properties
│   └── prod.properties
├── scripts/                       # One-click execution scripts
│   ├── run-smoke.bat
│   ├── run-load.bat
│   ├── run-stress.bat
│   └── run-all.bat
├── reports/                       # Auto-generated HTML reports
├── docs/                          # Documentation
│   ├── test-strategy.md
│   └── metrics-guide.md
└── README.md
```

## Test Types

| Test Type | Users | Ramp-Up | Duration | Purpose |
|-----------|-------|---------|----------|---------|
| Smoke | 2 | 5 sec | 1 min | Quick sanity — does it work? |
| Load | 50 | 30 sec | 10 min | Can the system handle expected traffic? |
| Stress | 200 | 60 sec | 15 min | Where does the system break? |
| Spike | 500 | 5 sec | 5 min | Can the system handle sudden burst? |
| Soak | 20 | 10 sec | 60 min | Memory leaks or degradation over time? |

## User Journey (Transaction Flow)

Each test simulates a realistic e-commerce user journey:

1. **Homepage** — `GET /` → Load the storefront
2. **View Product** — `GET /prod.html?idp_=${productId}` → Browse a product (parameterized)
3. **Get Product Details** — `POST /api/productdetail` → Fetch product data from API
4. **Add to Cart** — `POST /api/addtocart` → Add item to shopping cart
5. **View Cart** — `GET /cart.html` → Open cart page
6. **Login** — `POST /api/login` → Authenticate user

Think time (2 seconds Constant Timer) is added between each step to simulate real user behavior.

## Assertions & SLAs

| Metric | Threshold | Assertion Type |
|--------|-----------|----------------|
| Response Code | 200 | Response Assertion |
| Page Load Time | < 2000ms | Duration Assertion |
| API Response Time | < 1000ms | Duration Assertion |
| Error Rate | < 1% | Monitored in Report |
| 95th Percentile | < 3000ms | Monitored in Report |

## How to Run

### Prerequisites
- Java JDK 8+ installed (`java -version` to verify)
- Apache JMeter 5.6.3 extracted to `D:\Performance\apache-jmeter-5.6.3`

### Using Run Scripts (Recommended)
```bash
# Run smoke test
scripts\run-smoke.bat

# Run load test
scripts\run-load.bat

# Run stress test
scripts\run-stress.bat

# Run all tests
scripts\run-all.bat
```

### Manual CLI Command
```bash
D:\Performance\apache-jmeter-5.6.3\bin\jmeter -n -t test-plans\load-test.jmx -l reports\results.jtl -e -o reports\html-report
```

### CLI Flags
| Flag | Meaning |
|------|---------|
| `-n` | Non-GUI mode (headless) |
| `-t` | Path to test plan (.jmx) |
| `-l` | Save results to log file (.jtl) |
| `-e` | Generate HTML report after test |
| `-o` | Output folder for HTML report |

### Using Environment Properties
```bash
jmeter -n -t test-plans\load-test.jmx -q config\staging.properties -l reports\results.jtl -e -o reports\html-report
```

## Key Metrics to Monitor

| Metric | Description | Acceptable |
|--------|-------------|------------|
| Average Response Time | Mean time for all requests | < 1 second |
| 90th Percentile | 90% of requests faster than this | < 2 seconds |
| 95th Percentile | 95% of requests faster than this | < 3 seconds |
| Throughput | Requests per second | Higher is better |
| Error Rate | % of failed requests | < 1% |
| APDEX Score | User satisfaction (0-1) | > 0.75 |

## Reports

After each test run, an HTML dashboard is generated in the `reports/` folder. Open `reports/html-report/index.html` in a browser to view:
- APDEX Score
- Request Summary (Pass/Fail pie chart)
- Statistics table with percentiles
- Response Time over Time graph
- Throughput graph
- Error breakdown

## Author
Shivaji N Lanje — QA Automation Engineer
- LinkedIn: https://www.linkedin.com/in/shivaji-lanje
- GitHub: github.com/shivaji-sdet
