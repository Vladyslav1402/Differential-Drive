% 1. Зчитуємо дані з симуляції
x_data = out.x_data;
y_data = out.y_data;
th_data = out.theta_data;

figure('Name', 'Анімація М5', 'Color', 'w');

% 2. Прості розміри робота
L = 0.4; % Довжина корпуса
W = 0.3; % Ширина корпуса (колія)
R = 0.1; % Радіус (довжина) колеса

% Запускаємо цикл для анімації
for i = 1:10:length(x_data)
    cla; % Очищаємо графік перед новим кадром
    hold on; grid on; axis equal;
    xlim([-1 12]); ylim([-1 12]);
    title('Рух диференційного робота');
    xlabel('X [м]'); ylabel('Y [м]');
    
    % Поточні координати в даний момент часу
    x = x_data(i);
    y = y_data(i);
    th = th_data(i);
    
    % 1. Шлях
    plot(x_data(1:i), y_data(1:i), 'b--', 'LineWidth', 1.5);
    
    % 2. Корпус (Прямокутник)
    % Базові точки прямокутника навколо нуля
    dx = [-L/2, L/2, L/2, -L/2, -L/2];
    dy = [-W/2, -W/2, W/2, W/2, -W/2];
    
    % Формула повороту координат 
    x_rot = x + (dx .* cos(th) - dy .* sin(th));
    y_rot = y + (dx .* sin(th) + dy .* cos(th));
    plot(x_rot, y_rot, 'k-', 'LineWidth', 2); 
    
    % --- 3. Ліве колесо (товста лінія) ---
    % Знаходимо центр лівого колеса
    xl_center = x - (W/2 * sin(th));
    yl_center = y + (W/2 * cos(th));
   
    plot([xl_center - R*cos(th), xl_center + R*cos(th)], ...
         [yl_center - R*sin(th), yl_center + R*sin(th)], 'r', 'LineWidth', 6);
         
    % 4. Праве колесо (товста лінія)
    % Знаходимо центр правого колеса
    xr_center = x + (W/2 * sin(th));
    yr_center = y - (W/2 * cos(th));
    
    plot([xr_center - R*cos(th), xr_center + R*cos(th)], ...
         [yr_center - R*sin(th), yr_center + R*sin(th)], 'r', 'LineWidth', 6);

    % 5. Вектор напрямку 
    quiver(x, y, cos(th)*0.6, sin(th)*0.6, 0, 'g', 'LineWidth', 2, 'MaxHeadSize', 0.5);
    
    drawnow; % Відображаємо кадр
end