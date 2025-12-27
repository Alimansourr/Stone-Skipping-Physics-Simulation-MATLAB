% Stone properties
stone_radius = 0.03; % meters
stone_mass = 0.05; % kilograms
stone_density = 2700; % kg/m^3

% Initial conditions
initial_velocity = 5; % m/s
initial_angle = 91 * pi/180; % radians
initial_height = 1; % meters

% Water properties
water_density = 1000; % kg/m^3
drag_coefficient = 0.47; % dimensionless

% Other constants
g = 9.81; % acceleration due to gravity (m/s^2)
air_density = 1.225; % kg/m^3

% Simulation parameters
dt = 0.01; % time step (s)
t = 0; % initial time
max_time = 10; % maximum simulation time (s)

% Initial position and velocity
x = 0;
y = initial_height;
vx = initial_velocity * cos(initial_angle);
vy = initial_velocity * sin(initial_angle);

% Simulation loop
skip_count = 0;
while t < max_time
    % Calculate drag force
    projected_area = pi * stone_radius^2;
    v_mag = sqrt(vx^2 + vy^2);
    drag_force = 0.5 * air_density * projected_area * drag_coefficient * v_mag^2;
    
    % Calculate acceleration due to gravity and drag
    ax = -drag_force * vx / stone_mass;
    ay = -g - drag_force * vy / stone_mass;
    
    % Update position and velocity
    x = x + vx * dt;
    y = y + vy * dt;
    vx = vx + ax * dt;
    vy = vy + ay * dt;
    
    % Check for collision with water surface
    if y <= 0
        skip_count = skip_count + 1;
        vy = -vy * 0.8; % Energy loss due to collision
    end
    
    t = t + dt;
end

disp(['The stone skipped ', num2str(skip_count), ' times.']);
