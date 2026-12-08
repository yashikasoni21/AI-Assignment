clc;
clear;

%Graph (Adjacency List)
graph.A = {'B','C'};  % A is connected to B and C -in the from of list (graph is a in-build function)
graph.B = {'D'};
graph.C = {'E'};
graph.D = {'G'};
graph.E = {'G'};
graph.G = {};	      % G has no neighbours

%Heuristic values
h.A = 6; h.B = 4; h.C = 5;
h.D = 2; h.E = 3; h.G = 0;

start = 'A';
goal = 'G';

open = {start};
parent = containers.Map;
parent(start) = '';

disp("Best First Search Traversal:")

while ~isempty(open)

    %Select node with heuristic
    hvals = cellfun(@(x) h.(x), open); %Get heuristic values of Open List nodes
    [~,idx]=min(hvals);                %Find position of minimum heuristic - ~ means not (0)
    current = open{idx}; 		   %Select the best node
    open(idx) = [];			   %Remove selected node from Open List			
    disp(["Expanding Node: " current]);

    if strcmp(current,goal)
        break;
    end

    %Expand neighbours
    for i =1:length(graph.(current)) % Visit all neighbours
        child=graph.(current){i}; % Get the neighbours node

        if ~isKey(parent,child)  %Check whether node is already discovered
            parent(child) = current; %Store its parent node
            open{end+1} = child;     %Add child to open List
        end
    end
end

disp("Final Path From Start to Goal: ")

path = {}; %Create an empty cell array for storing the path
s=goal;

while ~isempty(s)      %Continue until the start node is reached	
    path{end+1}=s; %Store the current node in the path
    s=parent(s);   %Move to the parent node
end

path=fliplr(path);  %Reverse path to get Start-To-Goal order
disp(path)          %Display the final path