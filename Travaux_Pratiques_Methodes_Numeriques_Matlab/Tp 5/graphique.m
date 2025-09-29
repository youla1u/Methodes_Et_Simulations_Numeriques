function [Error_u,som] = graphique(N,U) % fichier de type fonction renvoie l'erreur Error_u

%function ufunct
ufunct = inline('x*(1-x)*y*(1-y)/2', 'x', 'y');
%ufunct = inline('sin(pi*x)*sin(pi*y)', 'x', 'y');

% Détermination des pas de discrétisations suivant x et y

h = 1/N;
k = 1/N;

m = 0;
for i = 1:N %  calcul de u analytique à l'intérieur du domaine
     for j = 1:N
         m = m + 1;
         u(m) = ufunct(i*h,j*k) ;
     end
end

%nombre sommet au bord du domaine
nbsext = 2*(N+2) + N*2;

%valeur de u analytique aux bord du domaine
ugam(1:nbsext) = 0.0;

disp(u)
u = [u,ugam]';

ugam = ugam';
U = [U ; ugam]

%evaluation of the error 
err = norm(u-U,2)/norm(u,2); %erreur relative en norme l 2
Error_u = 100*err;
%Error_u = err;
%err = norm(u-U,inf)/norm(u,inf);% erreur relative en norme l infini
%Error_u = 100*err;

e = u-U;
som = 0;
for i = 1:N
    for j = 1:N
        e1 = e(i*N+j) - e((i-1)*N+j);
        e2 = e((i-1)*N+j+1) - e((i-1)*N+j);
        som = som + e1^2 + e2^2;
    end
end
som = sqrt(som);


%representation
%Nombre de sommet du maillage
nbsom = N^2 + nbsext;

x(1:2,1:nbsom) = 0.0;
m = 0;
%Coordonnées des points intérieurs du domaine
for i = 1:N 
    for j = 1:N
        m      = m + 1;
        x(1,m) = i*h; %1er coordonée du sommet m
        x(2,m) = j*k; %2em coordonée du sommet m
    end
end

%coordonées des points suivant l'axe des abcisses avec y = 0 en partant du
%point (0,0)
for i = 1:N+2
    m      = m + 1;
    x(1,m) = (i-1)*h;
    x(2,m) = 0;
end 

%coordonées des points suivant l'axe des ordonées avec x = 1 en partant du
%point (1,k)
for j = 2:N+2
    m      = m + 1;
    x(1,m) = 1;
    x(2,m) = (j-1)*k;
end 

%coordonées des points suivant l'axe des abcisses avec y = 1 en partant du
%point (N*h,1)
for i = 1:N+1
    m      = m + 1;
    x(1,m) = (N+1-j)*h;
    x(2,m) = 1;
end

%coordonées des points suivant l'axe des abcisses avec x = 0 en partant du
%point (0,N*k)
for j = 1:N
    m      = m + 1;
    x(1,m) = 0;
    x(2,m) = (N+1-j)*h;
end
    
xx(1:nbsom) = x(1,1:nbsom);
yy(1:nbsom) = x(2,1:nbsom);

ti = 0:0.1:1;
[XI,YI] = meshgrid(ti,ti);
ZI = griddata(xx,yy,U,XI,YI);
surf(XI,YI,ZI)
colorbar


