function [Error_u] = dirichlet(N) % fichier de type fonction renvoie une solution
% et l'erreur entre crochet

  
  % Determination des points de discrÃ©tisation

  h = 1/(N+1) ;
  disp(h)
  
  % Saisie de la matrice du systeme 

  A   = 2 * speye(N) ; % matrice diagonale en 2
  Aup = sparse(1:(N-1), 2:N, -ones(1,N-1), N, N, N-1) ;
  A   = Aup' + A + Aup ;
  A   = A/h^2;
  
  clear Aup ; % liberer de l'espace

  A = full(A) ; % saisie plaine i.e avec les zéros
  disp(A)

  % Repartition des coefficients non nuls de la matrice du systeme

  % Saisie du second membre du systeme
  f = inline('-((pi)^2)*sin(pi*x)','x');

  for i = 1:N 
      %B(i)  = h^2;
      B(i)  =  f(i*h);
      %B(i) = h^2 * feval('f',i*h);
  end

  % Calcul de la solution de A X = B

  X = A\B'; % pour masquer le résultat

  % Consideration de la solution sur tout le domaine 

  soldir = [0 ; X ; 0] ; 
  
  % Consideration de la solution exacte dans la base discrete 
  
  %uex = inline('-x*(x-1)/2', 'x');
  uex = inline('-sin(pi*x)', 'x');
    
  for i = 1:(N+2) %  1 pour le premier élément du tableau 
      u(i) = uex((i-1)*h) ;
  end

  %erreur = norm(u' - soldir, 2)/norm(u', 2) ; % norme petit L 2 
  erreur_Norm_Infi = norm(u' - soldir,inf)/norm(u',inf) ; % norme petit L infini
  %err    = 100 * erreur ;
  Error_u = 100*erreur_Norm_Infi;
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

