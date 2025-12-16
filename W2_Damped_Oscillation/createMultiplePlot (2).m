function createMultiplePlot(x,y,e,C)

[~,m] = size(x); 

% m = the number of linier equation generated from experimental variation
% n = the number of data in each variation
% C = the coefficient and constanta 
% e = standard deviati or error propagation of dependent variable 
%     to creating error bar

if size(y)~=size(x), error('x and y must be same dimension'); end

figure1=figure;

%Create axes
axes1 = axes('Parent',figure1);
hold(axes1,'on');
xp = 0:0.0001:7;

for j=1:m

% Creating Curve form Linier Regression Data

yp1 = C(j,2).*exp(-C(j,1).*xp);                               % 1
% C : Coefficient may be modified
plot(xp,yp1,'LineWidth',0.7,'LineStyle','--')
hold on

yp2 = C(j,2).*exp(-C(j,1).*xp).*cos(C(j,3).*xp);     % 2
% C : Coefficient may be modified
plot(xp,yp2,'LineWidth',1)
hold on

% Creating The Plot of Data
scatter(x(:,j),y(:,j),36,'filled','o')                      % 3
hold on

% Create error bar
errorbar(x(:,j),y(:,j),e(:,j), ...                          % 4
    'LineStyle','none','LineWidth',1)
hold on


end

% Create legend
legend( ...
    '$x_{um_1}=A_{um_1}e^{-\beta_{um_1}t}$', ... %1
    '$x_{um_1}=A_{um_1}e^{-\beta_{um_1}t}cos(\omega_{um_1} t)$', ... %2
    '$m_1$ $Medium$ $Udara$ $(um_1)$',...%3
    '$\varepsilon_{um1}$', ...%4--------------------------------------
    '$x_{um_2}=A_{um_2}e^{-\beta_{um_2}t}$', ... %1
    '$x_{um_2}=A_{um_2}e^{-\beta_{um_2}t}cos(\omega_{um_2} t)$', ... %2
    '$m_2$ $Medium$ $Udara$ $(um_2)$', ...%3
    '$\varepsilon_{um2}$', ...%4--------------------------------------
    '$x_{um_1}=A_{am_1}e^{-\beta_{am_1}t}$', ... %1
    '$x_{um_1}=A_{am_1}e^{-\beta_{am_1}t}cos(\omega_{am_1} t)$', ... %2
    '$m_1$ $Medium$ $Air$ $(am_1)$', ...%3
    '$\varepsilon_{am1}$', ...%4--------------------------------------
    '$x_{um_2}=A_{am_2}e^{-\beta_{am_2}t}$', ... %1
    '$x_{um_2}=A_{am_2}e^{-\beta_{am_2}t}cos(\omega_{am_2} t)$', ... %2
    '$m_2$ $Medium$ $Air$ $(am_2)$', ...%3
    '$\varepsilon_{am2}$', ...%4--------------------------------------
    'location','NorthEastOutside', ...
    'FontName','Times New Roman','Interpreter','latex')

% Create ylabel
ylabel('$Amplitudo$ $(m)$','FontName','Times New Roman','Interpreter','latex');

% Create xlabel
xlabel('$t (s) $','FontName','Times New Roman','Interpreter','latex');

% Set the remaining axes properties
set(axes1,'FontName','Times New Roman','TickLength',[0.015 0.025],'XGrid',...
    'on','XMinorGrid','on','XMinorTick','on','YGrid','on','YMinorGrid','on',...
    'YMinorTick','on');






