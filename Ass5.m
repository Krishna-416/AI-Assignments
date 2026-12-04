clc ;
clear;

start ='CBA';
goal = 'ABC';

open = {start};
parent = containers.Map;
action= containers.Map;

parent(start)= '';

step = 1;
while ~isempty(open)

    %calculate heuristic value for every state in Open list
    h = cellfun(@(x) sum (x ~=goal), open);
    
    [~,idx] = min(h);       % ~ ignores the actual minimum value 
                             % idx stores the position of minimum heuristic
                             % value
     s= open{idx};
     open(idx)= [];

     %display current state and its heuristic value 
     fprintf("step %d: current State = %s, herustic = %d\n", ... 
         step , s, sum(s~= goal));
     step = step +1;
     
     if strcmp(s,goal)                  
         disp("Goal state reached")
         break
     end

     for i = 1:length(s)- 1
            ns=s;
            %swap adjustment letters
           ns([i i+1]) = ns([i+1 i]); %de-structuring 
           if ~isKey(parent,ns)
               parent(ns) = s;
               action(ns) = sprintf("Swap %c and %c",...
                   s(i), s(i+1)); %state the action 
               open{end+1} = ns;
           end
     end
end