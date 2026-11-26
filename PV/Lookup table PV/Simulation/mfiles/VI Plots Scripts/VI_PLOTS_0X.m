V25200 = zeros(1,12);

for i = 1:12
    field = ['A' num2str(i-1)];
    V25200(1,i) = out.(field)(10001,1);
end

I25200 = zeros(1,12);

for i = 1:12
    field = ['B' num2str(i-1)];
    I25200(1,i) = out.(field)(10001,1);
end

P25200=V25200.*I25200;

%%%%%%%%%%%%%%%%%%%%

V25400 = zeros(1,12);

for i = 1:12
    field = ['C' num2str(i-1)];
    V25400(1,i) = out.(field)(10001,1);
end

I25400 = zeros(1,12);

for i = 1:12
    field = ['D' num2str(i-1)];
    I25400(1,i) = out.(field)(10001,1);
end

P25400=V25400.*I25400;

%%%%%%%%%%%%%%%%%%%%%%


V25600 = zeros(1,12);

for i = 1:12
    field = ['E' num2str(i-1)];
    V25600(1,i) = out.(field)(10001,1);
end

I25600 = zeros(1,12);

for i = 1:12
    field = ['F' num2str(i-1)];
    I25600(1,i) = out.(field)(10001,1);
end

P25600=V25600.*I25600;

%%%%%%%%%%%%%%%%%%%%%%

V25800 = zeros(1,12);

for i = 1:12
    field = ['G' num2str(i-1)];
    V25800(1,i) = out.(field)(10001,1);
end

I25800 = zeros(1,12);

for i = 1:12
    field = ['H' num2str(i-1)];
    I25800(1,i) = out.(field)(10001,1);
end

P25800=V25800.*I25800;

%%%%%%%%%%%%%%%%%%%%%%


V251000 = zeros(1,12);

for i = 1:12
    field = ['i' num2str(i-1)];
    V251000(1,i) = out.(field)(10001,1);
end

I251000 = zeros(1,12);

for i = 1:12
    field = ['j' num2str(i-1)];
    I251000(1,i) = out.(field)(10001,1);
end

P251000=V251000.*I251000;

% ---- Power plot ----
figure
hold on

plot(V25200,P25200, 'LineWidth', 1.5)
plot(V25400,P25400, 'LineWidth', 1.5)
plot(V25600,P25600, 'LineWidth', 1.5)
plot(V25800,P25800, 'LineWidth', 1.5)
plot(V251000,P251000, 'LineWidth', 1.5)

hold off
xlabel('Voltage (V)')
ylabel('Power (W)')
grid on

% ---- Current plot ----
figure
hold on

plot(V25200, I25200, 'LineWidth', 1.5)
plot(V25400, I25400, 'LineWidth', 1.5)
plot(V25600, I25600, 'LineWidth', 1.5)
plot(V25800, I25800, 'LineWidth', 1.5)
plot(V251000,I251000, 'LineWidth', 1.5)

hold off
xlabel('Voltage (V)')
ylabel('Current (A)')
grid on