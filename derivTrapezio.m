# arthur moreira de oliveira | 205B
x = 0:0.1:10;
inp = input("digite a função escolhida (1, 2 ou 3): ");

f1 = @(x) (3.*x.^2) - (2.*x) + 3;
f2 = @(x) x - 5;
f3 = @(x) (9.*x.^4) + 1;
y = 0;

if inp == 1
    y = f1(x);
elseif inp == 2
    y = f2(x);
elseif inp == 3
    y = f3(x);
else
    disp("entrada inválida");
    return
endif

area = trapz(x, y);
printf("Área aproximada pelo método dos trapézios: %.4f\n", area);

figure;
plot(x, y, 'b', 'LineWidth', 2);
hold on;
grid on;
xlabel('x');
ylabel('f(x)');

for i = 1:length(x)-1
    x_trap = [x(i), x(i), x(i+1), x(i+1)];
    y_trap = [0, y(i), y(i+1), 0];
    fill(x_trap, y_trap, 'r', 'FaceAlpha', 0.3);
endfor
