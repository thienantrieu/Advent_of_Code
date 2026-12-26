clearvars
close all
clc

tic

input = readlines("input_day4.txt");
input = input(1:end-1);

joined_input = char(strjoin(input,''));

% Silver
silver_answer = 0;

print_barcode = "";
max_depth = 1;
while ~isempty(input)
    [new_print,input,silver_answer] = bfs_barcode(print_barcode,input, 1,max_depth,silver_answer);
    max_depth = max_depth+1;
end

% Gold 
for k = 1:strlength(joined_input)
    correct_match = 1;
    input = "";
    for i = 1:k:strlength(joined_input)
        if i+k-1>strlength(joined_input)
            input(end+1) = strjoin([joined_input(i:end), repelem("?",i+k-1-strlength(joined_input))],'');
        else
            input(end+1) = joined_input(i:i+k-1);
        end
    end

    input(1) = [];

    cmp = [];
    for i = 1:length(input)
        i;
        first_gold = split(input(i),'');
        first_damaged_idx = first_gold == '?';
        for j = i+1:length(input)
            first_gold;
            second_gold = split(input(j),'');
            second_damaged_idx = second_gold == '?';
            helper_cmp = first_gold == second_gold;
            helper_cmp(first_damaged_idx) = 1;
            helper_cmp(second_damaged_idx) = 1;
            cmp(end+1) = all(helper_cmp);
            if ~all(helper_cmp)
                correct_match = 0;
                break
            end
        end
        if correct_match == 0
            break
        end
    end
    if all(cmp)
        gold_answer = k;
        break
    end
end

fprintf('Answer for silver: %d\n',silver_answer)
fprintf('Answer for gold: %d\n',gold_answer)

toc
function [new_print,input,sum_silver] = bfs_barcode(print_barcode,input, depth,max_depth,sum_silver)
for j = 1:6
    switch j
        case 1
            new_print = strcat(print_barcode,'r');
        case 2
            new_print  = strcat(print_barcode,'o');
        case 3
            new_print  = strcat(print_barcode,'y');
        case 4
            new_print  = strcat(print_barcode,'g');
        case 5
            new_print  = strcat(print_barcode,'b');
        case 6
            new_print  = strcat(print_barcode,'v');
    end
    if depth < max_depth
        [new_print,input,sum_silver] = bfs_barcode(new_print,input,depth+1,max_depth,sum_silver);
    else
        [sum_silver,input] = cmp_barcodes(new_print, input, sum_silver);
    end
    if isempty(input)
        return
    end
end
end

function [sum_silver,input] = cmp_barcodes(print_barcode, input, sum_silver)
char_barcode = char(print_barcode);

for i = strlength(print_barcode):-1:1
    to_be_deleted_idx = [];
    cut_off_front = char_barcode(i:end);
    for j = 1:length(input)
        barcode = input(j);
        split_barcode = split(barcode,'');
        damaged_idx = split_barcode=='?';
        rep_length = floor((strlength(barcode) - strlength(cut_off_front))/strlength(print_barcode));
        rep_barcode = repelem(print_barcode,rep_length);
        rep_barcode = strjoin(rep_barcode,'');
        cat_barcode = strcat(cut_off_front,rep_barcode);
        join_barcode = strjoin(cat_barcode,'');
        if strlength(barcode) - strlength(join_barcode) > 0
            cut_off_back = char_barcode(1:(strlength(barcode) - strlength(join_barcode)));
            join_barcode = strcat(join_barcode,cut_off_back);
        end
        split_print = split(join_barcode,'');
        full_cmp = split_barcode == split_print;
        full_cmp(damaged_idx) = 1;
        if all(full_cmp)
            sum_silver = sum_silver + strlength(print_barcode);
            to_be_deleted_idx(end+1) = j;
        end
    end
    input(to_be_deleted_idx) = [];
    if isempty(input)
        return
    end
end
end
