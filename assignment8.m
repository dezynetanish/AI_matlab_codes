clc;
clear;
%graph (adjacency list)
graph.A={'B','C'};     %A is connected with B and C in the form of list
graph.B={'D'};
graph.C={'E'};
graph.D={'G'};
graph.E={'G'};
graph.G={};             % G has no neighbours

%Heuristic values
h.A = 6;  h.B =4; h.C= 5;
h.D = 2; h.E= 3;  h.G=0;

start='A';
goal = 'G';

open = {start};
parent = containers.Map;
parent(start) = '';

disp("Best First Search Trewersal:")

while ~isempty(open)

    %Select node with minimum heuristic
    hvals = cellfun(@(x) h.(x), open);  %get heuristic values of open list nodes
    [~, idx] = min(hvals);              % find position of minimum heuristic 
    current = open{idx};                % Select the best node
    open(idx) =[];                      % Remove selected node form open list

    disp(["Expanding Node :" current]);

    if strcmp(current,goal)
        break;
    end

    %expand neighbours
    for i = 1:length(graph.(current))    %visit all neighbours
        child = graph.(current){i};    %get the neighbours node


        if ~isKey(parent,child)   % Check whether node is already disco
            parent(child) = current;  %store its parent node
            open{end+1} = child;    %Add child to Open list
        end
    end
end
disp("Final path from start to goal:")

path = {};       %Create an empty cell array for storing the path
s = goal;

while ~isempty(s)       %continue until the start node is reached 
    path{end+1} = s;    %Store the current node in the path
    s = parent(s);      %move to the parent node
end
path = fliplr(path);    %reverse path to get start to goal order
disp(path)              %Display the final path






