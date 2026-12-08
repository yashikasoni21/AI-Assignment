clc;
clear;

% Initial and Goal State [M C Boat]
start = [3 3 0];
goal = [0 0 1];

% Possible boat movements
moves = [1 0; 2 0; 0 1; 0 2; 1 1];

queue = {start};
visited = start;
parent = zeros(100, 3);
found = false;

while ~isempty(queue)

    current = queue{1};
    queue(1) = [];

    if isequal(current, goal)
        found = true;
        break;
    end

    for i = 1:5

        m = moves(i, 1);
        c = moves(i, 2);

        % Generate next state
        if current(3) == 0
            next = [current(1)-m, current(2)-c, 1];
        else
            next = [current(1)+m, current(2)+c, 0];
        end

        M = next(1);
        C = next(2);

        % Check valid state
        if M < 0 || M > 3 || C < 0 || C > 3
            continue;
        end

        % Check safety conditions
        if (M > 0 && M < C) || (3-M > 0 && 3-M < 3-C)
            continue;
        end

        % Check whether state is already visited
        if ~ismember(next, visited, 'rows')

            visited = [visited; next];
            queue{end+1} = next;

            parent(size(visited, 1), :) = current;
        end
    end
end

% Display solution path
if found

    path = goal;
    current = goal;

    while ~isequal(current, start)

        index = find(ismember(visited, current, 'rows'), 1);
        current = parent(index, :);

        path = [current; path];
    end

    disp('Steps: Left Bank  Right Bank  Boat');

    for i = 1:size(path, 1)

        M = path(i, 1);
        C = path(i, 2);
        B = path(i, 3);

        if B == 0
            boat = 'Left';
        else
            boat = 'Right';
        end

        fprintf('%2d       %d,%d          %d,%d       %s\n', ...
            i-1, M, C, 3-M, 3-C, boat);
    end

else
    disp('No solution found');
end