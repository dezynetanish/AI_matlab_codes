clc;
clear;

f = @(x)-(x-3)^2+10;
x = 0;
step=1;
while true
    fx =f(x);
    left=f(x-1);
    right=f(x+1);
    fprintf("Step %d: current x =%d, f(x)=%.2f\n", step,x,fx);

    if left >fx
        x = x-1;
        disp("Moving to left neighbour")
    elseif right > fx
        x = x+1;
        disp("Moving to rht neighbour")
    else
        disp("No better neighbour found")
        disp("Local Optimum reached")
        break
    end

    step = step + 1;
end
fprintf("\nfinal state : x = %d, f(x) = %.2f\n",x,f(x))