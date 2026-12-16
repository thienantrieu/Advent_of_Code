clearvars
close all
clc

input = readlines('input_day7.txt');
input = input(1:end-1);

M = "";
for i = 1:length(input)
    characters = split(input(i),' ');
    for j = 1:length(characters) 
        if all(isstrprop(characters(j),'upper')) && all(~ismember(M,characters(j)))
            M(end+1) = char(characters(j));
        end
    end
end
M(1) = [];

syms x y A [1 length(M)]
eqns = [];
for i = 1:length(input)
    characters = split(input(i),' ');
    first_idx = find(M==characters(1));
    if contains(input(i),'at')
       numbers = split(characters(end),',');
       eqns = [eqns, A(first_idx)==str2double(numbers(1))*x1+str2double(numbers(2))*y1];
    elseif contains(input(i),'from')
        last_idx = find(M==characters(end));
        numbers = split(characters(3),',');
        eqns = [eqns, A(first_idx) == A(last_idx) + str2double(numbers(1))*x1+str2double(numbers(2))*y1];
    elseif contains(input(i),'between')
        first_between = find(M==characters(4));
        second_between = find(M==characters(end));
        eqns = [eqns, A(first_idx) == (A(first_between)+A(second_between))/2];
    end
end

shovel_idx = find(M=='SHOVEL')
x_idx = find(M=='X')
sol = solve(eqns,A)

