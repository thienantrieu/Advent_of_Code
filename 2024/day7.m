% Day 7
clearvars
close all
clc

M = readlines('input_day7.txt');
M(end) = [];

summa1 = 0;
summa2 = 0;

for k = 1:length(M)
    tosi = 0;
    splitti = split(M(k),':');

    luku = str2double(splitti(1));
    sarja = str2num(splitti(2));
    numero = sarja(1);
    depth = 2;

    repaired1 = false;
    repaired1 = bridge_repair_silver(luku,numero,sarja,depth,repaired1);
    if repaired1 == true
        summa1 = summa1 + luku;
    end

    repaired2 = false;
    repaired2 = bridge_repair_gold(luku,numero,sarja,depth,repaired2);
    if repaired2 == true
        summa2 = summa2 + luku;
    end
end
fprintf('Answer for silver: %d\n',summa1)
fprintf('Answer for gold: %d\n',summa2)

function repaired = bridge_repair_silver(luku,numero,sarja,depth,repaired)
if numero > luku
    return
end

for i = 1:2
    if i == 1
        new_n = numero + sarja(depth);
    elseif i == 2
        new_n = numero * sarja(depth);
    end

    if depth == length(sarja) && luku == new_n
        repaired = true;
    elseif depth < length(sarja)
        repaired = bridge_repair_silver(luku,new_n,sarja,depth+1,repaired);
    end
end
end

function repaired = bridge_repair_gold(luku,numero,sarja,depth,repaired)
if numero > luku
    return
end

for i = 1:3
    if i == 1
        new_n = numero + sarja(depth);
    elseif i == 2
        new_n = numero * sarja(depth);
    elseif i == 3
        new_n = str2double(strcat(num2str(numero),num2str(sarja(depth))));
    end

    if depth == length(sarja) && luku == new_n
        repaired = true;
    elseif depth < length(sarja)
        repaired = bridge_repair_gold(luku,new_n,sarja,depth+1,repaired);
    end
end
end
