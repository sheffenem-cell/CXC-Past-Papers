# Upload this project to GitHub

Steps to upload this local project folder to the repository:
1. Open a terminal / PowerShell in:
   c:\Users\sheff\OneDrive\Documentos\AI Hackathon Competion
2. (Optional) If you haven't initialized git:
   git init
3. Add, commit and push (recommended branch: main):
   git add .
   git commit -m "Add project files"
   git branch -M main
   git remote add origin https://github.com/sheffenem-cell/CXC-Past-Papers.git
   git push -u origin main
4. If the remote already has commits, do:
   git pull origin main --allow-unrelated-histories
   # resolve conflicts if any, then:
   git push origin main

Authentication:
- Use `gh auth login` (GitHub CLI) or a Personal Access Token (PAT) when prompted by git.
- On Windows you can also use a credential manager or GitHub Desktop.

If you prefer automation, run `upload.ps1` (PowerShell) included in this folder.
