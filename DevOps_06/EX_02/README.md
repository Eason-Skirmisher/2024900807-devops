Q1:
Without sort, the same IP appears many times but not next to each other.
uniq -c only joins lines that are next to each other, so it counts each block as 1 instead of the total.
With sort, all the lines of one IP are together, so uniq -c gives one total per IP.

Q2:
No. In "for root from IP" the IP is word 9.
In "for invalid user admin from IP" two words are added, so the IP is word 11.
$(NF-3) counts from the end, and the end is always "IP port N ssh2", so it works for both lines.

Q3:
No, it gives the port. The Accepted line ends with "ssh2: RSA SHA256:...", so three more words are at the end and $(NF-3) lands on the port number.
In that line the IP is $(NF-5), so awk '{print $(NF-5)}' works.
A safer way is to take the IP by its shape:
grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}'