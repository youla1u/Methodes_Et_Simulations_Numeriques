function [X,A] = dirichlet(N) % fichier de type fonction renvoie une solution
% et la matrice A

  % Détermination des pas de discrétisations suivant x et y

  h = 1/(N+1) ;
  k = 1/(N+1) ;

  % Saisie de la matrice du systeme 

  C   = 4 * speye(N) ; % matrice diagonale en 4
  Aup = sparse(1:(N-1), 2:N, -ones(1,N-1), N, N, N-1) ;% matrice triangulaire supérieure en -1
  C   = Aup' + C + Aup ;
  D   = -1 * speye(N); % matrice diagonale en -1 
  
  clear Aup ; % liberer de l'espace

  C = full(C) ; % saisie plaine i.e avec les zéros
  D = full(D);
  %disp(C)
  %disp(D)
  Ccell = repmat({C}, 1, N); % répéter C N fois
  A     = blkdiag(Ccell{:}); % matrice diagonale en bloc en C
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
  %disp(A)

  % Saisie du second membre du systeme
  
  f = inline('x*(1-x) + y*(1-y)','x','y');
  %f = inline('2*(pi^2)*sin(pi*x)*sin(pi*y)', 'x', 'y');
  
  b(1:N,1:N) = 0.0;
  %Calcul de B1
  for j = 1:N 
      b(1,j) = f(h,j*k);
  end
  %Calcul de BN
  for j = 1:N 
      b(N,j) = f(N*h,j*k);
  end
  %Calcul de Bi pour i = 2:N-1
  for i=2:N-1
      for j=1:N
          b(i,j)=f(i*h,j*k);
      end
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

