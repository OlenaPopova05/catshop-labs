# Lab 5 promotion

- Image digest shared by both environments: `sha256:4d6aa204f71a929d010d9d29b838a7031bc6cf214ba021c24d8cb4e95ae0f746`
- Integration deployment: [integration](https://grizik.tech/OlenaPopova05/integration/)
- Production deployment: [prod](https://grizik.tech/OlenaPopova05/prod/)
- GitHub Actions run: [Lab 5 deployment](https://github.com/OlenaPopova05/catshop-labs/actions/runs/49885217555)
- Implementation: [PR #5](https://github.com/OlenaPopova05/catshop-labs/pull/5)
- Digest resolution: The [`resolve` job](https://github.com/OlenaPopova05/catshop-labs/blob/7281d33ac9b1ccd6f59a789b34447a2806c85750/.github/workflows/lab-05.yml#L67-L76) uses the build digest to create and verify an immutable image reference in the `Verify and export the immutable GHCR reference` step. Both deployment jobs use the same `image_ref` output, so they deploy the same image.
