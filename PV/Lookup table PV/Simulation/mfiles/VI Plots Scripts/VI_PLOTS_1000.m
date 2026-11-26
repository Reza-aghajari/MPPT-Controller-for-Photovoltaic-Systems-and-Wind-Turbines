V01000 = zeros(1,12);

for i = 1:12
    field = ['A' num2str(i-1)];
    V01000(1,i) = out.(field)(10001,1);
end

I01000 = zeros(1,12);

for i = 1:12
    field = ['B' num2str(i-1)];
    I01000(1,i) = out.(field)(10001,1);
end

P01000=V01000.*I01000;

%%%%%%%%%%%%%%%%%%%%

V251000 = zeros(1,12);

for i = 1:12
    field = ['C' num2str(i-1)];
    V251000(1,i) = out.(field)(10001,1);
end

I251000 = zeros(1,12);

for i = 1:12
    field = ['D' num2str(i-1)];
    I251000(1,i) = out.(field)(10001,1);
end

P251000=V251000.*I251000;

%%%%%%%%%%%%%%%%%%%%%%


V501000 = zeros(1,12);

for i = 1:12
    field = ['E' num2str(i-1)];
    V501000(1,i) = out.(field)(10001,1);
end

I501000 = zeros(1,12);

for i = 1:12
    field = ['F' num2str(i-1)];
    I501000(1,i) = out.(field)(10001,1);
end

P501000=V501000.*I501000;

%%%%%%%%%%%%%%%%%%%%%%

V751000x = zeros(1,12);

for i = 1:12
    field = ['G' num2str(i-1)];
    V751000x(1,i) = out.(field)(10001,1);
end

I751000x = zeros(1,12);

for i = 1:12
    field = ['H' num2str(i-1)];
    I751000x(1,i) = out.(field)(10001,1);
end

P751000x=V751000x.*I751000x;

%%%%%%%%%%%%%%%%%%%%%%


V751000x = zeros(1,12);

for i = 1:12
    field = ['i' num2str(i-1)];
    V751000x(1,i) = out.(field)(10001,1);
end

I751000x = zeros(1,12);

for i = 1:12
    field = ['j' num2str(i-1)];
    I751000x(1,i) = out.(field)(10001,1);
end

P751000x=V751000x.*I751000x;

%%%%%%%%%%%%%%%%%%%%%%
figure
hold on

plot(V01000,I01000, 'LineWidth', 1.5)
plot(V251000,I251000, 'LineWidth', 1.5)
plot(V501000,I501000, 'LineWidth', 1.5)
plot(V751000,I751000, 'LineWidth', 1.5)
plot(V751000x,I751000x, 'LineWidth', 1.5)


%{
plot(V01000, I01000, 'LineWidth', 1.5)
plot(V251000, I251000, 'LineWidth', 1.5)
plot(V501000, I501000, 'LineWidth', 1.5)
plot(V751000x, I751000x, 'LineWidth', 1.5)
%}


hold off

xlabel('Voltage (V)')
ylabel('Power (W)')
legend({})
grid on