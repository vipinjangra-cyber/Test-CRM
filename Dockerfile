#each lines of command act as layers 
FROM python:3.11
WORKDIR /app
#using just one COPY will bust the cache amd force to full pip reinstal from scrach and slowing down CI/CD, so to solve it we use 2 Times COPY command
#COPY requirements.txt . copies only the dependency file early, before RUN pip install. Docker caches this layer—if requirements.txt doesn't change, the slow pip install step skips on rebuilds.
COPY requirements.txt .                     
RUN pip install -r requirements.txt
#COPY . . adds your app code (source files) after pip, so code changes trigger only later layers, not reinstalling packages each time
COPY . .

CMD ["uvicorn", "main:app" , "--host", "0.0.0.0", "--port", "8000"]