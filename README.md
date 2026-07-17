# Flask Hello World

A minimal [Flask](https://flask.palletsprojects.com/) application, ready to deploy.

## Endpoints

| Method | Path      | Response                       |
| ------ | --------- | ------------------------------ |
| GET    | `/`       | `{"message": "Hello, World!"}` |
| GET    | `/health` | `{"status": "ok"}`             |

## Run locally

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

flask --app app.main run --debug
```

Then open http://127.0.0.1:5000.

## Run with a production server

```bash
gunicorn app.main:app --bind 0.0.0.0:8000
```

## Run with Docker

```bash
docker build -t flask-hello-world .
docker run -p 8000:8000 flask-hello-world
```

## Deployment

The app is served by [Gunicorn](https://gunicorn.org/) and reads the port from the
`$PORT` environment variable (defaulting to `8000`), so it works on most container
and PaaS hosts out of the box:

- **Docker / Cloud Run / any container host** — uses the included `Dockerfile`.
- **PaaS (Heroku-style) / Laravel Cloud** — uses the included `Procfile`.

The start command is:

```bash
gunicorn app.main:app --bind 0.0.0.0:${PORT}
```
