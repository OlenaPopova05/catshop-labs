# Lab 6 queries

After the deploy, I checked that VictoriaMetrics was getting metrics from all
four copies. It collected 40 samples from copy 0 and 62 from copy 1 in each
environment. From the browser side, `/health` returned 200 and the metrics
routes returned 403.

Then I sent 60 requests to `/cats` in integration and 12 in prod over about a
minute. All 72 returned 200.

## Did either environment return server errors?

```promql
sum by (env) (
  rate(app_errors_total{student="OlenaPopova05"}[5m])
)
```

Both integration and prod showed **0 server errors per second** for the five-minute window.

## What was the p95 request time?

```promql
histogram_quantile(
  0.95,
  sum by (env, le) (
    rate(app_request_seconds_bucket{student="OlenaPopova05"}[5m])
  )
)
```

I got **198.5 ms** for integration and **205.6 ms** for prod. Both estimates
are in the same 100–250 ms bucket. With a bucket that wide, about 7 ms is too
small a difference to tell whether prod was actually slower.

## Which environment got more requests to `/cats`?

```promql
sum by (env) (
  rate(app_requests_total{student="OlenaPopova05", route="/cats"}[5m])
)
```

Integration showed **0.850 requests/s**, and prod showed **0.183 requests/s**.
I expected a higher rate in integration because I sent more requests there.
