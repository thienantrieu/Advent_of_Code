clearvars
close all
clc

strs = readlines("input_day6.txt");
strs = strs(1:end-1);

% strs = ["7-8"
%     "6-9,8"
%     "1-4,6"
%     "5-7,6,2"
%     "9-2,4"
%     "3-1"
%     "8-3"
%     ]

numbers = [];
for i = 1:length(strs)
    line = strs(i);
    numbers = [numbers; str2double(regexp(line,'(?<!\d)(\d)+(?!\d)','match'))'];
end

M = [unique(numbers), zeros(length(unique(numbers)),5)];

for i = 1:length(strs)
    line = strs(i);
    n = str2double(regexp(line,'(?<!\d)(\d)+(?!\d)','match'))';
    idx = M(:,1)== n(1);
    M(idx,2:2+length(n(2:end))) = unique([M(idx,2:1+length(n(2:end))); n(2:end)']);
end

for i = 1:length(strs)
    line = strs(i);
    n = str2double(regexp(line,'(?<!\d)(\d)+(?!\d)','match'))';
    for j = 1:length(n(2:end))
        idx = M(:,1)== n(j+1);
        zero_i = find(~M(idx,2:end));
        M(idx,1+zero_i(1)) = n(1);
    end
end

connections = zeros(length(M),2);

for i = 1:length(M)
    connections(i,1) = M(i,1);
    connections(i,2) = nnz(M(i,2:end));
end

min_c = min(connections(:,2));
cutting_board = connections(connections(:,2)==min_c,1);
M(cutting_board,:) = [];

while size(M,1) > 1
    M = cut_loose(M);
end

fprintf('Answer for silver: %d \n',M(1))

function M = cut_loose(M)
cutting_i = [];
for i = 1:size(M,1)
    n = 0;
    for j = 1:size(M,1)
        n = n+sum(ismember(M(i,2:end),M(j,1)));
    end
    if nnz(M(i,2:end)) > n
        cutting_i(end+1) = i;
    end
end
M(cutting_i,:) = [];
end
