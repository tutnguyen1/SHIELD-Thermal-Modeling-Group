function [Nodes] = TES_charging(Tinit, Tair, Length, Height, XNodeTot, YNodeTot, a)

%assumes perfectly insulated top and sides
% only models a charging cycle
%a (thermal Diffusivity) (k/(Cp * rho) in terms of m^2/ second
%temperatures in terms of  C
%lengths in terms of m
%need at least 3 Nodes per side


dt = 1;              % s
t_end = 24*3600;       % s (one day charging period)
time = 0:dt:t_end;

N = length(time);



%distance between Nodes checks Fourier number
dx = Length/(XNodeTot - 1);
dy = Height/( YNodeTot - 1);
Fo_x = (a*dt)/(dx*dx);
Fo_y = (a*dt)/(dy*dy);
Fo_sum = Fo_x + Fo_y;
if Fo_sum > 0.5
    error("Fourier number is above 0.5, reduce the amount of nodes");
end
% Effective heat-transfer conductance (place holder for now)


Nodes = zeros(YNodeTot, XNodeTot,N);
%setting each node to the initial temp
Nodes(:,:,1) = Tinit;
Nodes(end,:,:) = Tair;


%time loop
for t = 1:N-1

    % Interior Nodes
    for i = 2:YNodeTot -1
        for j = 2:XNodeTot -1
            Nodes(i,j,t+1) = Nodes(i,j,t) + a*dt*(((Nodes(i,j+1,t) - 2*Nodes(i,j,t) + Nodes(i,j-1,t))/(dx * dx)) + ((Nodes(i+1,j,t) - 2*Nodes(i,j,t) + Nodes(i-1,j,t))/(dy * dy)));
        end
    end

    %insulated left side
    for i = 2:YNodeTot -1
        Nodes(i,1,t+1) = Nodes(i,1,t) + a*dt*((( 2 * (Nodes(i,2,t) - Nodes(i,1,t)))/(dx * dx)) + ((Nodes(i+1,1,t) - 2*Nodes(i,1,t) + Nodes(i-1,1,t))/(dy * dy)));
    end
    
    %insulated right side
    for i = 2:YNodeTot -1
        Nodes(i,end,t+1) = Nodes(i,end,t) + a*dt*((( 2 * (Nodes(i,end-1,t) - Nodes(i,end,t)))/(dx * dx)) + ((Nodes(i+1,end,t) - 2*Nodes(i,end,t) + Nodes(i-1,end,t))/(dy * dy)));
    end

    %insulated top
    for j = 2:XNodeTot -1
        Nodes(1, j, t+1) = Nodes(1,j,t) + a*dt*(((Nodes(1,j+1,t) - 2*Nodes(1,j,t) + Nodes(1,j-1,t))/(dx * dx)) + ((2*(Nodes(2,j,t) - Nodes(1,j,t)))/(dy * dy)));
    end

    %insulated top left corner
    Nodes(1,1,t+1) =  Nodes(1,1,t) + a*dt*( (2 * (Nodes(1,2,t) - Nodes(1,1,t)) / (dx * dx)) + (2 * (Nodes(2,1,t) - Nodes(1,1,t)) / (dy * dy))  );

    %insulated top right corner
    Nodes(1,end,t+1) =  Nodes(1,end,t) + a*dt*( (2 * (Nodes(1,end-1,t) - Nodes(1, end,t)) / (dx * dx)) + (2 * (Nodes(2,end,t) - Nodes(1, end,t)) / (dy * dy))  );
end


%animation stuff
figure

for n = 1:(N/60) %check every minute
    Time_Step = n*60;
    imagesc(Nodes(:,:,Time_Step))

    colorbar

    clim([Tinit Tair])

    colormap("jet")

    xlabel('X Nodal Position')
    ylabel('Y Nodal Position')
   

    title (sprintf('TES Temperature at t = %.1f min', time(n)));

    drawnow

end





