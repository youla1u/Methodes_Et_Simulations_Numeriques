function [X,A] = dirichlet(N) % fichier de type fonction renvoie une solution
% et la matrice A

  % Détermination des pas de discrétisations suivant x et y

  h = 1/N ;

  % Saisie de la matrice du systeme 
  
  E   = 5 * speye(N) ; % matrice diagonale en 5
  Eup = sparse(1:(N-1), 2:N, -ones(1,N-1), N, N, N-1) ;% matrice triangulaire supérieure en -1
  E   = Eup' + E + Eup ;
  E(1,1) = 6;
  E(N,N) = 6;

  C   = 4 * speye(N) ; % matrice diagonale en 4
  Aup = sparse(1:(N-1), 2:N, -ones(1,N-1), N, N, N-1) ;% matrice triangulaire supérieure en -1
  C   = Aup' + C + Aup ;
  C(1,1) = 5;
  C(N,N) = 5;
  
  D   = -1 * speye(N); % matrice diagonale en -1 
  
  clear Eup ; % liberer de l'espace
  clear Aup ; % liberer de l'espace
  
  E = full(E) ; % saisie plaine i.e avec les zéros
  C = full(C) ; 
  D = full(D) ;
  disp(E)
  disp(C)
  disp(D)
  Ccell = repmat({C}, 1, N-2); % répéter C N fois
  A     = blkdiag(E,Ccell{:},E); % matrice diagonale en bloc en C
  Aup   = zeros(N^2); % matrice nulle de taille N^2
  
  % matrice triangulaire supérieure formé de D
  for p = 1:N-1
      M = (p-1)*N;
      l = 0;
      for j = p*N+1:(p+1)*N
          l = l + 1;
          m = 1;
          for i = (M+1):M+N
              Aup(i,j) = D(m,l); %Aup prend les coefficients de D en fixant la colonne puis en variant la ligne
              m = m+1;
          end
      end
  end
  %disp(Aup)
  A = Aup'+ A + Aup;
  %A = (1/h^2)*A; 
  disp(A)

  clear Aup;
  % Saisie du second membre du systeme
  
  %f = inline('x*(1-x) + y*(1-y)','x','y');
  %f = inline('2*(pi^2)*sin(pi*x)*sin(pi*y)', 'x', 'y');
  f = @(x,y) x.*(1-x) + y.*(1-y);
  
  b(1:N,1:N) = 0.0;
  %Calcul de B1
  b(1,1) = (1/h^2)*integral2(f,0,h,0,h);
  for j = 2:N-1 
      b(1,j) = (1/h^2)*integral2(f,0,h,(j-1)*h,j*h);
  end
  b(1,N) = (1/2*h^2)*integral2(f,0,h,(N-1)*h,1);
  
  %Calcul de BN
  b(N,1) = (1/2*h^2)*integral2(f,(N-1)*h,1,0,h);
  for j = 2:N-1 
      b(N,j) = (1/2*h^2)*integral2(f,(N-1)*h,1,(j-1)*h,j*h);
  end
  b(N,N) = (1/4*h^2)*integral2(f,(N-1)*h,1,(N-1)*h,1);
  
  %Calcul de Bi pour i = 2:N-1
  for i=2:N-1
      b(i,1) = (1/h^2)*integral2(f,(i-1)*h,i*h,0,h);
      for j=2:N-1
          b(i,j) = (1/h^2)*integral2(f,(i-1)*h,i*h,(j-1)*h,j*h);
      end
      b(i,N) = (1/2*h^2)*integral2(f,(i-1)*h,i*h,(N-1)*h,1);
  end
  B = [];
  for i=1:N
      B=[B,b(i,1:N)]; % on concatène les lignes de b pour obtenir B
  end
  B = (h^2)*B;
  %disp(B)

  % Calcul de la solution de A X = B

  X = A\B'; % pour masquer le résultat
  %disp(X)
end 

