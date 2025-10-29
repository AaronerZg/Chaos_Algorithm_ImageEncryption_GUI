h_values = 0:0.0001:0.3; 
sequence_length = 40001;

lyapunov_exponents = zeros(1, length(h_values));

% 遍历每个h值
for idx = 1:length(h_values)
    h = h_values(idx);

    % 初始化混沌序列变量
    x = zeros(1, sequence_length);
    y = zeros(1, sequence_length);
    z = zeros(1, sequence_length);
    w = zeros(1, sequence_length);
    v = zeros(1, sequence_length);

    % 初始条件
    x(1) = 0.20213000233; % 示例参数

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
    sum = 0;
    for n = 1:sequence_length
        sum = sum + log(abs(1 - h * (3.5 + 3.5 * (-1.2 + 0.3 * w(n)*w(n)))));
    end
    lyapunov_exponents(idx) = sum / sequence_length;
end

% 绘制Lyapunov指数图
figure;
plot(h_values, lyapunov_exponents);
xlabel('h');
ylabel('Lyapunov指数');
title('不同h下的Lyapunov指数');
