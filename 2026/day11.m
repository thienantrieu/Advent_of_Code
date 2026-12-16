clearvars
close all
clc

input = readlines('input_day11.txt');
input = input(1:end-1);

% input = ["acc = acc + 48 if acc < 460"
%     "acc = 1538 - acc"
%     "acc = 2109 - acc if acc > 1055"
%     "acc = acc + 513"
%     "acc = acc + -8 if acc > 1554"
%     "acc = 3937 - acc"
%     "acc = 4773 - acc if acc > 2385"
%     "acc = acc + 1 if acc > 2380"
%     "acc = 4765 - acc if acc < 23822"
%     "acc = acc + -1 if acc < 2384"
%     "acc = 4769 - acc if acc < 2385"
%     "acc = acc + -359"];

acc = 2016;

for i = 1:length(input)
    line = split(input(i)," = ");
    if contains(line(2),'if')
        if contains(line(2),'<')
            commands = split(line(2),' < ');
            if acc < str2double(commands(end))
                if_clause = split(commands(1),' if ');
                if contains(if_clause(1),' + ')
                    compute_line = split(if_clause(1),' + ');
                    if contains(compute_line(end),'acc')
                        compute_acc = str2double(compute_line(1));
                    else
                        compute_acc = str2double(compute_line(end));
                    end
                    acc = compute_acc + acc;
                elseif contains(if_clause(1),' - ')
                    compute_line = split(if_clause(1),' - ');
                    if contains(compute_line(end),'acc')
                        acc  = str2double(compute_line(1)) - acc;
                    else
                        acc  = acc - str2double(compute_line(end));
                    end
                end
            end
        elseif contains(line(2),'>')
            commands = split(line(2),' > ');
            if acc > str2double(commands(end))
                if_clause = split(commands(1),' if ');
                if contains(if_clause(1),' + ')
                    compute_line = split(if_clause(1),' + ');
                    if contains(compute_line(end),'acc')
                        compute_acc = str2double(compute_line(1));
                    else
                        compute_acc = str2double(compute_line(end));
                    end
                    acc = compute_acc + acc;
                elseif contains(if_clause(1),' - ')
                    compute_line = split(if_clause(1),' - ');
                    if contains(compute_line(end),'acc')
                        acc  = str2double(compute_line(1)) - acc;
                    else
                        acc  = acc - str2double(compute_line(end));
                    end
                end
            end
        end
    elseif contains(line(2),' + ')
        compute_line = split(line(2),' + ');
        if contains(compute_line(end),'acc')
            compute_acc = str2double(compute_line(1));
        else
            compute_acc = str2double(compute_line(end));
        end
        acc = compute_acc + acc;
    elseif contains(line(2),' - ')
        compute_line = split(line(2),' - ');
        if contains(compute_line(end),'acc')
            acc = str2double(compute_line(1)) - acc;
        else
            acc = acc - str2double(compute_line(end));
        end
    end
end
fprintf('Answer for silver: %d \n',acc)

