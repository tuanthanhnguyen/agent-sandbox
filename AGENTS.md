# Agent environment

This image includes a broad, isolated utility environment at `/opt/agent-venv`.

- Use `agent-python` and `agent-pip` for the bundled Python environment.
- Use `agent-jupyter` to start Jupyter.
- Use `agent-playwright` for browser automation.
- Create project-specific virtual environments inside the project workspace.
- Never bake credentials or mutable project state into the image.
