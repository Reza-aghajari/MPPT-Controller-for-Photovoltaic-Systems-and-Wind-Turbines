clc; clear; close all;

%% -------------------------
% Input:  Popt (pu)
% Output: omega_opt (pu)
% --------------------------
omega = [1.08 1.15 1.20 1.25 1.32 1.38 1.44 ...
         0.60 0.66 0.72 0.79 0.84 0.90 0.96 1.02 ...
         1.49 1.41 1.32 1.19 0.54]';

Popt  = [0.435 0.530 0.605 0.685 0.815 0.935 1.067 ...
         0.063 0.085 0.117 0.157 0.193 0.243 0.295 0.360 ...
         1.185 1.000 0.815 0.590 0.042]';

% X: input, T: target (note the direction you requested)
X = Popt';      % 1xN
T = omega';     % 1xN

%% -------------------------
% 2) Normalization
% --------------------------
[Xn, psX] = mapminmax(X,-1,1);    % normalize to [-1, 1]
[Tn, psT] = mapminmax(T,-1,1);

%% -------------------------
% 3) Network definition (3 layers: input - hidden - output)
% Hidden neurons = 5
% Transfer functions: hidden=tansig, output=purelin
% (Input layer is linear by nature; we keep output purelin explicitly)
% --------------------------
hiddenSize = 5;
net = fitnet(hiddenSize, 'trainlm');

% Data split
net.divideFcn = 'dividerand';
net.divideParam.trainRatio = 0.70;
net.divideParam.valRatio   = 0.15;
net.divideParam.testRatio  = 0.15;

% Transfer functions
net.layers{1}.transferFcn = 'tansig';  % hidden
net.layers{2}.transferFcn = 'purelin'; % output

% Optional: for reproducibility
rng(1);

%% -------------------------
% 4) Train
% --------------------------
[net, tr] = train(net, Xn, Tn);

%% -------------------------
% 5) Predict (normalized -> denormalized)
% --------------------------
Yn = net(Xn);                              % normalized output
Y  = mapminmax('reverse', Yn, psT);        % back to pu

% Also get true targets in original scale
T_true = T;
Y_pred = Y;

%% -------------------------
% 6) Indices for train/val/test
% --------------------------
idxTr  = tr.trainInd;
idxVal = tr.valInd;
idxTe  = tr.testInd;

%% -------------------------
% 7) Metrics: RMSE and MAPE
% --------------------------
rmse = @(yhat,y) sqrt(mean((yhat - y).^2));
mape = @(yhat,y) mean(abs((yhat - y)./y)) * 100;  % percent

% NOTE about MAPE:
% Here omega values are nonzero, so safe. (If targets could be 0, need epsilon.)

RMSE_train = rmse(Y_pred(idxTr),  T_true(idxTr));
RMSE_val   = rmse(Y_pred(idxVal), T_true(idxVal));
RMSE_test  = rmse(Y_pred(idxTe),  T_true(idxTe));
RMSE_all   = rmse(Y_pred,         T_true);

MAPE_train = mape(Y_pred(idxTr),  T_true(idxTr));
MAPE_val   = mape(Y_pred(idxVal), T_true(idxVal));
MAPE_test  = mape(Y_pred(idxTe),  T_true(idxTe));
MAPE_all   = mape(Y_pred,         T_true);

fprintf('\n===== Results (Predict omega_opt from Popt) =====\n');
fprintf('RMSE  Train: %.6f pu\n', RMSE_train);
fprintf('RMSE  Val  : %.6f pu\n', RMSE_val);
fprintf('RMSE  Test : %.6f pu\n', RMSE_test);
fprintf('RMSE  All  : %.6f pu\n\n', RMSE_all);

fprintf('MAPE  Train: %.3f %%\n', MAPE_train);
fprintf('MAPE  Val  : %.3f %%\n', MAPE_val);
fprintf('MAPE  Test : %.3f %%\n', MAPE_test);
fprintf('MAPE  All  : %.3f %%\n', MAPE_all);

%% -------------------------
% 8) Plots (optional but useful for report)
% --------------------------
figure('Name','Performance'); plotperform(tr);

figure('Name','Regression - All');
plotregression(T_true, Y_pred, 'All Data');

figure('Name','Prediction vs Target');
plot(T_true, 'bo', 'LineWidth', 1.5); hold on;
plot(Y_pred, 'r*'); grid on;
xlabel('Sample'); ylabel('\omega_{opt} (pu)');
legend('Target','ANN Output');
title('ANN: \omega_{opt} predicted from P_{opt}');

figure('Name','Error Histogram');
ploterrhist(T_true - Y_pred);
