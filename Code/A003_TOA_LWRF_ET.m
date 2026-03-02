%%
clc
clear
close all

%%
cd '/.../Data/ET/'
% load 'deltaET_8days_corn_soybean.mat'
% load 'deltaET_8days_switchgrass_corn.mat'
% load 'deltaET_8days_switchgrass_soybean.mat'
% load 'deltaET_8days_sugarbeets_corn.mat'
% load 'deltaET_8days_sugarbeets_soybean.mat'
% load 'deltaET_8days_alfalfa_corn.mat'
load 'deltaET_8days_alfalfa_soybean.mat'
deltaET_8days = deltaET_crop_ctrl;
deltaET = deltaET_8days./8; % from kg/8days to kg/day

figure
for i = 1:size(deltaET,1)
    cur = deltaET(i,:)
    plot(cur)
    hold on 
    pause
end
hold off
%%
deltaET = [deltaET,deltaET];

%%
clc
delta_WaterVapor = [];
% for j = 1:pixN
%     for i = 1:46
%         tend = 46+i;
%         tstart = tend-46+1;
%         T= tstart:tend;
%         delta_WaterVapor(j,i)=sum( deltaET(j,i).*exp(-(tend-T).*8/10 )*8);
%     end
% end
% figure
for j = 1:pixN
    for i = 1:46
        tend = 46+i;
        tstart = tend-46+1;
        T= tstart:tend;
        delta_WaterVapor(j,i)=sum( deltaET(j,i).*exp(-(tend-T).*8/10 )*8);
    end

end

%% LWRF 
LWRF_TOA_ET = 0.83.*delta_WaterVapor;

%%
% save('/.../LWRF_TOA_ET/LWRF_TOA_ET_corn_soybean.mat','LWRF_TOA_ET');
% save('/.../LWRF_TOA_ET/LWRF_TOA_ET_switchgrass_corn.mat','LWRF_TOA_ET');
% save('/.../LWRF_TOA_ET/LWRF_TOA_ET_switchgrass_soybean.mat','LWRF_TOA_ET')
% save('/.../LWRF_TOA_ET/LWRF_TOA_ET_sugarbeets_corn.mat','LWRF_TOA_ET');
% save('/.../LWRF_TOA_ET/LWRF_TOA_ET_sugarbeets_soybean.mat','LWRF_TOA_ET');
% save('/.../LWRF_TOA_ET/LWRF_TOA_ET_alfalfa_corn.mat','LWRF_TOA_ET');
save('/.../LWRF_TOA_ET/LWRF_TOA_ET_alfalfa_soybean.mat','LWRF_TOA_ET');
