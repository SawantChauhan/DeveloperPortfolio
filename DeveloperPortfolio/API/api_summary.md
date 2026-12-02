cat <<'EOF' > API/api_summary.md
# API Interaction Summary

## What is a REST API?
A REST API (Representational State Transfer Application Programming Interface) allows clients and servers to communicate over HTTP using standard methods such as `GET` and `POST`. It is stateless and exchanges structured data, typically in JSON format.

## HTTP Status Codes Observed
- **200 (OK):** The request succeeded and returned the expected JSON payload.
- **404 (Not Found):** The requested endpoint or resource URL does not exist.

## `jq` Filter Breakdown
Filter used:
```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'