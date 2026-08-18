# This pulls a lightweight version of Python to use as our base system
FROM python:3.11-slim

# This creates a folder named app inside the container and moves us into it
WORKDIR /app

# This makes sure log messages and print statements show up immediately in the terminal
ENV PYTHONUNBUFFERED=1

# This stops Python from creating temporary cache files that take up space
ENV PYTHONDONTWRITEBYTECODE=1

# This copies our list of packages into the container
COPY requirements.txt .

# This installs all the Python libraries listed in our requirements file
RUN pip install --no-cache-dir -r requirements.txt

# This copies all the rest of our project files into the container
COPY . .

# This notes that our application listens for traffic on port 5000
EXPOSE 5000

# This starts the application by running our main Python file
CMD ["python", "runserver.py"]