clear all % Tout écrasé en mémoire
format long e % format d'écriture e pour la notation scientifique

disp('Debut du programme') % fonction built-in

for i=1:5
    disp('Choisir un nombre de points de discretisation N = 9 ou 99 ou 999 ou ...')
    N = input('Effectuez votre choix : N = 9 ou 19 ou ... ou 999   ')
    disp('Vous avez choisi N = ')
    disp(N)
    
    Y(i)=1/N;
    % Appel de la fonction traitant le probleme
    
    %dirichlet(N)
    X(i)=dirichlet(N);
end

for i = 1:4
    alpha(i) = log(X(i)/X(i+1))/log(Y(i)/Y(i+1));
end

disp(alpha)

plot(Y,X)

disp('Fin du programme') 

