Hz20File = readmatrix("III-2-d Data Bernoulli 20Hz");
Hz40File = readmatrix("III-2-d Data Bernoulli 40Hz");
Area = readmatrix("Cross Sectional Area");
Uncertainty20HZ = readmatrix("III-2-d Data Bernoulli 20Hz Uncertainty");
Uncertainty40HZ = readmatrix("III-2-d Data Bernoulli 40Hz Uncertainty");

%20 HZ setup
x = Hz20File(:,1);   % Location (cm)
TP20 = Hz20File(:,3);    %Total Pressure (Pa)
SP20 = Hz20File(:,4);    %Static Pressure (Pa)
DP20 = TP20-SP20;        %Dynamic Pressure (Pa)
%40 HZ setup
TP40 = Hz40File(:,3);    %Total Pressure (Pa)
SP40 = Hz40File(:,4);    %Static Pressure (Pa)
DP40 = TP40-SP40;        %Dynamic Pressure (Pa)
roe = 1.16;     %Air Density (kg/m^3)
%Area Set Up 
Hight = Area(10:40,10);
Width = Area(10:40,11);
CrossSecArea = Area(10:40,12);
%Velociy Setup
V20 = sqrt(2*(DP20)/roe);  % (m/s)
V40 = sqrt(2*(DP40)/roe);  % (m/s)
%Cont Velocity Setup
[A_start, s] = min(CrossSecArea);
A_start = CrossSecArea(s);
A_location = CrossSecArea;  
V_start40 = V40(s);  %Vt
V_start20 = V20(s);   %Vt
V_Continuity20 = V_start20.*(A_start./A_location);  %A_start = At
V_Continuity40 = V_start40.*(A_start./A_location);

%Pressures a) b)
figure
plot(x,TP20)
hold on
plot(x,SP20)
plot(x,DP20)
hold off
xlabel('cm')
ylabel('Pa')
title('Pressure vs Location at 20Hz')
legend('Total Pressure','Static Pressure','Dynamic Pressure')
grid on

figure
plot(x,TP40)
hold on
plot(x,SP40)
plot(x,DP40)
hold off
xlabel('cm')
ylabel('Pa')
title('Pressure vs Location at 40Hz')
legend('Total Pressure','Static Pressure','Dynamic Pressure')
grid on

%velocitys a) b)
figure
plot(x,V20)
xlabel('cm')
ylabel('m/s')
title('Velocity vs Location at 20Hz')
legend('Velocity')
grid on

figure
plot(x,V40)
xlabel('cm')
ylabel('m/s')
title('Velocity vs Location at 40Hz')
legend('Velocity')
grid on


%both Velocities together c)
figure
plot(x,V20)
hold on
plot(x,V_Continuity20)
hold off
xlabel('cm')
ylabel('m/s')
title('Velocity vs Location at 20Hz')
legend('Bernoulli','Continuity')
grid on

figure
plot(x,V40)
hold on
plot(x,V_Continuity40)
hold off
xlabel('cm')
ylabel('m/s')
title('Velocity vs Location at 40Hz')
legend('Bernoulli','Continuity')
grid on

%Uncertainty
BiaUncertainty= 5;  %+-5
P_uncertainty_total_40HZ = Uncertainty40HZ(:,3);
P_uncertainty_total_20HZ = Uncertainty20HZ(:,3);
P_uncertainty_static_40HZ = Uncertainty40HZ(:,4);
P_uncertainty_static_20HZ = Uncertainty20HZ(:,4);

STD_tot_40HZ = 2*std(P_uncertainty_total_40HZ);  %2 Standard Deviations for all
STD_tot_20HZ = 2*std(P_uncertainty_total_20HZ);
STD_static_40HZ = 2*std(P_uncertainty_static_40HZ);
STD_static_20HZ = 2*std(P_uncertainty_static_20HZ);
