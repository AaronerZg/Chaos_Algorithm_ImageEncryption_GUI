h_values = 0:0.01:0.2; 
x_initial_values = 0:0.01:1; 
sequence_length = 40001;

% 初始化三维数组来存储Lyapunov指数
lyapunov_exponents = zeros(length(h_values), length(x_initial_values));

% 遍历每个h值和参数
for i = 1:length(h_values)
    for j = 1:length(x_initial_values)
        h = h_values(i);
        x_initial = x_initial_values(j);

        % 初始化混沌序列变量
        x = zeros(1, sequence_length);x(1) = x_initial;
        y = zeros(1, sequence_length);y(1)=0; 
        z = zeros(1, sequence_length);z(1)=0; 
        w = zeros(1, sequence_length);w(1)=0; 
        v = zeros(1, sequence_length);v(1)=0; 

        % 生成混沌序列
        for n = 1:(sequence_length - 1)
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
        % 计算Lyapunov指数
        sum_val = 0;
        for n = 1:sequence_length
            sum_val = sum_val + log(abs(1 - h * (3.5 + 3.5 * (-1.2 + 0.3 * w(n)*w(n)))));
        end
         lyapunov_exponents(i, j) = sum_val / sequence_length;
    end
end

% 绘制三维图
[H, X] = meshgrid(h_values, x_initial_values);
figure;
surf(H, X, lyapunov_exponents');
xlabel('h');
ylabel('加解密参数');
zlabel('Lyapunov指数');
title('不同h和加解密参数下的Lyapunov指数');
colorbar;

