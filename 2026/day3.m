clearvars
close all
clc

map = readlines("input_day3.txt");
map = char(map(1:end-1));

s1 = 0;
s2 = 0;

for i = 1:size(map,1)
    for j = 1:size(map,2)
        if strcmp(map(i,j),'#')
            for k = i+1:size(map,1)
                for u = j+1:size(map,2)
                    if strcmp(map(i,u),'#') && strcmp(map(k,u),'#') && strcmp(map(k,j),'#') && (k-i)==(u-j)
                        s1 = s1+1;
                        % visualize_squares_A(s1,i,k,j,u,map)
                    end
                end
            end
        end
    end
end

for i = 1:size(map,2)
    for j = 1:size(map,1)
        if strcmp(map(j,i),'#')
            % first point
            for k = i+1:size(map,2)
                for u = j:size(map,2)
                    if strcmp(map(u,k),'#')
                        % second point
                        if k-(u-j) <= 0 || u+(k-i) > size(map,1)
                            continue
                        elseif strcmp(map(u+(k-i),k-(u-j)),'#')
                            % third point
                            x = k - (u-j);
                            y = u + (k-i);
                            if x - (k-i) <= 0 || y-(u-j) <= 0
                                continue
                            elseif strcmp(map(y-(u-j),x-(k-i)),'#')
                                % fourth point
                                s2 = s2+1;
                                % visualize_squares_B(s2,i,k,j,u,y,x,map)
                            end
                        end
                    end
                end
            end
        end
    end
end

fprintf('Answer for silver: %d\n',s1)
fprintf('Answer for gold: %d\n',s2)

function visualize_squares_A(s1,i,k,j,u,map)
vis_map = double(map)==35;
vis_map(i:k,j) = ones(size(vis_map(i:k,j)));
vis_map(i:k,u) = ones(size(vis_map(i:k,u)));
vis_map(i,j:u) = ones(size(vis_map(i,j:u)));
vis_map(k,j:u) = ones(size(vis_map(k,j:u)));
spy(vis_map)
txt = ['Number of squares in part A ',num2str(s1)];
title(txt)
drawnow limitrate
end

function visualize_squares_B(s2,i,k,j,u,y,x,map)
vis_map = zeros(size(map));
vis_map(j,i) = 1;
vis_map(u,k) = 1;
vis_map(y,x) = 1;
vis_map(y-(u-j),x-(k-i)) = 1;
spy(vis_map)
txt = ['Number of squares in part B ',num2str(s2)];
title(txt)
drawnow limitrate
end
