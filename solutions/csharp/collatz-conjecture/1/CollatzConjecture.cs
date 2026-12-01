using System;

public static class CollatzConjecture
{
    public static int Steps(int number)
    {
        if (number < 1) {
            throw new ArgumentOutOfRangeException();
        }
        
        int steps = 0;

        while (number > 1) {
            number = number%2 == 1 ? number*3+1 : number/2;
            steps += 1;
        }

        return steps;
    }
}