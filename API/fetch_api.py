import urllib.request
import json

# API URLs
github_url = "https://api.github.com/users/kumardaspriyanshu52-gif"
posts_url = "https://jsonplaceholder.typicode.com/posts"

def fetch_api(url, filename):
    try:
        request = urllib.request.Request(
            url,
            headers={"User-Agent": "DeveloperPortfolio"}
        )

        with urllib.request.urlopen(request) as response:
            data = json.loads(response.read().decode("utf-8"))

        with open(filename, "w") as file:
            json.dump(data, file, indent=4)

        print(f"Successfully fetched data: {filename}")

    except Exception as error:
        print(f"Error: {error}")


# Fetch data from both APIs
fetch_api(github_url, "API/github_profile.json")
fetch_api(posts_url, "API/sample_posts.json")

print("API data fetching completed.")
