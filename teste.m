turn = 2*pi;
theta = 0:turn/100:turn;
r = 4;
x = r*cos(theta);
y = r*sin(theta);

figure;
plot(x,y);
grid;