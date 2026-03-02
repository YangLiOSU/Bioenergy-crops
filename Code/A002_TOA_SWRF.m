clc
clear
close all

%% load data
% load albedo
cd '/.../Data/Albedo/'
% load("Albedo_switchgrass_corn.mat")
% SS_albedo_sfc = Albedo_switchgrass_corn_SS;
% CS_albedo_sfc = Albedo_switchgrass_corn_CS;

% load("Albedo_switchgrass_soybean.mat")
% SS_albedo_sfc = Albedo_switchgrass_soybean_SS;
% CS_albedo_sfc = Albedo_switchgrass_soybean_CS;

% load("Albedo_alfalfa_corn.mat")
% SS_albedo_sfc = Albedo_alfalfa_corn_SS;
% CS_albedo_sfc = Albedo_alfalfa_corn_CS;

% load("Albedo_alfalfa_soybean.mat")
% SS_albedo_sfc = Albedo_alfalfa_soybean_SS;
% CS_albedo_sfc = Albedo_alfalfa_soybean_CS;

% load("Albedo_sugarbeets_corn.mat")
% SS_albedo_sfc = Albedo_sugarbeets_corn_SS;
% CS_albedo_sfc = Albedo_sugarbeets_corn_CS;

% load("Albedo_sugarbeets_soybean.mat")
% SS_albedo_sfc = Albedo_sugarbeets_soybean_SS;
% CS_albedo_sfc = Albedo_sugarbeets_soybean_CS;

load("Albedo_corn_soybean.mat")
SS_albedo_sfc = Albedo_corn_soybean_SS;
CS_albedo_sfc = Albedo_corn_soybean_CS;

% load A and R
cd '/.../Data/A and R/'
% load("Switchgrass_Corn.mat")
% SS_R = Switchgrass_Corn_SS_R'; clear Switchgrass_Corn_SS_R;
% CS_R = Switchgrass_Corn_CS_R'; clear Switchgrass_Corn_CS_R;
% SS_A = Switchgrass_Corn_SS_A'; clear Switchgrass_Corn_SS_A;
% CS_A = Switchgrass_Corn_CS_A'; clear Switchgrass_Corn_CS_A;

% load("Switchgrass_Soybean.mat")
% SS_R = Switchgrass_Soybean_SS_R'; clear Switchgrass_Soybean_SS_R;
% CS_R = Switchgrass_Soybean_CS_R'; clear Switchgrass_Soybean_CS_R;
% SS_A = Switchgrass_Soybean_SS_A'; clear Switchgrass_Soybean_SS_A;
% CS_A = Switchgrass_Soybean_CS_A'; clear Switchgrass_Soybean_CS_A;

% load("Alfalfa_Corn.mat")
% SS_R = Alfalfa_Corn_SS_R'; clear Alfalfa_Corn_SS_R;
% CS_R = Alfalfa_Corn_CS_R'; clear Alfalfa_Corn_SS_R;
% SS_A = Alfalfa_Corn_SS_A'; clear Alfalfa_Corn_SS_A;
% CS_A = Alfalfa_Corn_CS_A'; clear Alfalfa_Corn_CS_A;

% load("Alfalfa_Soybean.mat")
% SS_R = Alfalfa_Soybean_SS_R'; clear Alfalfa_Soybean_SS_R;
% CS_R = Alfalfa_Soybean_CS_R'; clear Alfalfa_Soybean_SS_R;
% SS_A = Alfalfa_Soybean_SS_A'; clear Alfalfa_Soybean_SS_A;
% CS_A = Alfalfa_Soybean_CS_A'; clear Alfalfa_Soybean_CS_A;

% load("Sugarbeets_Corn.mat")
% SS_R = Sugarbeets_Corn_SS_R'; clear Sugarbeets_Corn_SS_R;
% CS_R = Sugarbeets_Corn_CS_R'; clear Sugarbeets_Corn_SS_R;
% SS_A = Sugarbeets_Corn_SS_A'; clear Sugarbeets_Corn_SS_A;
% CS_A = Sugarbeets_Corn_CS_A'; clear Sugarbeets_Corn_CS_A;
 
% load("Sugarbeets_Soybean.mat")
% SS_R = Sugarbeets_Soybean_SS_R'; clear Sugarbeets_Soybean_SS_R;
% CS_R = Sugarbeets_Soybean_CS_R'; clear Sugarbeets_Soybean_SS_R;
% SS_A = Sugarbeets_Soybean_SS_A'; clear Sugarbeets_Soybean_SS_A;
% CS_A = Sugarbeets_Soybean_CS_A'; clear Sugarbeets_Soybean_CS_A;

load("Corn_Soybean.mat")
SS_R = Corn_Soybean_SS_R'; clear Corn_Soybean_SS_R;
CS_R = Corn_Soybean_CS_R'; clear Corn_Soybean_SS_R;
SS_A = Corn_Soybean_SS_A'; clear Corn_Soybean_SS_A;
CS_A = Corn_Soybean_CS_A'; clear Corn_Soybean_CS_A;

%% compute TOA albedo
SS_albedo_TOA = SS_R+SS_albedo_sfc.*(((1-SS_R-SS_A).^2)./(1-SS_albedo_sfc.*SS_R));
CS_albedo_TOA = CS_R+CS_albedo_sfc.*(((1-CS_R-CS_A).^2)./(1-CS_albedo_sfc.*CS_R));

%% compute TOA SWRF
cd '/.../Data/CERES/';
% load("Switchgrass_Corn");
% SS_S = SS_latlon_CERES(:,3,:);  
% SS_S = permute(SS_S,[1,3,2]);

% load("Switchgrass_Soybean");
% SS_S = SS_latlon_CERES(:,3,:);  
% SS_S = permute(SS_S,[1,3,2]);

% load("Alfalfa_Corn");
% SS_S = SS_latlon_CERES(:,3,:);  
% SS_S = permute(SS_S,[1,3,2]);

% load("Alfalfa_Soybean");
% SS_S = SS_latlon_CERES(:,3,:);  
% SS_S = permute(SS_S,[1,3,2]);

% load("Sugarbeets_Corn");
% SS_S = SS_latlon_CERES(:,3,:);  
% SS_S = permute(SS_S,[1,3,2]);

% load("Sugarbeets_Soybean");
% SS_S = SS_latlon_CERES(:,3,:);  
% SS_S = permute(SS_S,[1,3,2]);

load("Corn_Soybean");
SS_S = SS_latlon_CERES(:,3,:);  
SS_S = permute(SS_S,[1,3,2]);

Albedo_diff_TOA = SS_albedo_TOA-CS_albedo_TOA;
SWRF_TOA = -SS_S.*Albedo_diff_TOA;
