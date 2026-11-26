V0800 = zeros(1,12);

for i = 1:12
    field = ['A' num2str(i-1)];
    V0800(1,i) = out.(field)(10001,1);
end

I0800 = zeros(1,12);

for i = 1:12
    field = ['B' num2str(i-1)];
    I0800(1,i) = out.(field)(10001,1);
end

P0800=V0800.*I0800;

%%%%%%%%%%%%%%%%%%%%

V25800 = zeros(1,12);

for i = 1:12
    field = ['C' num2str(i-1)];
    V25800(1,i) = out.(field)(10001,1);
end

I25800 = zeros(1,12);

for i = 1:12
    field = ['D' num2str(i-1)];
    I25800(1,i) = out.(field)(10001,1);
end

P25800=V25800.*I25800;

%%%%%%%%%%%%%%%%%%%%%%


V50800 = zeros(1,12);

for i = 1:12
    field = ['E' num2str(i-1)];
    V50800(1,i) = out.(field)(10001,1);
end

I50800 = zeros(1,12);

for i = 1:12
    field = ['F' num2str(i-1)];
    I50800(1,i) = out.(field)(10001,1);
end

P50800=V50800.*I50800;

%%%%%%%%%%%%%%%%%%%%%%

V75800 = zeros(1,12);

for i = 1:12
    field = ['G' num2str(i-1)];
    V75800(1,i) = out.(field)(10001,1);
end

I75800= zeros(1,12);

for i = 1:12
    field = ['H' num2str(i-1)];
    I75800(1,i) = out.(field)(10001,1);
end

P75800=V75800.*I75800;

%%%%%%%%%%%%%%%%%%%%%%


figure
hold on

plot(V0800,P0800, 'LineWidth', 1.5)
plot(V25800,P25800, 'LineWidth', 1.5)
plot(V50800,P50800, 'LineWidth', 1.5)
plot(V75800,P75800, 'LineWidth', 1.5)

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