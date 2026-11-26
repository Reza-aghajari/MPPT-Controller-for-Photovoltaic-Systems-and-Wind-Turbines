V0600 = zeros(1,12);

for i = 1:12
    field = ['A' num2str(i-1)];
    V0600(1,i) = out.(field)(10001,1);
end

I0600 = zeros(1,12);

for i = 1:12
    field = ['B' num2str(i-1)];
    I0600(1,i) = out.(field)(10001,1);
end

P0600=V0600.*I0600;

%%%%%%%%%%%%%%%%%%%%

V25600 = zeros(1,12);

for i = 1:12
    field = ['C' num2str(i-1)];
    V25600(1,i) = out.(field)(10001,1);
end

I25600 = zeros(1,12);

for i = 1:12
    field = ['D' num2str(i-1)];
    I25600(1,i) = out.(field)(10001,1);
end

P25600=V25600.*I25600;

%%%%%%%%%%%%%%%%%%%%%%


V50600 = zeros(1,12);

for i = 1:12
    field = ['E' num2str(i-1)];
    V50600(1,i) = out.(field)(10001,1);
end

I50600 = zeros(1,12);

for i = 1:12
    field = ['F' num2str(i-1)];
    I50600(1,i) = out.(field)(10001,1);
end

P50600=V50600.*I50600;

%%%%%%%%%%%%%%%%%%%%%%

V75600 = zeros(1,12);

for i = 1:12
    field = ['G' num2str(i-1)];
    V75600(1,i) = out.(field)(10001,1);
end

I75600 = zeros(1,12);

for i = 1:12
    field = ['H' num2str(i-1)];
    I75600(1,i) = out.(field)(10001,1);
end

P75600=V75600.*I75600;

%%%%%%%%%%%%%%%%%%%%%%


figure
hold on

plot(V0600,P0600, 'LineWidth', 1.5)
plot(V25600,P25600, 'LineWidth', 1.5)
plot(V50600,P50600, 'LineWidth', 1.5)
plot(V75600,P75600, 'LineWidth', 1.5)

%{
plot(V01000, I01000, 'LineWidth', 1.5)
plot(V251000, I251000, 'LineWidth', 1.5)
plot(V501000, I501000, 'LineWidth', 1.5)
plot(V751000, I751000, 'LineWidth', 1.5)
%}


hold off

xlabel('Voltage (V)')
ylabel('Power (W)')
legend({})
grid on