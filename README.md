# VASU SHELL CLIENT

**A PowerShell-based web search client powered by FastAPI and Tavily.**

Created by **Vasudev**

Version: `0.1.0`

## Features

- Web search powered by Tavily.
- Interactive PowerShell terminal interface.
- Live search loading animation.
- Numbered search results.
- Duplicate URL filtering.
- Result summaries.
- Open selected results in your default browser.
- Custom Easter eggs.

## Tech Stack

Powershell - Client
Python-FASTAPI Backend
TAVILY API - Search engine
HTTP communication - REST API

## Installation

### 1. Clone the repository

```powershell
git clone https://github.com/Along-the-skies/Power-Search.git
cd Power-Search
```

### 2. Create a Python environment

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

### 3. Install dependencies

```powershell
pip install -r backend/requirements.txt
```

### 4. Configure the API key

Create a `.env` file in the project root.

Copy the contents of `.env.example` and replace the placeholder with your own Tavily API key.

### 5. Start the backend

```powershell
python -m uvicorn index:app --app-dir backend --host 127.0.0.1 --port 8000
```

### 6. Start the client

Open another PowerShell terminal in the project directory:

```powershell
.\main.ps1
```

## Usage

1. Enter a search query.
2. Browse the numbered results.
3. Enter a result number to open it in your browser.
4. Enter `0` to return to the search prompt.
5. Enter `exit` to close the application.

## API Endpoints

| Endpoint | Description |
|---|---|
| `/health` | Backend health check |
| `/search?q=...` | Search the web |

## Project Structure

```text
Power-Search/
├── backend/
│   ├── easter_eggs.json
│   ├── index.py
│   └── requirements.txt
├── .env.example
├── .gitignore
├── main.ps1
└── README.md
```

## Requirements

- Windows with PowerShell.
- Python 3.
- Tavily API key.
- Internet connection.

## Security

Never commit your `.env` file or expose your API key publicly.

## License

Add your chosen open-source license before publishing a license claim.
