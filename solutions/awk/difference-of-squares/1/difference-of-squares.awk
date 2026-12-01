BEGIN { FS = "," }
{
    if ($1 ~ /square_of_sum|difference/)
        x = ($2 * ($2 + 1) / 2) ^ 2
        
    if ($1 ~ /sum_of_squares|difference/)
        for (i=$2; i>0; i--) y += i^2

    print x ? x-y : y
}
