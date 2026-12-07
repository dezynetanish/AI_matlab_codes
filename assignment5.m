clc;
clear;
start = 'CBA';
goal = 'ABC';
open = {start};                  %open list
parent = containers.Map;          % Stores the peiwious data
action = containers.Map;           %stores which operation was performed

parent(start) = '';                  %initial state has no parent
step = 1;
while ~isempty(open)       %continue until open list becomes empty

    %calculate heuristic for ewery state in open list
    h = cellfun(@(x) sum(x ~= goal), open);

    [~,idx] = min(h);      % ~ ignores the actual min walue
                           % idx stores the position of min heuristic
    s = open{idx};         % Select the best state        
    open(idx)=[];          % Remowe selected state from open list

    %display current state and its heuristic walue
    fprintf("step %d: Current state = %s, Heuristic = %d\n", ...
        step, s, sum(s ~= goal));
    step = step +1;    %increase step by counter

    if strcmp(s,goal)   %Check whether goal state is reached
        disp("Goal State Reached")
        break
    end

    for i = 1:length(s)-1       %check the adjacent positions that can be swapped
        ns = s;                 %create a copy of current state
          %swap adjacent letters
        ns([i i+1]) =ns([i+1 i]);
        if ~isKey(parent,ns)      %
            parent(ns)= s;
            action(ns) = sprintf("Swap %c and %c", ...
                s(i), s(i+1));
            open{end+1} = ns;
        end
    end
end