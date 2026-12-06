
# Algohire QA Engineer Assessment

**Candidate:** Srinadh Dakuri  
**Role:** QA Engineer  
**Project:** Shady Meadows B&B  
**Application URL:** https://automationintesting.online/  
**GitHub Repository:** https://github.com/SRINADH-MAX11/Algohire-QA-Assessment-

---

## 1. Project Overview

This repository contains my QA Engineer assessment work for the Shady Meadows B&B web application.

The objective of this assessment was to evaluate application functionality, user experience, API behavior, and database integrity through structured testing activities.

The assessment covers:

- Exploratory testing
- Test case design and documentation
- API testing using Postman
- SQL database auditing
- Defect identification and reporting
- Risk-based test strategy
- Testing evidence and recommendations

## 2. Repository Structure

```text
Algohire-QA-Assessment/
│
├── api/
│   └── Postman API collection (JSON)
│
├── evidence/
│   └── Screenshots and testing evidence
│
├── report/
│   ├── report.pdf
│   └── exploratory-session-1.txt
│
├── sql/
│   └── queries.sql
│
├── test  cases/
│   └── test_cases.xlsx
│
└── README.md
```

## 3. Testing Activities

The following testing activities were performed:

1. Explored room listings, room details, booking workflows, contact forms, and admin functionality.
2. Designed and documented 35 test cases.
3. Identified 8 automation candidates.
4. Created and executed a Postman collection containing 21 API requests.
5. Tested authentication and the booking lifecycle.
6. Prepared SQL queries to audit booking, room, guest, and payment data.
7. Identified and documented 8 defects.
8. Prepared a risk-based test strategy and recommendations.

## 4. Tools and Technologies

| Tool | Purpose |
|---|---|
| Postman | API testing and request validation |
| SQL | Database auditing and data validation |
| Microsoft Excel | Test case design and documentation |
| Google Chrome | Exploratory and UI testing |
| Browser Developer Tools | Network and console inspection |
| Microsoft Word | Assessment report preparation |
| GitHub | Version control and project documentation |

## 5. Test Case Coverage

A total of 35 test cases were prepared.

| Category | Test Cases |
|---|---:|
| UI | 4 |
| UX | 5 |
| Functional | 18 |
| Integration | 5 |
| Non-functional | 3 |
| **Total** | **35** |

Additional coverage:

- UI testing layer: 30 cases
- API testing layer: 5 cases
- Automation candidates: 8

## 6. API Testing

API testing was performed using Postman.

The collection contains 21 requests covering:

- Authentication token generation
- Booking creation
- Booking retrieval
- Booking updates
- Partial booking updates
- Booking deletion
- Verification after deletion

A booking ID and authentication token were stored using collection variables to support dependent requests.

Observed responses included HTTP 200 for retrieval and updates, HTTP 201 for deletion, and HTTP 404 when retrieving a deleted booking.

## 7. SQL Database Auditing

SQL queries were prepared to examine:

- Confirmed booking counts and booking values per room
- Guests with multiple bookings
- Room availability for a specified date range
- Number of nights booked per room during March 2026

The audit identified data-quality concerns, including:

- Invalid booking dates
- Duplicate room numbers
- Missing room and guest references
- Overlapping confirmed bookings
- Missing and zero room prices
- Duplicate payment records
- Payment amount inconsistencies
- Invalid guest information

The SQL queries and supporting evidence are available in the `sql/` and `evidence/` folders.

## 8. Bug Reports and Key Findings

Eight issues were documented based on API testing and database auditing.

Key findings included:

1. Invalid booking date validation concerns.
2. Same-day booking validation requiring confirmation.
3. Zero-price booking validation requiring confirmation.
4. Overlapping confirmed bookings.
5. Bookings referencing nonexistent rooms.
6. Bookings referencing nonexistent guests.
7. Duplicate room numbers.
8. Missing room prices.

Detailed observations, expected behavior, impact, and evidence are documented in the assessment report.

## 9. Test Strategy

The test strategy focuses on high-risk application functionality.

Priority areas include:

- Booking creation and validation
- Room availability and pricing
- API authentication and authorization
- Database referential integrity
- Contact form validation
- Admin functionality

The strategy also covers the test pyramid, smoke testing, regression testing, test data management, testing metrics, and improvement recommendations.

## 10. Assessment Deliverables

| Deliverable | Location |
|---|---|
| Final assessment report | `report/report.pdf` |
| Exploratory testing notes | `report/` |
| Postman API collection | `api/` |
| SQL audit queries | `sql/queries.sql` |
| Test cases spreadsheet | `test  cases/test_cases.xlsx` |
| Screenshots and evidence | `evidence/` |
| Project documentation | `README.md` |
| Video walkthrough | Google Drive link below |

## 11. Video Walkthrough

**Candidate:** Srinadh Dakuri

**Algohire QA Engineer Assessment – Project Demonstration**

[▶ Watch My Assessment Walkthrough](https://drive.google.com/file/d/106JUJckNFztMCD5ysDNBMhfq3NsKQzrD/view?usp=sharing)

The video demonstrates the GitHub repository, test case documentation, Postman API collection, SQL queries, and assessment report.

## 12. AI Usage Declaration

I used ChatGPT to help organize test ideas, improve bug report wording, and structure the test strategy. I executed the tests and reviewed the results myself.

## 13. Conclusion

This assessment provided practical experience in software quality assurance through exploratory testing, test case design, API validation, SQL auditing, and defect documentation.

It demonstrates my understanding of identifying application risks, validating system behavior, investigating data-quality issues, and documenting findings in a structured manner.

**Prepared by:** Srinadh Dakuri  
**GitHub:** https://github.com/SRINADH-MAX11/Algohire-QA-Assessment-
