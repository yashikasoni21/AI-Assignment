clc;
clear;
%intial and goal states
start = [0 0];
goal = [2 0];

%possible operations
moves = {'Fill A','Fill B','Empty A','Empty B',...
    'Pour A To B','Pour B To A'};
queue = {start};
visited = start;
parent = zeros(20,1);
action = cell(20,1);

found = false;

while ~isempty(queue)
    current = queue{1};
    queue(1) = [];
    A = current(1);
    B = current(2);

    if isequal(current,goal)
        found = true;
        break;
    end

    %Generate next states
    nextStates = [
        4 B;
        A 3;
        0 B;
        A 0;
        A-min(A,3-B),B+min(A,3-B);
        A+min(B,4-A),B-min(B,4-A);
        ];
    for i = 1:6
        next = nextStates(i,:);

        if ~ismember(next,visited,'rows')
            visited = [visited;next];
            queue{end+1}=next;

            n = size(visited,1);
            parent(n) = find(ismember(visited,current,'rows'),1);
            action{n}  = moves{i};
        end
    end
end
%Display Solution 
if found 
    path = find(ismember(visited,goal,'rows'),1);

    while parent(path(1)) ~= 0 

        path = [parent(path(1)),path];
    end

    disp('Step Operation A B');
    for i =  1:length(path)
        s = visited(path(i),:);

        if i == 1
            op= 'Initial';
        else
            op = action{path(i)};
        end

        fprintf('%2d  %-14s %d %d\n',...
            i-1,op,s(1),s(2));
    end
else
    disp('No solution Found');
end