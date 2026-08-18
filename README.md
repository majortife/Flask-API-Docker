# Dockerized Legacy Flask API

I took an 11-year-old legacy Flask app, resolved its dependency conflicts, and packaged it into a Docker container. The main goal of this project was to solve the classic "it works on my machine" problem by creating a secure, reliable, and easily reproducible environment.

## What's Inside

* **Fixed Dependencies:** Pinned and updated the legacy packages (Flask 2.3.3, Werkzeug 2.3.8) so the app actually runs without crashing.
* **Lightweight Environment:** Used `python:3.11-slim` as the base image to keep the container fast and small.
* **Smart Caching:** Structured the `Dockerfile` to install requirements first. This takes advantage of Docker's caching, making rebuilds practically instant.
* **Non-Root Security:** Configured the run command to execute as a standard user (`--user 1000:1000`) rather than default root, following security best practices.

## How to Run It

You just need to have Docker installed on your machine.

**1. Clone the project**
```bash
git clone [https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git](https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git)
cd YOUR_REPO_NAME
```

**2. Build the image**
This reads the Dockerfile, pulls the Python base image, and installs the required packages.
```bash
docker build -t flask-api .
```

**3. Run the container**
This spins up the app, maps the port to your local machine, and enforces the non-root security rule.
```bash
docker run -p 5000:5000 --user 1000:1000 flask-api
```

**4. See it working**
Open your browser and head to the dummy endpoint:
`http://127.0.0.1:5000/dummy`

You'll see a JSON response confirming the API is successfully running inside the container!

## License
This project retains the original open-source license from the legacy codebase it was cloned from to ensure proper attribution. See the `LICENSE` file for details.
