mcp-chrome
=========

This small project runs a Python script that uses an MCP (Model Control Plane) Chrome DevTools bridge together with the `dspy` library to visit a random Wikipedia page and summarize it.

What the script does

- Loads environment variables (via `.env`) and configures `dspy` to use an OpenAI-compatible model.
- Launches a headless Chromium MCP server (via `mcp2py` and the `npx chrome-devtools-mcp` package).
- Uses a `dspy.ReAct` agent with the browser tools to visit `https://en.wikipedia.org/wiki/Special:Random`, summarize the page in a few sentences, and print the summary and URL.

Prerequisites

- Docker installed on your machine.
- An OpenAI-compatible key in your environment (for example, in a `.env` file) if required by your chosen model.

Build and run with Docker

1. From the project root (where `Dockerfile` lives), build the image:

```bash
docker build -t mcp-chrome:latest .
```

1. Run the container. The container will run `main.py`, print the result to stdout, and then exit:

```bash
docker run --rm --env-file .env mcp-chrome:latest
```

Notes

- The Docker image installs the Python dependencies declared in `pyproject.toml` directly via pip. If you want more reproducible dependency management, consider adding a `requirements.txt` or using a lockfile-based installer.
- Running the MCP Chrome DevTools bridge may require additional system dependencies or network access (the `npx` binary usage in `main.py` launches an external tool). When running inside Docker, the container must be able to reach the package registry to download `npx` packages at runtime.
