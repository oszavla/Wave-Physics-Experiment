function [a, r2, r] = linregrVar(x,y,e)
%% linregr: Linear Regression Curve Fitting with Variation Data
% [a, r2] = linregr(x,y): Least squares fit of straight
% line to data by solving the normal equations
% input:
% x = independent variable
% y = dependent variable
% e = error of dependent variable y (standard deviation or error propagation)
% output:
% a = vector of slope, a(1), and intercept, a(2)
% r2 = coefficient of determination
% r = coefficient of correlation
% plotting

[n,m] = size(x); 
% m = the number of linier equation generated from experimental variation
% n = the number of data
if size(y)~=size(x), error('x and y must be same dimension'); end

figure1=figure;

%Create axes
axes1 = axes('Parent',figure1);
hold(axes1,'on');
xp = linspace(min(min(x)),max(max(x)),2);
disp('          a(1)                a(2)                  r2                r           ')

%calculating the coefficient of linier regression
for j=1:m
sx = sum(x(:,j));
sy = sum(y(:,j));
sx2 = sum(x(:,j).*x(:,j)); 
sxy = sum(x(:,j).*y(:,j)); 
sy2 = sum(y(:,j).*y(:,j));
a(1) = (n*sxy-sx*sy)/(n*sx2-sx^2);
a(2) = sy/n-a(1)*sx/n;
r2 = ((n*sxy-sx*sy)/sqrt(n*sx2-sx^2)/sqrt(n*sy2-sy^2))^2;
r = (n*sxy-sx*sy)/sqrt(n*sx2-sx^2)/sqrt(n*sy2-sy^2);

fprintf('  %6.15f  %6.15f  %6.15f  %6.15f\n',a(1),a(2),r2,r)

% Creating The Best Fit Line of each regression
yp = a(1)*xp+a(2); % y = mx +c --> yp = a(1)*xp + a(2), 
plot(xp,yp,'LineWidth',1)
hold on

% Creating The Plot of Data
scatter(x(:,j),y(:,j),20,'o')
hold on

% Create error bar
errorbar(x(:,j),y(:,j),e(:,j),'LineStyle','none','LineWidth',1,'color','k')
hold on
end

% Create legend
legend( ...
    '', ... %Not necessary creating legend for straight line
    '$Tali$ $I$', ... %Var1
    '', ... %Not necessary creating legend for error bar
    '', ... %Not necessary creating legend for straight line
    '$Tali$ $II$', ...%Var2
    '', ... %Not necessary creating legend for error bar
    '', ... %Not necessary creating legend for straight line
    '$Tali$ $III$', ... %Var3
    '', ... %Not necessary creating legend for error bar
    '', ... %Not necessary creating legend for straight line
    '$Tali$ $IV$', ... %Var4
    '', ... %Not necessary creating legend for error bar
    'location','SouthWest', ...
    'FontName','Times New Roman','Interpreter','latex')

title('$L=1.25$ $m$','FontName','Times New Roman','Interpreter','latex')
% Create ylabel
ylabel('$v^2$ $(m^2/s^2)$','FontName','Times New Roman','Interpreter','latex');

% Create xlabel
xlabel('$T$ $(N)$','FontName','Times New Roman','Interpreter','latex');

% Set the remaining axes properties
set(axes1,'FontName','Times New Roman','TickLength',[0.015 0.025],'XGrid',...
    'on','XMinorGrid','on','XMinorTick','on','YGrid','on','YMinorGrid','on',...
    'YMinorTick','on');






