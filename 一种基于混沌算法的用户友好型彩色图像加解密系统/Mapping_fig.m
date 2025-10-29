h = 0.01;
size = 40001;

% 初始化变量
x = zeros(1, size);
y = zeros(1, size);
z = zeros(1, size);
w = zeros(1, size);
v = zeros(1, size);

% 假设的参数
x(1) = 0.20213000233; 

% 生成混沌序列
for n = 1:(size - 1)
    x(n+1)=x(n)+h*(3.5*(y(n)-x(n)-(-1.2+0.3*(w(n)*w(n)))*x(n))); 
    y(n+1)=y(n)+h*(2.1*y(n)-z(n)-0.2*(y(n)-x(n))-0.2*(1.2+7*abs(v(n)))*y(n)); 
    z(n+1)=z(n)+h*(2.2*y(n)-z(n));
    w(n+1)=w(n)+h*(x(n));
    v(n+1)=v(n)+h*(y(n));
end

for n=1:40000  
        x(n)=x(n)*1000000-round(x(n)*1000000); 
        y(n)=y(n)*1000000-round(y(n)*1000000); 
        z(n)=z(n)*1000000-round(z(n)*1000000);
        w(n)=w(n)*1000000-round(w(n)*1000000); 
        v(n)=v(n)*1000000-round(v(n)*1000000); 
end 

% 绘制混沌序列的图像
figure;

plot(x,'.')
xlabel('维度')
ylabel('混沌值')
title('x的维度-混沌值图像');

figure
histogram(x)
xlabel('混沌值')
ylabel('频数')
title('x的混沌值-频数图像');
