Run the Next.js app using Docker (Windows PowerShell)

Prerequisites
- Docker Desktop installed and running on Windows

Build and run with docker-compose

```powershell
cd "C:\Users\sheff\OneDrive\Documentos\AI Hackathon Competion"
docker compose up --build
```

Open http://localhost:3000

Notes
- The container runs `npm run build` then `npm start` (production). For development you'd adjust the Dockerfile to run `npm run dev` and expose the proper port.
- If you want the dev server instead, replace the CMD in the Dockerfile with: `npm run dev -- -H 0.0.0.0` and set `NODE_ENV=development` in `docker-compose.yml`.
