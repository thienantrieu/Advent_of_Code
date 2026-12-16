clearvars
close all
clc

str = readlines('input_day8.txt');
str = split(str(1:end-1),': ');

orig_seed = char(str(1,2));
seed = char(str(1,2));
p_start = str2double(str(2,2));
p_len = str2double(str(3,2));

% part A
for i = 1:500
    extension = seed(i:i+i-1);
    seed = strcat(seed,flip(extension));
end

% part B
password = '';
for i = p_start-1+100000000000000:p_start+p_len-2+100000000000000
    while i>=length(seed)
        n = round((1+sqrt(8*(i-length(orig_seed)+1)))/2);
        k = i-length(orig_seed)-n*(n-1)/2;
        i = 2*n-2-k;
    end
    password = strcat(password,seed(i+1));
end
fprintf('Answer for silver: %s\n', seed(p_start:p_start+p_len-1))
fprintf('Answer for gold: %s\n', password)
