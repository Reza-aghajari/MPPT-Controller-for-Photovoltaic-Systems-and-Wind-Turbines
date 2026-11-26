clc;
clear;
close all;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
rng(1)

G = [200
200
200
200
400
400
400
400
600
600
600
600
800
800
800
800
1000
1000
1000
1000];

T = [0
25
50
75
0
25
50
75
0
25
50
75
0
25
50
75
0
25
50
75];

Vmp = [39.87
36.39
31.8
27.87
40.45
36.5
32.56
28.68
40.58
36.66
31.78
28.99
40.49
36.66
32.82
29.03
40.36
36.53
32.97
29.08];
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
inputs = [G'; T'];
targets = Vmp';
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
hiddenLayerSize = 10;
net = fitnet(hiddenLayerSize,'trainbr');
net.divideFcn = 'dividerand';
net.divideParam.trainRatio = 0.80;
net.divideParam.valRatio = 0.00;
net.divideParam.testRatio = 0.20;
net.inputs{1}.processFcns = {'removeconstantrows','mapminmax'};
net.outputs{2}.processFcns = {'removeconstantrows','mapminmax'};
net.performFcn = 'mse';
net.trainParam.epochs = 100;
net.trainParam.min_grad = 1e-10;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
[net,tr] = train(net,inputs,targets);
output = net(inputs);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
error = targets - output;
RMSE = sqrt(mean(error.^2));
trainTargets = targets(:,tr.trainInd);
trainOutput = output(:,tr.trainInd);
trainRMSE = sqrt(mean((trainTargets-trainOutput).^2));
testTargets = targets(:,tr.testInd);
testOutput = output(:,tr.testInd);
testRMSE = sqrt(mean((testTargets-testOutput).^2));
R2train = 1 - sum((trainTargets-trainOutput).^2)/sum((trainTargets-mean(trainTargets)).^2);
R2test = 1 - sum((testTargets-testOutput).^2)/sum((testTargets-mean(testTargets)).^2);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
disp(['Overall RMSE = ',num2str(RMSE)])
disp(['Train RMSE = ',num2str(trainRMSE)])
disp(['Test RMSE = ',num2str(testRMSE)])
disp(['Train R2 = ',num2str(R2train)])
disp(['Test R2 = ',num2str(R2test)])
figure
plotregression(testTargets,testOutput)
figure
plotperform(tr)
figure
plot(targets,'b-o','LineWidth',2)
hold on
plot(output,'r-*','LineWidth',2)
grid on
xlabel('Sample Number')
ylabel('V_{MP}')
legend('Actual','ANN')
title('ANN Prediction')
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
save ANN_MPPT.mat net
gensim(net)