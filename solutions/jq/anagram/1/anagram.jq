(.subject | ascii_downcase) as $subject
| ($subject | explode | sort) as $sorted_subject
| .candidates
| map(select(ascii_downcase | . != $subject and (explode | sort) == $sorted_subject))