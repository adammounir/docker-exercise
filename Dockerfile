# uses python image from docker hub
FROM python:3.10-slim

# sets working dir
WORKDIR /app

# copy  requirements into container
COPY requirements.txt /app/requirements.txt

# install the dependencies
RUN pip install -r requirements.txt

# copy the rest of the application code into the container
COPY . /app

# expose the port the app runs on
EXPOSE 5000

# Define the environment variable for Flask to run in production mode
ENV FLASK_ENV=production

# Command to run the app
CMD ["python", "app.py"]
