function ddz=funz(dx,z,dz,teta,mass)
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

