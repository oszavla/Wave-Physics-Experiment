function createSubPlot(x,y,e,C)

[n,m] = size(x); 

% m = the number of linier equation generated from experimental variation
% n = the number of data in each variation
% C = the coefficient and constanta 
% e = standard deviati or error propagation of dependent variable 
%     to creating error bar

if size(y)~=size(x), error('x and y must be same dimension'); end

xp = linspace(0,8,1000);
yp1=zeros;
yp2=zeros;
yp3=zeros;
for j=1:m
    for i=1:1000
        yp1(i,j) = C(j,2).*exp(-C(j,1).*xp(i));                       
        yp2(i,j) = C(j,2).*exp(-C(j,1).*xp(i)).*cos(C(j,3).*xp(i));  
        yp3(i,j) = C(j,5).*exp(-C(j,4).*xp(i)).*cos(C(j,3).*xp(i));  
    end
end

subplot1=subplot(2,2,1);
    subplot (2,2,1), plot(xp,yp1(:,1),'LineWidth',0.8,'LineStyle','--','Color','b'), title('$m_1$ $Udara$','FontName','Times New Roman','Interpreter','latex')
    hold on
    subplot (2,2,1), plot(xp,yp2(:,1),'LineWidth',1,'Color','k')
    hold on
    subplot (2,2,1), plot(xp,yp3(:,1),'LineWidth',1,'Color','k','LineStyle',':')
    hold on
    subplot (2,2,1), scatter(x(:,1),y(:,1),20,'filled','o','g')                  
    hold on
    subplot (2,2,1), errorbar(x(:,1),y(:,1),e(:,1), ...                         
    'LineStyle','none','LineWidth',1,'Color','k')
    hold on
set(subplot1,'FontName','Times New Roman','TickLabelInterpreter','latex');  

subplot2=subplot(2,2,2);
    subplot (2,2,2), plot(xp,yp1(:,2),'LineWidth',0.7,'LineStyle','--','Color','b'), title('$m_2$ $Udara$','FontName','Times New Roman','Interpreter','latex')
    hold on
    subplot (2,2,2), plot(xp,yp2(:,2),'LineWidth',1,'Color','k')
    hold on
    subplot (2,2,2), plot(xp,yp3(:,2),'LineWidth',1,'Color','k','LineStyle',':')
    hold on
    subplot (2,2,2), scatter(x(:,2),y(:,2),20,'filled','o','g')                  
    hold on
    subplot (2,2,2), errorbar(x(:,2),y(:,2),e(:,2), ...                         
    'LineStyle','none','LineWidth',1,'Color','k')
    hold on
 set(subplot2,'FontName','Times New Roman','TickLabelInterpreter','latex');  

 subplot3=subplot(2,2,3);
    subplot (2,2,3), plot(xp,yp1(:,3),'LineWidth',0.7,'LineStyle','--','Color','b'), title('$m_1$ $Air$','FontName','Times New Roman','Interpreter','latex')
    hold on
    subplot (2,2,3), plot(xp,yp2(:,3),'LineWidth',1,'Color','k')
    hold on
    subplot (2,2,3), plot(xp,yp3(:,3),'LineWidth',1,'Color','k','LineStyle',':')
    hold on
    subplot (2,2,3), scatter(x(:,3),y(:,3),20,'filled','o','g')                  
    hold on
    subplot (2,2,3), errorbar(x(:,3),y(:,3),e(:,3), ...                         
    'LineStyle','none','LineWidth',1,'Color','k')
    hold on
set(subplot3,'FontName','Times New Roman','TickLabelInterpreter','latex');  

subplot4=subplot(2,2,4);
    subplot (2,2,4), plot(xp,yp1(:,4),'LineWidth',0.7,'LineStyle','--','Color','b'), title('$m_2$ $Air$','FontName','Times New Roman','Interpreter','latex')
    hold on
    subplot (2,2,4), plot(xp,yp2(:,4),'LineWidth',1,'Color','k')
    hold on
    subplot (2,2,4), plot(xp,yp3(:,4),'LineWidth',1,'Color','k','LineStyle',':')
    hold on
    subplot (2,2,4), scatter(x(:,4),y(:,4),20,'filled','o','g')                  
    hold on
    subplot (2,2,4), errorbar(x(:,4),y(:,4),e(:,4), ...                         
    'LineStyle','none','LineWidth',1,'Color','k')
    hold on
set(subplot4,'FontName','Times New Roman','TickLabelInterpreter','latex');  









