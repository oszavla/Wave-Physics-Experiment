function [a, r2] = linregr(x,y,e)
%% linregr: Linear Regression Curve Fitting
% [a, r2] = linregr(x,y): Least squares fit of straight
% line to data by solving the normal equations
% input:
% x = independent variable
% y = dependent variable
% e = error of dependent variable (standard deviation or error propagation)
% output:
% a = vector of slope, a(1), and intercept, a(2)
% r2 = coefficient of determination
% plotting

n = length(x);
if length(y)~=n, error('x and y must be same length'); end
x = x(:); y = y(:); % convert to column vectors
sx = sum(x);
sy = sum(y);
sx2 = sum(x.*x); 
sxy = sum(x.*y); 
sy2 = sum(y.*y);
a(1) = (n*sxy-sx*sy)/(n*sx2-sx^2);
a(2) = sy/n-a(1)*sx/n;
r2 = ((n*sxy-sx*sy)/sqrt(n*sx2-sx^2)/sqrt(n*sy2-sy^2))^2;
disp([a(1) a(2) r2])


%% Creating The Plot of Data and Best Fit Line
figure1=figure;

%Create axes
axes1 = axes('Parent',figure1);
hold(axes1,'on');

xp = linspace(min(x),max(x),2);
yp = a(1)*xp+a(2); % y = mx +c --> yp = a(1)*xp + a(2), 
plot(xp,yp,'Color','k','LineWidth',0.5)
hold on
scatter(x,y,18,'filled','o','ColorVariable','k')
hold on

% Create error bar
errorbar(x,y,e,'LineStyle','none','Color','k','LineWidth',1)

% Create ylabel
ylabel('$sin(\theta_r)$','FontName','Times New Roman','Interpreter','latex');

% Create xlabel
xlabel('$sin(\theta_i)$','FontName','Times New Roman','Interpreter','latex');

% Set the remaining axes properties
set(axes1,'FontName','Times New Roman','TickLength',[0.015 0.025],...
    'XMinorTick','on','YGrid','on','YMinorGrid','on','YMinorTick','on');


