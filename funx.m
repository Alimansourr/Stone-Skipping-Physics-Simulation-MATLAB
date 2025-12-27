function ddx=funx(dx,z,dz,teta,mass)
M=mass;
p=1000;% //density of water
R=0.025; %//radius of object
a=0.1;
% teta=pi/6;
B=atan(-dz/dx);% //slope of the object trajectory
if abs(z)<2*R*sin(teta)&&z<0  %//here are cond to calculate ther area depending on the range of object and range according to teta and r
 ss=(1-(abs(z)/(R*sin(teta))));
 S=(R^2)*(acos(ss)-ss*sqrt(1-(ss)^2));
end
if abs(z)>2*R*sin(teta)&&z<0
    S=pi*(R^2);
end
if z>=0
    S=0;
end

 ddx=(-p/(2*M))*(dx^2+dz^2)*S*sin((teta)+B)*sin(teta);% //expression to calc acceleration

end
