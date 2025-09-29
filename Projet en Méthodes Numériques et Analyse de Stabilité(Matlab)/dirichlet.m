function [Error_u] = dirichlet(N1,N2) % fichier de type fonction renvoie une solution
% et l'erreur entre crochet

  
  % Determination des points de discrÃ©tisation

  h1 = 1/(2*N1) ;
  h2 = 1/(2*(N2+1)) ;
  disp(h1)
  disp(h2)

  % Saisie de la matrice du systeme 
  N = N1 + N2;
  A   = 2 * speye(N) ; % matrice diagonale en 2
  Aup = sparse(1:(N-1), 2:N, -ones(1,N-1), N, N, N-1) ; % matrice tridiagonale supérieure en -1
  A   = Aup' + A + Aup ;
  
  for i = 1:N1-1
      A(i,1:N) = A(i,1:N)/(h1)^2;
  end
  A(N1,N1-1) = -2*h2/(h1*(h1^2 + h2^2));
  A(N1,N1)   = 2*(h2+h1)/(h1*(h1^2 + h2^2));
  A(N1,N1+1) = -2/(h1^2 + h2^2);
  for i = N1+1:N
      A(i,1:N) = A(i,1:N)/(h2)^2;
  end
  
  clear Aup ; % liberer de l'espace

  A = full(A) ; % saisie plaine i.e avec les zéros
  disp(A)

  % Repartition des coefficients non nuls de la matrice du systeme

  % Saisie du second membre du systeme
  
  f = inline('-((pi)^2)*sin(pi*x)','x');

  for i = 1:N1 
      B(i) =f(i*h1);
  end
  for j = 1:N2 
      B(j+N1) =f(1/2+j*h2);
  end

  % Calcul de la solution de A X = B

  X = A\B'; % pour masquer le résultat

  % Consideration de la solution sur tout le domaine 

  soldir = [0 ; X ; 0] ; 
  
  % Consideration de la solution exacte dans la base discrete 
  
  uex = inline('-sin(pi*x)', 'x');
    
  for i = 1:N1+1 %  1 pour le premier élément et N1+1 pour c dans ]a,c[
      u(i) = uex((i-1)*h1) ;
  end
  for j = 2:N2+2 %  1 pour le premier élément dans ]c,b[ 
      u(j+N1) = uex(1/2 + (j-1)*h2) ;
  end

  %erreur = norm(u' - soldir, 2)/norm(u', 2) ; % norme petit L 2 
  erreur_Inf = norm(u' - soldir,inf)/norm(u',inf);%norme petit L infini
  %err    = 100 * erreur ;
  Error_u = 100*erreur_Inf;

  disp('Erreur commise en % avec la methode de discretisation est de :')
  %disp(err)
  disp(Error_u)

  % Representation graphique de la solution

  %for i = 1:(N+2)
  %    x(i) = (i-1)*h ;
  %end

  %plot(x, soldir, 'bo') %b pour bleu et o pour des cercles
  %hold on %pour superposer
  %fplot(uex, [0 1],'r-')
  %legend('Solution discrete', 'Solution exacte', -1) % -1 ne pas toucher la courbe
  %xlabel('Abscisses')
  %ylabel('Valeurs prises par la solution discrete et la solution exacte')
  %title('Representation de la solution discrete et de la solution exacte')

  %Impression en postscript
  %print dirichlet1d_9.ps % 9 car N=9
% ps pour postscript
  %hold off % plus de superposition 
end 

