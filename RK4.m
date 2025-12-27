function [t,x,z]=RK4(funx,funz,x0,dx0,z0,dz0,a,b,N,angle,M) %// a initial time b end time n nuber steps angle  mass
h=0.01;% //time step
t(1)=a;%//arrays to store time 
x(1)=x0; %// array 
dx(1)=dx0;% //array
z(1)=z0; %//array
dz(1)=dz0; %//array
jumps=0; %/to count nb f jumps
for k=1:N
 %  //here we are calculating the values  k1 k2 k3 k4 using rk4 method
   
   t(k+1)=a+k*h;
   k1dx=feval(funx,dx(k),z(k),dz(k),angle,M);
   k1x=dx(k);
   k1dz=feval(funz,dx(k),z(k),dz(k),angle,M);
   k1z=dz(k);
   
    k2dx=feval(funx,dx(k)+0.5*h*k1dx,z(k)+0.5*h*k1z,dz(k)+0.5*h*k1dz,angle,M);
    k2x=dx(k)+0.5*h*k1dx;
    k2dz=feval(funz,dx(k)+0.5*h*k1dz,z(k)+0.5*h*k1z,dz(k)+0.5*h*k1dz,angle,M);
    k2z=dz(k)+0.5*h*k1dz;
    
    k3dx=feval(funx,dx(k)+0.5*h*k2dx,z(k)+0.5*h*k2z,dz(k)+0.5*h*k2dz,angle,M);
    k3x=dx(k)+0.5*h*k2dx;
    k3dz=feval(funz,dx(k)+0function ddz=funz(dx,z,dz,teta,mass)
M=mass;
p=1000;% //density of water
g=9.8; %//here there is definintion of gravity in funcz there is no g
R=0.025; %//radius
B=atan(-dz/dx); %//calc angle of the trajectory of object
if abs(z)<2*R*sin(teta)&&z<0 
 ss=(1-(abs(z)/(R*sin(teta))));
 S=(R^2)*(acos(ss)-ss*sqrt(1-(ss)^2));
end
if abs(z)>2*R*sin(teta)&&z<0
    S=pi*(R^2);
end
if z>=0
    S=0;
end

ddz=(-g)+(p/(2*M))*(dx^2+dz^2)*S*sin((teta)+B)*cos(teta);% //calc of accele here in z componenet
end
.5*h*k2dz,z(k)+0.5*h*k2z,dz(k)+0.5*h*k2dz,angle,M);
    k3z=dz(k)+0.5*h*k2dz;
    
    
    k4dx=feval(funx,dx(k)+h*k3dx,z(k)+h*k3z,dz(k)+h*k3dz,angle,M);
    k4x=dx(k)+h*k3dx;
    k4dz=feval(funz,dx(k)+h*k3dz,z(k)+h*k3z,dz(k)+h*k3dz,angle,M);
    k4z=dz(k)+h*k3dz;
   
    
    dx(k+1)=dx(k)+(1/6)*(k1dx+2*k2dx+2*k3dx+k4dx)*h; %//updating the values based on the k1 k2 k3 k4 values
    x(k+1)=x(k)+(1/6)*(k1x+2*k2x+2*k3x+k4x)*h;
    dz(k+1)=dz(k)+(1/6)*(k1dz+2*k2dz+2*k3dz+k4dz)*h;
    z(k+1)=z(k)+(1/6)*(k1z+2*k2z+2*k3z+k4z)*h;

    if(z(k+1)*z(k)<0)
        jumps=jumps+1; %//check if the stone is crossing the surface water and updatin the nb of jumps
   end
   if(z(k)<-0.07) %//if the stone is too deep then it refers to end of game
     disp('GETET');
     break;
   end
 
    
end
fprintf('Sinking occurred with total jumps: %.2f\n', (jumps+1)/2);
    %  // printing the result 
plot(x,z);
end
