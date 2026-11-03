How the script gets only the HTTP code from curl:

    curl -s -o /dev/null -w "%{http_code}" URL

- -s          : silent, no progress bar
- -o /dev/null: throw the body away
- -w "%{http_code}": print only the status code

So the command substitution captures just the code, for example 404, and nothing else.

Q1:
000 is not a real HTTP code. We use it in our script when curl cannot work.
We write "code=$(curl ...) || code=000".
If the API service stops, curl can not connect to it. It outputs nothing.
The "||" will set code to 000.
Because 000 is not our expected code, our test will fail.

Q2:
422 means the API gets my request, and my JSON format is OK.
But the data inside is not allowed, for example quantity = 0.
404 means the request is good, but the thing we want does not exist, like product 99.
So:
422 = I know your request, but I cannot accept your data.
404 = I know your request, but this resource is not here.

Q3:
Every time we run this script, it send POST /orders.
It will create one new order, count becomes 1, 2, 3...
This script change the server data. So it is not idempotent.
It is fine for our lab, we only use local SQLite database.
But if we use it on real server, it will add many useless orders.
A good health check should only read data, not write new data.