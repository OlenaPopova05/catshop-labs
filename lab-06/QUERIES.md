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

In the initial run, I got **198.5 ms** for integration and **205.6 ms** for
prod. Both estimates were in the same 100–250 ms bucket. With a bucket that
wide, about 7 ms is too small a difference to tell whether prod was actually
slower.

### Retest with smaller buckets

Both p95 estimates from the first run were between 100 and 250 ms, so I split
that range by adding boundaries at 125, 150, 175, 200, and 225 ms. After
deploying, I checked that VictoriaMetrics showed the new boundaries on all
four copies.

I sent 60 requests to `/cats` in each environment at roughly one request per
second. All 120 returned HTTP 200. Over the five-minute test window, the query
above estimated p95 across all routes at **123.34 ms** in integration and
**119.10 ms** in prod. Both estimates were in the 100–125 ms bucket.

I checked the `/cats` bucket counts directly with
`sum by (env, le) (app_request_seconds_bucket{student="OlenaPopova05", route="/cats"})`.
Just before the test, the query showed no `/cats` samples. After the test,
it showed 60 requests in each environment. In both environments, 56
finished within 5 ms and at least 57 finished within 10 ms. The 57th of 60
requests gives the p95, so it was in the **5–10 ms** bucket in both cases.

With a `/cats` filter, the five-minute `rate()` query still estimated p95
above 100 ms. The bucket counts showed that all 60 requests in each
environment finished within 100 ms, so I used those counts for the test
result. Both environments had p95 in the same bucket, so I can't tell which
was faster from this test.

## Which environment got more requests to `/cats`?

```promql
sum by (env) (
  rate(app_requests_total{student="OlenaPopova05", route="/cats"}[5m])
)
```

Integration showed **0.850 requests/s**, and prod showed **0.183 requests/s**.
I expected a higher rate in integration because I sent more requests there.
