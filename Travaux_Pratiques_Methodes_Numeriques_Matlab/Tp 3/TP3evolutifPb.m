function [u]=TP3()
clc;
clear all;
close all;
%nx=50;                %Number of steps in space(x)
%nt=50;                %Number of time steps 
dt=0.1;              %pas en temp
c=1;                %coeficien
%dx=0.1;          %pas en espace
%x=-1:dx:1;       %intervale de x (-5,5)
x = linspace(0,1,9);
dx = x(2)-x(1);
t=0:dt:1;
nt=length(t);
nx=length(x);  %longeur de x
u=zeros(1,nx);        %initialisation a 0 de u
un=zeros(1,nx);       %initialisation a 0 de un
%%
%condition initiale
u(5) = 1;
%for i=1:nx
%    if ((1<x(i))||(x(i)<-1))
%        u(i)=0;
%    elseif ((x(i)<=0)&&(x(i)>=-1))
%        u(i)=1+x(i);
%    else
%        u(i)=1-x(i);
%    end
%end
%%
%Evaluation etape par etape
%i=2:nx-1;
for it=0:nt
    un=u;
    for i=2:nx-1
        h=plot(x,u);       %plot
        hold on
        axis([-5 10 0 3])
        title({['1-D lineaire convection']})%,num2str(c),' and CFL (\sigma) = ',num2str(sigma)];['time(\itt) = ',num2str(dt*it)]})
        xlabel('cordonné spatiale (x) \rightarrow')
        ylabel('la valeur de (u) \rightarrow')
        drawnow;
        refreshdata
        pause(0.01)
        %
        disp('Schema explicite avancé en temps et en espace');
        %u(i)=un(i-1)*(1+c*dt/dx^2)-(c*dt/dx^2)*un(i);
        u(i)=un(i-1)*(c*dt/dx^2)+(1-2*c*dt/dx^2)*un(i)+un(i+1)*(c*dt/dx^2);
    end
end
disp(u)
%figure;
plot(x,u,'--r','LineWidth',2);
xlabel('cordonne spatiale');
ylabel('valeur de u');
drawnow
refreshdata
    
    
    
    