# CI/CD Pipeline Metrics

This document tracks performance metrics over time to evaluate optimizations, specifically focusing on layer caching in the GitHub Actions workflow.

## Baseline Metrics (Without Caching)
| Metric                    | Initial State Data       |
| ------------------------- | ------------------------ |
| Average Build Time (API)  | ~ minutes          |
| Average Build Time (Web)  | ~ minutes          |
| Total Pipeline Time       | ~ minutes          |
| Successful Build Rate     | N/A                      |

## Current Metrics (With Image Registry Caching)
| Metric                    | Current State Data      | Improvement         |
| ------------------------- | ----------------------- | ------------------- |
| Average Build Time (API)  | ~ minutes         | %             |
| Average Build Time (Web)  | ~ minutes         | %             |
| Total Pipeline Time       | < 10 minutes            | %                   |
| Successful Build Rate     | N/A                     | N/A                 |

*Metrics will be populated based on workflow run data.*
