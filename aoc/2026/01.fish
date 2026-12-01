cat 01.txt | sort | uniq -c | sort -r | head -n3 | kt 2 | string join \* | math
cat 01.txt | sort | uniq -c | sort | head -n3 | kt 2 | string join \* | math
