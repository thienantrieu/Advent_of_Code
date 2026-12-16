clearvars
close all
clc

s = readlines("input_day5.txt")

numbers1 = [];
numbers2 = [];

functions = {@replace_num, @append_num, @append_num, @multiply, @bksp, @multiply, @octal, @divide, @replace_num};

v = 1:length(functions);
for i = v
    n = 0;
    if i == 1
        n = functions{i}(n,1,9);
    elseif i == 2
        n = functions{i}(n,7);
    elseif i == 3
        n = functions{i}(n,9);
    elseif i == 4
        n = functions{i}(n,5);
    elseif i == 6
        n = functions{i}(n,9);
    elseif i == 8
        n = functions{i}(n,3);
    elseif i == 9
        n = functions{i}(n,0,4);
    else
        n = functions{i}(n);
    end
    numbers1(end+1) = n;
    numbers2(end+1) = n;
    if n ~= 0
        numbers1 = dfs_buttons(n,numbers1,v,functions,2,3);
        numbers2 = dfs_buttons(n,numbers2,v,functions);
    end
end

fprintf('Answer for silver: %d\n',sum(unique(numbers1)))
fprintf('Answer for gold: %d\n',sum(unique(numbers2)))

function numbers = dfs_buttons(n,numbers,v,functions,depth,max_depth)
for i = v
    if i == 1
        new_n = functions{i}(n,1,9);
    elseif i == 2
        new_n = functions{i}(n,7);
    elseif i == 3
        new_n = functions{i}(n,9);
    elseif i == 4
        new_n = functions{i}(n,5);
    elseif i == 6
        new_n = functions{i}(n,9);
    elseif i == 8
        new_n = functions{i}(n,3);
    elseif i == 9
        new_n = functions{i}(n,0,4);
    else
        new_n = functions{i}(n);
    end

    if nargin == 4
        if length(num2str(new_n)) <= 4 && new_n ~= 0 && ~any(numbers==new_n)
            numbers(end+1) = new_n;
            numbers = dfs_buttons(new_n,numbers,v,functions);
        end
    else
        if depth <= max_depth
            if length(num2str(new_n)) <= 4 && new_n ~= 0
                numbers(end+1) = new_n;
                numbers = dfs_buttons(new_n,numbers,v,functions,depth+1,max_depth);
            end
        end
    end
end
end

function numbers = press_microwave(numbers,C,functions)
for i = 1:size(C,1)
    n = 0;
    for j = 1:size(C,2)
        if C(i,j) == 1
            new_n = functions{C(i,j)}(n,1,9);
        elseif C(i,j) == 2
            new_n = functions{C(i,j)}(n,7);
        elseif C(i,j) == 3
            new_n = functions{C(i,j)}(n,9);
        elseif C(i,j) == 4
            new_n = functions{C(i,j)}(n,5);
        elseif C(i,j) == 6
            new_n = functions{C(i,j)}(n,9);
        elseif C(i,j) == 8
            new_n = functions{C(i,j)}(n,3);
        elseif C(i,j) == 9
            new_n = functions{C(i,j)}(n,0,4);
        else
            new_n = functions{C(i,j)}(n);
        end
        if length(num2str(new_n))>4
            numbers(end+1) = n;
            continue
        else
            n = new_n;
        end
    end
    if length(num2str(n))<5
        numbers(end+1) = n;
    end
end
end

function n = octal(n)
n = str2double(dec2base(n, 8));
end

function n = replace_num(n,old,new)
n = replace(num2str(n),num2str(old),num2str(new));
n = str2double(n);
end

function n = append_num(n,a)
if n == 0
    n = a;
else
    n = num2str(n);
    n = strcat(n,num2str(a));
    n = str2double(n);
end
end

function n = multiply(n,mult)
n = n*mult;
end

function n = divide(n,d)
n = floor(n/d);
end

function n = bksp(n)
n = num2str(n);

if length(n)==1
    n = 0;
else
    n(end) = [];
    n = str2double(n);
end
end
