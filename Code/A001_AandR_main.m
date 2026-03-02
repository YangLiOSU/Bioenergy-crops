clc
clear
close all

%%
cd '/.../Data/CERES';

% load('Switchgrass_Corn.mat')
% load('Switchgrass_Soybean.mat')
% load('Corn_Soybean.mat')
% load('Alfalfa_Corn.mat')
% load('Alfalfa_Soybean.mat')
% load('Sugarbeets_Corn.mat')
load('Sugarbeets_Soybean.mat')
size = size(SS_latlon_CERES,1);

%% Study Site
S1 = SS_latlon_CERES(:,3,:);  S1 = permute(S1,[3,2,1]);
F1_up_toa = SS_latlon_CERES(:,4,:);  F1_up_toa = permute(F1_up_toa,[3,2,1]);
F1_down_sfc = SS_latlon_CERES(:,5,:);  F1_down_sfc = permute(F1_down_sfc,[3,2,1]);
F1_up_sfc = SS_latlon_CERES(:,6,:);  F1_up_sfc = permute(F1_up_sfc,[3,2,1]);
alpha1 = F1_up_sfc./F1_down_sfc;


SS_R = [];
SS_A = [];
tic
for ct = 1:size
    RA0 = ones(12,2); % initial guess
    AandR_Equations(RA, F1_up_toa(:,1,ct),F1_down_sfc(:,1,ct),S1(:,1,ct),alpha1(:,1,ct))
    [RA,fval] = fsolve(@(RA) AandR_Equations(RA, F1_up_toa(:,1,ct),F1_down_sfc(:,1,ct),S1(:,1,ct),alpha1(:,1,ct)), RA0);
    SS_R = cat(2,SS_R,RA(:,1));
    SS_A = cat(2,SS_A,RA(:,2));
end
toc

%% Ctrl Site
S2 = CS_latlon_CERES(:,3,:);  S2 = permute(S2,[3,2,1]);
F2_up_toa = CS_latlon_CERES(:,4,:);  F2_up_toa = permute(F2_up_toa,[3,2,1]);
F2_down_sfc = CS_latlon_CERES(:,5,:);  F2_down_sfc = permute(F2_down_sfc,[3,2,1]);
F2_up_sfc = CS_latlon_CERES(:,6,:);  F2_up_sfc = permute(F2_up_sfc,[3,2,1]);
alpha2 = F2_up_sfc./F2_down_sfc;

CS_R = [];
CS_A = [];
tic
for ct = 1:size
    RA0 = ones(12,2); % initial guess
    [RA,fval] = fsolve(@(RA) AandR_Equations(RA, F2_up_toa(:,1,ct),F2_down_sfc(:,1,ct),S2(:,1,ct),alpha2(:,1,ct)), RA0);
    CS_R = cat(2,CS_R,RA(:,1));
    CS_A = cat(2,CS_A,RA(:,2));
end
toc