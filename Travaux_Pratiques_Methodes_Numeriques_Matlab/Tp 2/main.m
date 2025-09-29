clear all % Tout écrasé en mémoire
format long e % format d'écriture e pour la notation scientifique

disp('Debut du programme') % fonction built-in

%for i=1:4
    disp('Choisir un nombre de points de discretisation N = 9 ou 99 ou 999 ou ...')
    N = input('Effectuez votre choix : N = 9 ou 19 ou ... ou 999   ')
    disp('Vous avez choisi N = ')
    disp(N)
    
    %Y(i)=1/(N+1);
    % Appel de la fonction traitant le probleme

    [U,A] = dirichlet(N);
    disp(A)
    %X(i) = graphique(N,U);
    Err_u = graphique(N,U);
    disp(Err_u)
%end

%disp(X)

%alpha = log(X(2)/X(1))/log(Y(2)/Y(1));

%for i = 1:3
%    alpha(i) = log(X(i+1)/X(i))/log(Y(i+1)/Y(i));
%end

%disp(alpha)

%plot(Y,X)

disp('Fin du programme') 

