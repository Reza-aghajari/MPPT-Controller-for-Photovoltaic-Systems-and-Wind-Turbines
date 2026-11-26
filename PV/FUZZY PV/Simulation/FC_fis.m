clc
clear all
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
FC = mamfis('Name','Controller');
FC.AndMethod = 'min';
FC.OrMethod = 'max';
FC.ImplicationMethod = 'min';
FC.AggregationMethod = 'max';
FC.DefuzzificationMethod = 'centroid';
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
addFive = @(f,vname) addMF(addMF(addMF(addMF(addMF(f, ...
    vname,'trimf',[-1  -1  -0.5],'Name','NB'), ...
    vname,'trimf',[-1  -0.5  0 ],'Name','NS'), ...
    vname,'trimf',[-0.5  0   0.5],'Name','Z'), ...
    vname,'trimf',[ 0   0.5  1 ],'Name','PS'), ...
    vname,'trimf',[ 0.5  1   1 ],'Name','PB');
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%Err
FC = addInput(FC,[-1 1],'Name','e');
FC = addFive(FC,'e');

%Err dif
FC = addInput(FC,[-1 1],'Name','ce');
FC = addFive(FC,'ce');

%Duty Cycle
FC = addOutput(FC,[-1 1],'Name','du');
FC = addFive(FC,'du');
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
outIdx = [ 1 1 2 2 3 ;   % 1 = NB
           1 2 2 3 4 ;   % 2 = NS
           2 2 3 4 4 ;   % 3 = Z
           2 3 4 4 5 ;   % 4 = PS
           3 4 4 5 5 ];  % 5 = PB

ruleList = zeros(25,5);
r = 0;
for i = 1:5          
    for j = 1:5     
        r = r + 1;
        ruleList(r,:) = [i j outIdx(i,j) 1 1];
    end
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
FC = addRule(FC, ruleList);
writeFIS(FC,'Controller');
fprintf('Controller FIS built: %d rules.\n', numel(FC.Rules));
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure('Name','Controller MFs');
subplot(3,1,1); plotmf(FC,'input',1);  title('Error (e) MFs');
subplot(3,1,2); plotmf(FC,'input',2);  title('Delta-error (ce) MFs');
subplot(3,1,3); plotmf(FC,'output',1); title('Delta-duty (du) MFs');
figure('Name','Controller Surface');
gensurf(FC);
title('Fuzzy controller surface: (e, ce) \rightarrow du');
xlabel('e'); ylabel('ce'); zlabel('du');