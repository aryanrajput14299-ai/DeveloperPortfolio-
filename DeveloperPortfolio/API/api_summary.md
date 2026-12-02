# REST API Summary & `jq` Analysis

**Student:** Aryan Rajput (Roll No: 2601010074)  
**Endpoints Tested:**
- `https://api.github.com/users/aryanrajput14299-ai` → saved to [`API/github_profile.json`](github_profile.json)
- `https://jsonplaceholder.typicode.com/posts` → saved to [`API/sample_posts.json`](sample_posts.json)

---

## 1. What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) is a web-based interface that allows client applications to communicate with a server using standard HTTP methods such as `GET`, `POST`, `PUT`, and `DELETE`. Each resource is addressed through a unique URL endpoint, and the server typically returns structured data in JSON format. This stateless design makes it easy for scripts, terminal tools like `curl`, and web applications to exchange data across different platforms.

---

## 2. HTTP Status Codes Observed

| Status Code | Meaning | Explanation |
| :--- | :--- | :--- |
| **`200` (`200 OK`)** | Request Succeeded | The server found the requested resource (such as `/users/aryanrajput14299-ai` or `/posts`) and returned the JSON payload in the response body. |
| **`404` (`404 Not Found`)** | Resource Not Found | The requested URL endpoint or user profile does not exist on the server (for example, requesting a misspelled endpoint or nonexistent GitHub username). |

---

## 3. `jq` Filter Breakdown

To extract four specific fields from `API/github_profile.json`, the following `jq` command was used:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

### How Each Part Works

| Component | Role |
| :--- | :--- |
| `{ ... }` | **Object constructor:** Creates a new, clean JSON object containing only the selected fields instead of printing the entire GitHub API payload. |
| `name:.name` | Extracts the `.name` field from the root JSON object and keeps its key named `name`. |
| `repos:.public_repos` | Reads the `.public_repos` count from the GitHub response and renames the output key to `repos`. |
| `followers:.followers` | Extracts the `.followers` integer value and outputs it under the `followers` key. |
| `joined:.created_at` | Reads the `.created_at` ISO-8601 timestamp string and maps it to a more readable `joined` key. |

Additionally, running `cat API/sample_posts.json | jq length` applies the built-in `length` filter to the top-level JSON array in `sample_posts.json`, returning the total number of post objects (`100`).
