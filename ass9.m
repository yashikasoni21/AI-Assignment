clc;
clear;

% Graph with path costs
graph.A = {'B', 1; 'C', 2};
graph.B = {'D', 2; 'E', 3};
graph.C = {'E', 2};
graph.D = {'G', 3};
graph.E = {'G', 2};
graph.G = {};              % G has no neighbours

% Heuristic values
h.A = 6; h.B = 4; h.C = 5;
h.D = 2; h.E = 3; h.G = 0;

start = 'A';
goal = 'G';

open = {start};
gCost = containers.Map;    % g(n) map
parent = containers.Map;   % Parent node map

gCost(start) = 0;          % Cost from A to A = 0
parent(start) = '';        % Initial state A has no parent

disp("A* Search Node Expansion:");

while ~isempty(open)

    % Compute f(n) = g(n) + h(n)
    fvals = cellfun(@(x) gCost(x) + h.(x), open);

    % Find position of minimum f value
    [~, idx] = min(fvals);

    current = open{idx};   % Select the best node
    open(idx) = [];        % Remove selected node from Open List

    fprintf("Expanding Node %s: g=%d, h=%d, f=%d\n", ...
        current, gCost(current), h.(current), ...
        gCost(current) + h.(current));

    if strcmp(current, goal)
        disp("Goal Reached!");
        break;
    end

    % Expand neighbours
    neighbors = graph.(current);

    for i = 1:size(neighbors, 1)

        child = neighbors{i, 1};
        cost = neighbors{i, 2};

        newG = gCost(current) + cost;

        if ~isKey(gCost, child)
            gCost(child) = newG;
            parent(child) = current;
            open{end+1} = child;  % Add child to Open List
        end
    end
end

% Display Optimal Path
disp("Optimal Path From Start to Goal:");

path = {};                 % Empty cell array for storing path
s = goal;

while ~isempty(s)

    path{end+1} = s;        % Store current node
    s = parent(s);          % Move to parent node

end

% Print path from start to goal
for i = length(path):-1:1
    disp(path{i});
end