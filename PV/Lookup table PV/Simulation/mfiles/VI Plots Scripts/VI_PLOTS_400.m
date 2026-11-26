V0400 = zeros(1,12);

for i = 1:12
    field = ['A' num2str(i-1)];
    V0400(1,i) = out.(field)(10001,1);
end

I0400 = zeros(1,12);

for i = 1:12
    field = ['B' num2str(i-1)];
    I0400(1,i) = out.(field)(10001,1);
end

P0400=V0400.*I0400;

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


V50400 = zeros(1,12);

for i = 1:12
    field = ['E' num2str(i-1)];
    V50400(1,i) = out.(field)(10001,1);
end

I50400 = zeros(1,12);

for i = 1:12
    field = ['F' num2str(i-1)];
    I50400(1,i) = out.(field)(10001,1);
end

P50400=V50400.*I50400;

%%%%%%%%%%%%%%%%%%%%%%

V75400 = zeros(1,12);

for i = 1:12
    field = ['G' num2str(i-1)];
    V75400(1,i) = out.(field)(10001,1);
end

I75400 = zeros(1,12);

for i = 1:12
    field = ['H' num2str(i-1)];
    I75400(1,i) = out.(field)(10001,1);
end

P75400=V75400.*I75400;

%%%%%%%%%%%%%%%%%%%%%%


figure
hold on

plot(V0400,P0400, 'LineWidth', 1.5)
plot(V25400,P25400, 'LineWidth', 1.5)
plot(V50400,P50400, 'LineWidth', 1.5)
plot(V75400,P75400, 'LineWidth', 1.5)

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