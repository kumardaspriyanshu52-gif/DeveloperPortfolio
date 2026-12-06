# API Summary

## 1. REST API
A REST API allows different applications to communicate with each other over HTTP.
It uses methods such as GET, POST, PUT and DELETE to access and manage resources.

## 2. HTTP Status Codes
- 200 OK: The request was successful.
- 404 Not Found: The requested resource could not be found.

## 3. JSON and jq
JSON (JavaScript Object Notation) is a lightweight format used to store and exchange data.
The jq command-line tool helps us filter, extract and process JSON data.

## 4. API Endpoints Used
- GitHub API: https://api.github.com/users/kumardaspriyanshu52-gif
- JSONPlaceholder API: https://jsonplaceholder.typicode.com/posts

## 5. jq Commands
- jq length API/sample_posts.json
  Counts the number of posts.
- jq '.[0]' API/sample_posts.json
  Displays the first post.
- jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' API/github_profile.json
  Extracts selected GitHub profile fields.
