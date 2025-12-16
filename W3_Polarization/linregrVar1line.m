function [a, r2, r] = linregrVar1line(x,y,e)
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
%calculating the coefficient of linier regression
disp('     a(1)      a(2)      r^2       r  ')
sx = sum(x(:,6));
sy = sum(y(:,6));
sx2 = sum(x(:,6).*x(:,6)); 
sxy = sum(x(:,6).*y(:,6)); 
sy2 = sum(y(:,6).*y(:,6));
a(1) = (n*sxy-sx*sy)/(n*sx2-sx^2);
a(2) = sy/n-a(1)*sx/n;
r2 = ((n*sxy-sx*sy)/sqrt(n*sx2-sx^2)/sqrt(n*sy2-sy^2))^2;
r = (n*sxy-sx*sy)/sqrt(n*sx2-sx^2)/sqrt(n*sy2-sy^2);

% Creating The Best Fit Line of each regression
yp = a(1)*xp+a(2); % y = mx +c --> yp = a(1)*xp + a(2), 
plot(xp,yp,'LineWidth',1)
hold on
disp([a(1) a(2) r2 r])

for j=1:m
% Creating The Plot of Data
scatter(x(:,j),y(:,j),36,'o')
hold on
end

% Create error bar
errorbar(x(:,6),y(:,6),e(:,1),'LineStyle','none','LineWidth',1,'Color','k')
hold on

% Create legend
legend('', ... % There is no need the regression line legend to be displayed
    '$\alpha$ $I$', ... % legend of Var1
    '$\alpha$ $II$', ... % legend of Var2
    '$\alpha$ $III$', ... % legend of Var3
    '$\alpha$ $IV$',... % legend of Var4
    '$\alpha$ $V$',... % legend of Var5
    '$\bar \alpha$', ...
    '', ...  % There is no need error bar legend to be displayed
    'location','SouthEast', ...
    'FontName','Times New Roman','Interpreter','latex')

% Create ylabel
ylabel('$Sudut$ $Rotasi$ $\alpha$ $(^\circ)$','FontName','Times New Roman','Interpreter','latex');

% Create xlabel
xlabel('$Konsentrasi$ $C$ $(g/ml)$','FontName','Times New Roman','Interpreter','latex');

% Set the remaining axes properties
set(axes1,'FontName','Times New Roman','TickLength',[0.015 0.025],'XGrid',...
    'on','XMinorGrid','on','XMinorTick','on','YGrid','on','YMinorGrid','on',...
    'YMinorTick','on');






