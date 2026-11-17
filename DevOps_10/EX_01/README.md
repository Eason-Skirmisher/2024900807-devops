Q1:
All the lines except CMD run during "docker build": FROM, WORKDIR, COPY requirements.txt, RUN pip install, COPY . . .
"CMD" runs at each "docker run", when the container starts: it launches uvicorn.
That is why pip runs once and the packages stay inside the image.

Q2:
Because a container is like a small machine: its "127.0.0.1" is the container itself, not the VM.
The traffic from "-p 8000:8000" comes from outside the container, so uvicorn must listen on all its addresses.
With "127.0.0.1", "curl localhost:8000" on the VM would be refused.

p.s.
In ".dockerignore" I added "!requirements.txt", which is not in the course sheet.
The line "*.txt" also matches "requirements.txt", so "COPY requirements.txt ." fails with
"file not found in build context or excluded by .dockerignore".