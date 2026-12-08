clc;
clear;

f = @(x) -(x-3)^2 + 10;

x = 0;
step = 1;

while true

    fx = f(x);
    left = f(x-1);
    Right = f(x+1);

    fprintf('Step %d: current x = %d, f(x) = %.2f\n', step, x, fx);

    if left > fx

        x = x - 1;
        disp('   Moving to the left neighbour');

    elseif Right > fx

        x = x + 1;
        disp('  Moving to the right neighbour');

    else

        disp('  No better neighbour found');
        disp('Local Optimum Reached');
        break;

    end

    step = step + 1;

end

fprintf('\nFinal State: x = %d, f(x) = %.2f\n', x, f(x));