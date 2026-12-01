.legacy
| to_entries
| map({(.value[] | ascii_downcase): (.key | tonumber)})
| add
