# REST API & JSON Parsing Summary

## 1. What is a REST API?

A **REST API** (Representational State Transfer Application Programming Interface) is a standardized way for two applications to communicate over the web using standard HTTP methods like `GET`, `POST`, `PUT`, and `DELETE`. Instead of loading a full webpage for a human to read, a REST API exposes structured data endpoints (URLs) that return lightweight data formats—most commonly **JSON**—so scripts and apps can fetch or update information programmatically.

---

## 2. HTTP Status Codes Observed

- **`200 OK`:** Indicates that the HTTP request succeeded and the server returned the requested resource (for example, fetching `https://api.github.com/users/kartiksingh0003` or `https://jsonplaceholder.typicode.com/posts` returned valid JSON data).
- **`404 Not Found`:** Indicates that the server is reachable, but the requested endpoint or resource does not exist (for example, requesting an invalid GitHub username or misspelled URL path).

---

## 3. Explaining the `jq` Filter

Command used in **Task B2**:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

Breakdown of each part:

- **`{ ... }` (Object Construction):** Tells `jq` to build and output a brand-new JSON object containing only the specific fields we choose instead of printing the entire API payload.
- **`name:.name`:** Creates a key `"name"` in the output object and fills it with the value of the `.name` field from the GitHub API JSON.
- **`repos:.public_repos`:** Renames the API field `.public_repos` to a shorter key `"repos"` in our filtered output.
- **`followers:.followers`:** Extracts the `.followers` count from the response under the key `"followers"`.
- **`joined:.created_at`:** Renames `.created_at` (the account creation timestamp) to `"joined"` for readability.

*(In **Task B3**, `cat API/sample_posts.json | jq length` uses `jq`'s built-in `length` filter to count the total number of post objects inside the returned JSON array—`100` posts for JSONPlaceholder.)*
