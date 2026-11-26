V0200 = zeros(1,12);

for i = 1:12
    field = ['A' num2str(i-1)];
    V0200(1,i) = out.(field)(10001,1);
end

I0200 = zeros(1,12);

for i = 1:12
    field = ['B' num2str(i-1)];
    I0200(1,i) = out.(field)(10001,1);
end

P0200=V0200.*I0200;

%%%%%%%%%%%%%%%%%%%%

V0400 = zeros(1,12);

for i = 1:12
    field = ['C' num2str(i-1)];
    V0400(1,i) = out.(field)(10001,1);
end

I0400 = zeros(1,12);

for i = 1:12
    field = ['D' num2str(i-1)];
    I0400(1,i) = out.(field)(10001,1);
end

P0400=V0400.*I0400;

%%%%%%%%%%%%%%%%%%%%%%


V0600 = zeros(1,12);

for i = 1:12
    field = ['E' num2str(i-1)];
    V0600(1,i) = out.(field)(10001,1);
end

I0600 = zeros(1,12);

for i = 1:12
    field = ['F' num2str(i-1)];
    I0600(1,i) = out.(field)(10001,1);
end

P0600=V0600.*I0600;

%%%%%%%%%%%%%%%%%%%%%%

V0800 = zeros(1,12);

for i = 1:12
    field = ['G' num2str(i-1)];
    V0800(1,i) = out.(field)(10001,1);
end

I0800 = zeros(1,12);

for i = 1:12
    field = ['H' num2str(i-1)];
    I0800(1,i) = out.(field)(10001,1);
end

P0800=V0800.*I0800;

%%%%%%%%%%%%%%%%%%%%%%


V01000 = zeros(1,12);

for i = 1:12
    field = ['i' num2str(i-1)];
    V01000(1,i) = out.(field)(10001,1);
end

I01000 = zeros(1,12);

for i = 1:12
    field = ['j' num2str(i-1)];
    I01000(1,i) = out.(field)(10001,1);
end

P01000=V01000.*I01000;

%%%%%%%%%%%%%%%%%%%%%%
figure
hold on
%{
plot(V0200,P0200, 'LineWidth', 1.5)
plot(V0400,P0400, 'LineWidth', 1.5)
plot(V0600,P0600, 'LineWidth', 1.5)
plot(V0800,P0800, 'LineWidth', 1.5)
plot(V01000,P01000, 'LineWidth', 1.5)
%}
plot(V0200, I0200, 'LineWidth', 1.5)
plot(V0400, I0400, 'LineWidth', 1.5)
plot(V0600, I0600, 'LineWidth', 1.5)
plot(V0800, I0800, 'LineWidth', 1.5)
plot(V01000,I01000, 'LineWidth', 1.5)

hold off

xlabel('Voltage (V)')
ylabel('Power (W)')
legend({})
grid on