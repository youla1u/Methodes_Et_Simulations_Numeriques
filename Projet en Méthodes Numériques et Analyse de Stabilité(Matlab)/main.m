clear all % Tout écrasé en mémoire
format long e % format d'écriture e pour la notation scientifique

disp('Debut du programme') % fonction built-in

for i=1:4
    %choix du nombre de points de discrétisation sur ]a,c]
    disp('Choisir un nombre de points de discretisation sur ]a,c], N1 = 9 ou 99 ou 999 ou ...')
    N1 = input('Effectuez votre choix : N1 = 9 ou 19 ou ... ou 999   ')
    disp('Vous avez choisi N1 = ')
    disp(N1)
    
    %choix du nombre de points de discrétisation sur ]c,b[
    disp('Choisir un nombre de points de discretisation sur ]c,b[, N2 = 9 ou 99 ou 999 ou ...')
    N2 = input('Effectuez votre choix : N1 = 9 ou 19 ou ... ou 999   ')
    disp('Vous avez choisi N2 = ')
    disp(N2)
    
    Y(i) = max(1/(2*N1),1/(2*(N2+1)));
    
    %dirichlet(N1,N2)
    X(i)=dirichlet(N1,N2);
end

for i = 1:3
    alpha(i) = log(X(i+1)/X(i))/log(Y(i+1)/Y(i));
end

disp(alpha)

plot(Y,X)

disp('Fin du programme') 

