
# Robot Framework Samples

A collection of Robot Framework test suites covering web UI and REST API testing scenarios —
built using SeleniumLibrary and RequestsLibrary.

## 📁 Repository Structure

robot-framework-samples/
├── tests/
│   ├── web_tests.robot
│   └── api_tests.robot
├── resources/
│   └── common.robot
├── results/
│   └── .gitkeep
└── README.md

## 🛠️ Tech Stack
- Python 3.x
- Robot Framework
- SeleniumLibrary
- RequestsLibrary

## ✅ Test Scenarios Covered
- Web UI login and navigation testing
- REST API validation using RequestsLibrary
- Reusable keywords and resource files
- Test setup and teardown handling

## ▶️ How to Run
```bash
pip install robotframework robotframework-seleniumlibrary robotframework-requests
robot tests/web_tests.robot
robot tests/api_tests.robot

📊 Reports

Robot Framework auto-generates:
- log.html — detailed test execution log
- report.html — test summary report
- output.xml — machine-readable results

👤 Author

Mallesh H R – Technical Lead, Infra & Automation Testing
📧 malleshmattie@gmail.com
🔗 LinkedIn

---
