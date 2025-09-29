//reponse question3
function [A,b]=matrice(N,a0,a1,f)
  h=1/(N+1) ;
  A=zeros(N,N);
  A(1,1)=(1/h)+(2/h^2)
  A(1,2)=-1/h^2
  for i=2:N-1
   A(i,i-1)=(-1/h)-(1/h^2)
   A(i,i)=(1/h)+(2/h^2)
   A(i,i+1)=-1/h^2
  end
  A(N,N-1)=(-1/h)-(1/h^2)
  A(N,N)=(1/h)+(2/h^2)
  b=zeros(N,1)
  b(1)=f(h)
  for i=2:N-1
   b(i)=f(i*h)
   end
   b(N)=f(N*h)
endfunction
function u=uu(x)
    u=sin(%pi*x)
endfunction
function y=ff(x)
    y=(%pi^2)*sin(%pi*x)+%pi*cos(%pi*x)
endfunction
N=100;
h=1/(N+1)
x=h*[1:N]
[A,b]=matrice(N,0,0,ff)
U=A\b
scf(1);clf;
plot(x,U,'rx')
plot(x,uu(x),'b-')


// reponse Question 4
function s=somme(h,U,Uexact)
s=0
for i=1:N
    s=s+h*(U(i)-Uexact(i))^2
end
s=sqrt(s)
endfunction

NN=[100 200 400 800];
HH=zeros(NN);
EE=zeros(NN);
for i=1:length(NN)
N=NN(i) ;
h=1/(N+1);
x=h*[1:N]';
[A,b]=matrice(N,0,0,ff);
U=A\b;
Uexact=uu(x);
e=somme(h,U,Uexact);
HH(i)=h;
EE(i)=e;
end
scf(2);clf;
plot(log(HH),log(EE),'b+-')


