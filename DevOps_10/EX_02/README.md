Q1:
Because of the cache. "COPY requirements.txt ." and "RUN pip install" only change when the packages change.
My first build took about one minute, because pip downloaded everything.
When I changed main.py, the second build took a few seconds: the pip layer said Using cache, and only "COPY . ." ran again.
If I copied all the code before pip, every small change would run pip again.

Q2:
"COPY requirements.txt ." changes, so Docker rebuilds it.
Then "RUN pip install" runs again, because it must install the new package.
Then "COPY . ." runs again too, because every layer after the changed one is rebuilt.
"FROM" and "WORKDIR" stay Using cache.