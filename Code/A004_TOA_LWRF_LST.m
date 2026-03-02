%% LWRF
clc
close all

% read in
% 1) downward longwave radiation
% 2) monthly LST
% 3) emissivity
%% LWRF_LST
sigma = 5.67*10^(-8); %unit: W*m^2/K^4
LWRF_LST_corn_soybean = emi_corn_soybean_SS*sigma.*(LST_corn_soybean_daily_mean_SS.^4)-...
    emi_corn_soybean_CS*sigma.*(LST_corn_soybean_daily_mean_CS.^4);

LWRF_LST_switchgrass_corn = emi_switchgrass_corn_SS*sigma.*(LST_switchgrass_corn_daily_mean_SS.^4)-...
    emi_switchgrass_corn_CS*sigma.*(LST_switchgrass_corn_daily_mean_CS.^4);
LWRF_LST_switchgrass_soybean = emi_switchgrass_soybean_SS*sigma.*(LST_switchgrass_soybean_daily_mean_SS.^4)-...
    emi_switchgrass_soybean_CS*sigma.*(LST_switchgrass_soybean_daily_mean_CS.^4);

LWRF_LST_sugarbeets_corn = emi_sugarbeets_corn_SS*sigma.*(LST_sugarbeets_corn_daily_mean_SS.^4)-...
    emi_sugarbeets_corn_CS*sigma.*(LST_sugarbeets_corn_daily_mean_CS.^4);
LWRF_LST_sugarbeets_soybean = emi_sugarbeets_soybean_SS*sigma.*(LST_sugarbeets_soybean_daily_mean_SS.^4)-...
    emi_sugarbeets_soybean_CS*sigma.*(LST_sugarbeets_soybean_daily_mean_CS.^4);

LWRF_LST_alfalfa_corn = emi_alfalfa_corn_SS*sigma.*(LST_alfalfa_corn_daily_mean_SS.^4)-...
    emi_alfalfa_corn_CS*sigma.*(LST_alfalfa_corn_daily_mean_CS.^4);
LWRF_LST_alfalfa_soybean = emi_alfalfa_soybean_SS*sigma.*(LST_alfalfa_soybean_daily_mean_SS.^4)-...
    emi_alfalfa_soybean_CS*sigma.*(LST_alfalfa_soybean_daily_mean_CS.^4);

%% LWRF_emi
LWRF_emi_corn_soybean = Rad_LW_corn_soybean_SS.*(emi_corn_soybean_CS-emi_corn_soybean_SS);

LWRF_emi_switchgrass_corn = Rad_LW_switchgrass_corn_SS.*(emi_switchgrass_corn_CS-emi_switchgrass_corn_SS);
LWRF_emi_switchgrass_soybean = Rad_LW_switchgrass_soybean_SS.*(emi_switchgrass_soybean_CS-emi_switchgrass_soybean_SS);

LWRF_emi_sugarbeets_corn = Rad_LW_sugarbeets_corn_SS.*(emi_sugarbeets_corn_CS-emi_sugarbeets_corn_SS);
LWRF_emi_sugarbeets_soybean = Rad_LW_sugarbeets_soybean_SS.*(emi_sugarbeets_soybean_CS-emi_sugarbeets_soybean_SS);

LWRF_emi_alfalfa_corn = Rad_LW_alfalfa_corn_SS.*(emi_alfalfa_corn_CS-emi_alfalfa_corn_SS);
LWRF_emi_alfalfa_soybean = Rad_LW_alfalfa_soybean_SS.*(emi_alfalfa_soybean_CS-emi_alfalfa_soybean_SS);

%% TOA LWRF
LWRF_corn_soybean = (LWRF_LST_corn_soybean+LWRF_emi_corn_soybean).*(22./390);
LWRF_switchgrass_corn = (LWRF_LST_switchgrass_corn+LWRF_emi_switchgrass_corn).*(22./390);
LWRF_switchgrass_soybean = (LWRF_LST_switchgrass_soybean+LWRF_emi_switchgrass_soybean).*(22./390);
LWRF_sugarbeets_corn = (LWRF_LST_sugarbeets_corn+LWRF_emi_sugarbeets_corn).*(22./390);
LWRF_sugarbeets_soybean = (LWRF_LST_sugarbeets_soybean+LWRF_emi_sugarbeets_soybean).*(22./390);
LWRF_alfalfa_corn = (LWRF_LST_alfalfa_corn+LWRF_emi_alfalfa_corn).*(22./390);
LWRF_alfalfa_soybean = (LWRF_LST_alfalfa_soybean+LWRF_emi_alfalfa_soybean).*(22./390);