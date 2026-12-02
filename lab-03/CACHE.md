# Lab 3 cache measurements

## Cold and warm runs

| Metric | Cold run | Warm run |
|---|---:|---:|
| Total duration | 74 seconds | 64 seconds |
| Test job | 21 seconds | 23 seconds |
| Image job | 41 seconds | 26 seconds |
| Docker build | 20 seconds | 4 seconds |
| Docker build steps cached | 0% | 47% |

- Cold run URL: https://github.com/OlenaPopova05/catshop-labs/actions/runs/46954846167
- Warm run URL: https://github.com/OlenaPopova05/catshop-labs/actions/runs/46958275933

## Time saving

- Absolute saving: 10 seconds
- Percentage saving: 13.51%
- Docker build time reduction: 80%

## Analysis

The Docker layer cache provided the main performance improvement. The Docker build time decreased from 20 to 4 seconds, while the share of cached build steps reported by Docker increased from 0% to 47%.

The dependency cache is configured to store downloaded pip packages. However, the total test job duration did not decrease in the warm run.

Overall, the warm workflow run was 10 seconds faster than the cold run. The 80% reduction applies only to the Docker build; the full workflow improved by 13.51%.
