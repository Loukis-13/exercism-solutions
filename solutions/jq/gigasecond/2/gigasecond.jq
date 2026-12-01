.moment
| strptime("%Y-%m-%d")? // strptime("%Y-%m-%dT%H:%M:%S")
| mktime + 1000000000
| strftime("%Y-%m-%dT%H:%M:%S")