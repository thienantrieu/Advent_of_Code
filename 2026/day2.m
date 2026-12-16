clearvars
close all
clc

program = readlines('input_day2.txt');
program = char(program(1));

waypoints = 'oygbv';

s1 = 0;

for i = 1:length(program)
    for j = 1:length(waypoints)
        s1 = s1+1;
        if program(i)==waypoints(j)
            waypoints = strcat(waypoints(j+1:end),'roygbv');
            break
        end
    end
end

colors = unique(program);
cell_program = cell(length(colors),2);

for i = 1:length(unique(program))
    cell_program{i,1} = colors(i);
    cell_program{i,2} = sum(colors(i)==program);
end

new_program = '';

for i = 'rvbgyo'
    for j = 1:size(cell_program,1)
        if strcmp(cell_program{j,1},i)
            new_program = strcat(new_program,repmat(i,[1, cell_program{j,2}]));
            break
        end
    end
end

s2 = 0;
new_waypoints = 'oygbvr';

for i = 1:length(new_program)
    for j = 1:length(new_waypoints)
        s2 = s2+1;
        if new_program(i)==new_waypoints(j)
            new_waypoints = strcat(new_waypoints(j+1:end),'oygbvr');
            break
        end
    end
end

fprintf('Answer for silver: %d\n',s1)
fprintf('Answer for gold: %d\n',s2)