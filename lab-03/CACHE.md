# Lab 3 cache measurements

## Cold and warm runs

| Metric | Cold run | Warm run | Second warm run |
|---|---:|---:|---:|
| Total duration | 74 seconds | 64 seconds | 57 seconds |
| Test job | 21 seconds | 23 seconds | 19 seconds |
| Image job | 41 seconds | 26 seconds | 22 seconds |
| Docker build | 20 seconds | 4 seconds | 5 seconds |
| Docker build steps cached | 0% | 47% | 47% |

- Cold run URL: https://github.com/OlenaPopova05/catshop-labs/actions/runs/46954846167
- Warm run URL: https://github.com/OlenaPopova05/catshop-labs/actions/runs/46958275933
- Second warm run URL: https://github.com/OlenaPopova05/catshop-labs/actions/runs/46960477961

## Time saving

- Absolute saving (first warm run): 10 seconds
- Percentage saving (first warm run): 13.51%
- Absolute saving (second warm run): 17 seconds
- Percentage saving (second warm run): 22.97%
- Docker build time reduction (first warm run): 80%
- Docker build time reduction (second warm run): 75%

## Analysis

The Docker layer cache provided the main performance improvement. Docker build time decreased from 20 seconds cold to 4 and 5 seconds in the warm runs. Docker reported 47% cached build steps in both warm runs, compared with 0% cold.

The dependency cache is configured to store downloaded pip packages. However, the total test job duration did not decrease in the first warm run.

Overall, the first warm workflow run was 10 seconds faster than the cold run. The second warm run was 17 seconds faster, reaching a 22.97% full-workflow saving. The 80% and 75% reductions apply only to the Docker builds.
