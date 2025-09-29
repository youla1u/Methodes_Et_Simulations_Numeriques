function [Error_u] = dirichlet(N) % fichier de type fonction renvoie une solution
% et l'erreur entre crochet

  
  % Determination des points de discrÃ©tisation

  h = 1/N ;

  % Saisie de la matrice du systeme 
  
  alpha(1:N) = 0.0;
  alpha(1) = 1 + (h^2)/3;
  for i = 2:N-1
      x = i*h;
      y = (i-1)*h;
      alpha(i) = 1 + (x^3+y^3)/(3*h);
  end
  alpha(N) = 1 + (1-(1-h)^3)/(3*h);
  
  A(1:N,1:N) = 0.0;
  A(1,1) = (2*alpha(1)*alpha(2))/(h*(alpha(1)+alpha(2))) + 2*alpha(1)/h + (pi^2)*h;
  for i = 2:N-1
      A(i,i) = (2*alpha(i)*alpha(i+1))/(h*(alpha(i)+alpha(i+1))) + (2*alpha(i)*alpha(i-1))/(h*(alpha(i)+alpha(i-1))) + (pi^2)*h;
  end 
  A(N,N) = (2*alpha(N)*alpha(N-1))/(h*(alpha(N)+alpha(N-1))) + 2*alpha(N)/h + (pi^2)*h;
  
  for i = 1:N-1
      A(i,i+1) = (2*alpha(i)*alpha(i+1))/(h*(alpha(i)+alpha(i+1)));
  end
  for i = 2:N
      A(i-1,i) = (2*alpha(i)*alpha(i-1))/(h*(alpha(i)+alpha(i-1)));
  end
  
  disp(A)
  %A = A/h^2;
  
  
  % Repartition des coefficients non nuls de la matrice du systeme
  %f = @(x) 1;
  f = @(x) -2*pi.*x.*cos(pi.*x)+(pi.^2).*(2+x.^2).*sin(pi.*x);

  % Saisie du second membre du systeme
  B(1:N) = 0.0;
  B(1) = integral(f,0,h);
  for i = 2:N-1  
      x = i*h ;
      y = (i-1)*h;
      B(i)  = integral(f,y,x);
  end
  B(N) = integral(f,(N-1)*h,1);
  % Calcul de la solution de A X = B

  X = A\B'; % pour masquer le résultat

  % Consideration de la solution sur tout le domaine 

  soldir = [0 ; X ; 0] ; 
  
  % Consideration de la solution exacte dans la base discrete 
  
  %uex = inline('-x*(x-1)/2', 'x');
  uex = inline('sin(pi*x)', 'x');
  
  u(1) = 0;
  for i = 2:(N+1) %  1 pour le premier élément du tableau 
      u(i) = uex((i-1)*h/2) ;
  end
   u(N+2) = 0;

  %erreur = norm(u' - soldir, 2)/norm(u', 2) ; % norme petit L 2 
  erreur_inf = norm(u' - soldir,inf)/norm(u',inf);%norme petit L infini
  %Error_u    = 100 * erreur ;
  Error_u = 100*erreur_inf;
  
  disp('Erreur commise en % avec la methode de discretisation est de :')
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

