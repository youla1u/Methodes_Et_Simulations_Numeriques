function [u,u_exact,x,t] = TP3Resolution()
% discretisation spacial
dx = 0.1;
x = -5:dx:5;
x = x';
nx=length(x);
% discretisation en temporelle
dt = 0.1;
t_0=0;
t_f=10;
t = t_0:dt:t_f;
nt=length(t);
a =-1/2;
% c'est la valeur a lamda qui doit etre inferieur à 1 
mu = a*dt/dx;

% initialisation de u et uo
u = zeros(nt,nx);
uo=zeros(1,nx);
%definition de uo qui se trouve etre en intervalle
for i=1:nx
    if ((1<x(i))||(x(i)<-1))
        uo(i)=0;
    elseif ((x(i)<=0)&&(x(i)>=-1))
        uo(i)=1+x(i);
    else
        uo(i)=1-x(i);
    end
end
u(1,:) = uo;
u_exact(1,:) = u(1,:);
for j=1:nt-1
    for k=2:nx
        u(j+1,k) = u(j,k)+mu*(u(j,k)-u(j,k-1));
        if (1<x(k)-a*t(j+1)|| x(k)-a*t(j+1)<-1)
             u_exact(j+1,k)=0;
        elseif (0>=x(k)-a*t(j+1) && x(k)-a*t(j+1)<=-1)
             u_exact(j+1,k)=1+x(k)-a*t(j+1);
        else
            u_exact(j+1,k)=1-x(k)+a*t(j+1);
        end 
    end
end
figure;
%erreur = norm(u'-u_exact, 2)/norm(u', 2)
surf(t,x,u','EdgeColor','none');
title('2-D equation de convection solution numerique')
xlabel('cordonnee temporel (t) \rightarrow')
ylabel('{\leftarrow} cordonnee Spatial  (x)')
zlabel('Solution profile (u) \rightarrow')
surf(t,x,u_exact','EdgeColor','none');
%shading interp
title('2-D equation de convection solution exact')
%hold on;
%title('2-D equation de convection solution numerique')
xlabel('cordonnee temporel (t) \rightarrow')
ylabel('{\leftarrow} cordonnee Spatial  (x)')
zlabel('Solution profile (u) \rightarrow')
