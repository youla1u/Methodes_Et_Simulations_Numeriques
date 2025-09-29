function[err]=erreur(h,soldir)
    
    N=1/h;
    % Consideration de la solution exacte dans la base discrete 
    
    
    for i = 1:(N+2) %  1 pour le premier �l�ment du tableau 
      u(i) = feval('-x*(x-1)/2', (i-1)*h) ;
    end

    erreur = norm(u' - soldir, 2)/norm(u', 2) ; % norme 2 
    err    = 100 * erreur ;

    disp('Erreur commise en % avec la methode de discretisation est de :')
    disp(err)

    % Representation graphique de la solution

    for i = 1:(N+2)
        x(i) = (i-1)*h ;
    end

    plot(x, soldir, 'bo') %b pour bleu et o pour des cercles
    hold on %pour superposer
    fplot('uex', [0 1],'r-')
    legend('Solution discrete', 'Solution exacte', -1) % -1 ne pas toucher la courbe
    xlabel('Abscisses')
    ylabel('Valeurs prises par la solution discrete et la solution exacte')
    title('Representation de la solution discrete et de la solution exacte')

    %Impression en postscript
    print dirichlet1d_9.ps % 9 car N=9
	% ps pour postscript
    hold off % plus de superposition 
    return err
end 