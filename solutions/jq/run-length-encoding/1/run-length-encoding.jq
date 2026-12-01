def encode:
  gsub("(?<c>.)(?<string>\\1+)"; "\(.string | length + 1)\(.c)")
;

def decode:
  gsub("(?<n>\\d+)(?<c>\\D)"; .c * (.n | tonumber // 0))
;
