import urllib.request
import json
import subprocess
import sys
import os

REPO_NAME = "Coal-Learning"
GITHUB_API_URL = "https://api.github.com/user/repos"

def create_repo(token):
    print(f"🚀 Attempting to create repository '{REPO_NAME}' on GitHub...")
    
    data = json.dumps({
        "name": REPO_NAME,
        "description": "Computer Organization & Assembly Language (COAL) Repository",
        "private": False,
        "auto_init": False
    }).encode("utf-8")

    req = urllib.request.Request(GITHUB_API_URL, data=data, method="POST")
    req.add_header("Authorization", f"token {token}")
    req.add_header("Content-Type", "application/json")
    req.add_header("User-Agent", "Python-Script")

    try:
        with urllib.request.urlopen(req) as response:
            if response.getcode() == 201:
                print("✅ Repository created successfully!")
                return True
    except urllib.error.HTTPError as e:
        if e.code == 422:
            print("⚠️  Repository already exists! Proceeding to push...")
            return True # Treat as success so we try to push
        elif e.code == 401:
            print("❌ Authentication failed. Your Token is invalid.")
            return False
        else:
            print(f"❌ Failed to create repository: {e}")
            return False
    except Exception as e:
        print(f"❌ An error occurred: {e}")
        return False

def push_code(token):
    print("📤 Pushing code to GitHub...")
    
    # Configure remote with token for authentication
    remote_url = f"https://{token}@github.com/aazannoorkhuwaja/{REPO_NAME}.git"
    
    commands = [
        ["git", "init"],
        ["git", "add", "."],
        ["git", "commit", "-m", "Initial commit via auto-script"],
        ["git", "branch", "-M", "main"],
        ["git", "remote", "remove", "origin"],
        ["git", "remote", "add", "origin", remote_url],
        ["git", "push", "-u", "origin", "main", "--force"]
    ]

    for cmd in commands:
        try:
            # We don't want to print the token in clear text if command fails
            if "remote" in cmd and "add" in cmd:
                 subprocess.run(cmd, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)
            else:
                 # Suppress 'git init' re-initialized message etc.
                 subprocess.run(cmd, check=False, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)
        except subprocess.CalledProcessError:
            pass # Continue to next command (e.g. remove origin might fail if not exists)

    # Final push needs to be checked
    try:
        print("Runing git push...")
        subprocess.run(["git", "push", "-u", "origin", "main", "--force"], check=True)
        print("\n🎉 SUCCESS! Everything is updated.")
    except subprocess.CalledProcessError:
        print("\n❌ Push failed. Check your token permissions.")

def main():
    print("--- GitHub Automation Script ---")
    print("To do this automatically, I need your Personal Access Token (PAT).")
    token = input("Paste your GitHub Token here: ").strip()
    
    if not token:
        print("❌ Token cannot be empty.")
        return

    if create_repo(token):
        push_code(token)

if __name__ == "__main__":
    main()
