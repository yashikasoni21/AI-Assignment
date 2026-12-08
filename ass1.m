clc;
clear;

% Initial and Goal State
start = [1 2 3; 0 4 6; 7 5 8];
goal = [1 2 3; 4 5 6; 7 8 0];

current = start;
moves = 0;

while ~isequal(current, goal)

    [r,c] = find(current == 0);
    bestH = inf;

    % Up, Down, Left, Right
    directions = [-1 0; 1 0; 0 -1; 0 1];

    for i = 1:4

        x = r + directions(i,1);
        y = c + directions(i,2);

        if x >= 1 && x <= 3 && y >= 1 && y <= 3

            temp = current;
            temp(r,c) = temp(x,y);
            temp(x,y) = 0;

            h = 0;

            for t = 1:8
                [a,b] = find(temp == t);
                [p,q] = find(goal == t);

                h = h + abs(a-p) + abs(b-q);
            end

            if h < bestH
                bestH = h;
                bestState = temp;
            end

        end
    end

    current = bestState;
    moves = moves + 1;

    disp(current);

end

disp('Goal Reached!');
disp(['Total Moves: ', num2str(moves)]);