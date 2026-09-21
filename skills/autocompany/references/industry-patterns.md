# Industry Automation Patterns

Common automation opportunities by industry vertical. Use as starting reference ONLY for areas the user explicitly asks about. NEVER use this to expand scope.

## How to Use This File

1. Identify user's industry from discovery phase
2. Find matching vertical below
3. Use ONLY the patterns that match user's stated scope
4. WebSearch for current tools, pricing, and case studies (this file provides patterns, not product recommendations)
5. Cross-reference with user's actual workflow before recommending

## IT / Software Companies

### Development & DevOps (only if user mentions dev workflows)
| Process | Common Automation | Typical Tools | FAIR Baseline |
|---------|------------------|---------------|---------------|
| CI/CD pipelines | Build, test, deploy automation | GitHub Actions, GitLab CI, Jenkins | F:9 A:9 I:8 R:8 |
| Code review | Automated linting, security scanning | SonarQube, Snyk, CodeClimate | F:8 A:7 I:7 R:9 |
| Incident response | Alert routing, runbook automation | PagerDuty, Opsgenie, Rootly | F:6 A:7 I:9 R:6 |
| Infrastructure | IaC provisioning, scaling | Terraform, Pulumi, CDK | F:7 A:8 I:8 R:7 |
| Testing | Automated test suites, regression | Playwright, Cypress, pytest | F:9 A:8 I:7 R:8 |

### IT Operations (only if user mentions IT ops)
| Process | Common Automation | Typical Tools | FAIR Baseline |
|---------|------------------|---------------|---------------|
| Ticket routing | Auto-classify, assign, escalate | Jira Automation, Zendesk, ServiceNow | F:9 A:8 I:7 R:8 |
| User provisioning | Account creation, access control | Okta, JumpCloud, custom scripts | F:7 A:8 I:6 R:7 |
| Monitoring | Alert aggregation, anomaly detection | Datadog, Grafana, New Relic | F:10 A:8 I:8 R:7 |
| Backup & recovery | Scheduled backups, verification | Veeam, AWS Backup, Restic | F:10 A:9 I:9 R:6 |

## Medical Waste / Healthcare Logistics

### Manifest & Compliance (only if user mentions compliance/manifests)
| Process | Common Automation | Typical Tools | FAIR Baseline |
|---------|------------------|---------------|---------------|
| Waste manifest tracking | Auto-generate DOT manifests, track chain of custody | Envi, Waste Logics, custom ERP | F:9 A:7 I:9 R:5 |
| Compliance reporting | Auto-compile EPA/state reports from manifest data | RegScan, custom dashboards | F:4 A:6 I:9 R:5 |
| Certificate tracking | Alert on expiring permits, licenses, training certs | custom DB + alerting | F:3 A:8 I:7 R:8 |
| Weight/volume logging | IoT scale integration, auto-log | custom hardware + API | F:10 A:7 I:6 R:7 |

### Route & Pickup Operations (only if user mentions logistics/routes)
| Process | Common Automation | Typical Tools | FAIR Baseline |
|---------|------------------|---------------|---------------|
| Route optimization | Dynamic routing based on pickups, traffic, capacity | Route4Me, OptimoRoute, Google OR | F:9 A:7 I:8 R:6 |
| Pickup scheduling | Auto-schedule based on fill rates, contracts | custom + calendar API | F:8 A:7 I:7 R:7 |
| Driver dispatch | Auto-assign based on location, capacity, certs | Samsara, Fleetio | F:8 A:7 I:7 R:6 |
| Customer notifications | Auto-notify pickup ETA, confirmation, delays | Twilio, SendGrid + custom | F:9 A:9 I:6 R:9 |

## Manufacturing / Industrial

### Production (only if user mentions production/manufacturing)
| Process | Common Automation | Typical Tools | FAIR Baseline |
|---------|------------------|---------------|---------------|
| Quality inspection | CV-based defect detection, SPC charting | Cognex, custom ML, Minitab | F:10 A:6 I:9 R:5 |
| Inventory management | Auto-reorder, demand forecasting | NetSuite, SAP, Fishbowl | F:8 A:7 I:8 R:6 |
| Maintenance scheduling | Predictive maintenance from sensor data | Fiix, UpKeep, custom IoT | F:7 A:6 I:8 R:6 |
| Production reporting | Auto-generate shift reports from machine data | custom dashboards, Power BI | F:10 A:8 I:6 R:8 |

## Professional Services / Consulting

