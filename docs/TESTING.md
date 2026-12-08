# Verification plan

These are proposed tests, not completed test results. Use disposable local accounts and data.

| Test | Expected result |
|---|---|
| Register and log in as member | Valid account and session |
| Wrong password | HTTP 401 |
| Browse products | Catalog loads |
| Add item and confirm order | Correct quantity, total and confirmed status |
| Cancel pending order | Cancelled status |
| Member requests admin API | HTTP 403 |
| Request another user's order | HTTP 404 |
| Invalid product price | HTTP 400 |
| Non-image upload as admin | HTTP 400 |
| Repeated login requests | HTTP 429 after configured limit |
| Restart containers | Data persists |

Record date, environment, actual result and pass/fail for each test. Existing screenshots demonstrate screens, not comprehensive functional or security verification.