### Client Operations (only if user mentions client work)
| Process | Common Automation | Typical Tools | FAIR Baseline |
|---------|------------------|---------------|---------------|
| Time tracking | Auto-capture from calendar, project tools | Harvest, Toggl, Clockify | F:10 A:7 I:6 R:8 |
| Invoice generation | Auto-generate from time entries, contracts | QuickBooks, FreshBooks, Xero | F:8 A:8 I:7 R:7 |
| Proposal generation | Template-based with dynamic data | PandaDoc, Proposify, custom | F:6 A:6 I:7 R:7 |
| Contract management | Auto-track renewals, signatures, terms | DocuSign CLM, Ironclad | F:5 A:7 I:7 R:6 |

### Back Office (only if user mentions admin/back office)
| Process | Common Automation | Typical Tools | FAIR Baseline |
|---------|------------------|---------------|---------------|
| Expense reporting | Receipt OCR, auto-categorize, approval flow | Expensify, Brex, Ramp | F:8 A:8 I:5 R:8 |
| Payroll processing | Auto-calculate, tax withholding, direct deposit | Gusto, Rippling, ADP | F:4 A:8 I:7 R:5 |
| Document filing | Auto-classify, tag, route documents | Google Drive + Zapier, M-Files | F:8 A:7 I:5 R:8 |
| Meeting scheduling | Calendar coordination, auto-propose times | Calendly, Reclaim, Cal.com | F:9 A:9 I:4 R:9 |

## E-commerce / Retail

### Order Operations (only if user mentions orders/fulfillment)
| Process | Common Automation | Typical Tools | FAIR Baseline |
|---------|------------------|---------------|---------------|
| Order processing | Auto-route, validate, fulfill | Shopify Flow, ShipStation | F:10 A:8 I:8 R:6 |
| Inventory sync | Multi-channel stock sync | Cin7, Sellbrite, custom API | F:10 A:7 I:8 R:5 |
| Returns processing | Auto-authorize, label generation, restocking | Returnly, Loop, AfterShip | F:7 A:7 I:6 R:7 |
| Price monitoring | Competitor price tracking, dynamic pricing | Prisync, Competera | F:10 A:8 I:7 R:6 |

### Customer Service (only if user mentions support/CS)
| Process | Common Automation | Typical Tools | FAIR Baseline |
|---------|------------------|---------------|---------------|
| Ticket classification | Auto-tag, prioritize, route | Intercom, Zendesk AI, Freshdesk | F:9 A:8 I:7 R:7 |
| FAQ/chatbot | First-line automated responses | Intercom Fin, Zendesk AI, custom | F:9 A:7 I:7 R:7 |
| Review management | Auto-respond, flag negatives, aggregate | Yotpo, Trustpilot API | F:8 A:6 I:5 R:7 |

## Construction / Field Services

### Field Operations (only if user mentions field/site work)
| Process | Common Automation | Typical Tools | FAIR Baseline |
|---------|------------------|---------------|---------------|
| Work order management | Auto-create, assign, track completion | ServiceTitan, Jobber, Housecall Pro | F:9 A:7 I:7 R:7 |
| Inspection reporting | Mobile forms, photo capture, auto-report | iAuditor, GoCanvas | F:8 A:7 I:6 R:8 |
| Equipment tracking | GPS, usage logging, maintenance alerts | Hilti ON!Track, GoCodes | F:8 A:7 I:6 R:7 |
| Safety compliance | Auto-track certifications, incident logging | SafetyCulture, 1Life | F:6 A:7 I:8 R:5 |

## Cross-Industry Patterns

These apply to ANY company but ONLY recommend if user explicitly asks about the relevant area.

| Area | Pattern | When to Recommend |
|------|---------|-------------------|
| Email/Communication | Auto-sort, template responses, follow-up sequences | User mentions email overload |
| Data Entry | OCR, form parsing, spreadsheet automation | User mentions manual data entry |
| Reporting | Auto-generate dashboards, scheduled reports | User mentions reporting burden |
| Approvals | Workflow routing, conditional auto-approve | User mentions approval bottlenecks |
| File Management | Auto-organize, naming conventions, archival | User mentions document chaos |
| Notifications | Event-triggered alerts across channels | User mentions missed updates |

## FAIR Score Interpretation

| Score Range | Priority | Action |
|-------------|----------|--------|
| 8.0-10.0 | Critical | Automate immediately, high ROI |
| 6.0-7.9 | High | Strong candidate, plan implementation |
| 4.0-5.9 | Medium | Worth exploring, needs cost-benefit analysis |
| 2.0-3.9 | Low | Consider only if budget allows |
| 0.0-1.9 | Skip | Not worth automating |

## Important Notes

- All tool names and FAIR baselines are starting points. Always WebSearch for current pricing, alternatives, and reviews before recommending.
- FAIR baselines assume typical company size. Adjust for user's actual scale.
- Never recommend a tool without verifying it still exists and checking recent reviews.
- Industry patterns evolve fast. Cross-reference with current research before presenting as recommendation.
