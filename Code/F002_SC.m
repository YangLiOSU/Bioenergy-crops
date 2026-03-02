%% 
clc
clear
close all

root_dir = '/Users/liyang/Documents/Study/';
FigTab_out = sprintf('%sBiophysical Crops/Figures final/final wrap up updated/',root_dir);
%%
cd '/Users/liyang/Documents/Study/Biophysical Crops/Data final/SWRF_TOA'
load TOA_SWRF_alfalfa_corn.mat
load TOA_SWRF_sugarbeets_corn.mat
load TOA_SWRF_switchgrass_corn.mat
load TOA_SWRF_alfalfa_soybean.mat
load TOA_SWRF_sugarbeets_soybean.mat
load TOA_SWRF_switchgrass_soybean.mat
load TOA_SWRF_corn_soybean.mat

cd '/Users/liyang/Documents/Study/Biophysical Crops/Data final/LWRF_LST'
load LWRF_alfalfa_corn.mat
load LWRF_sugarbeets_corn.mat
load LWRF_switchgrass_corn.mat
load LWRF_alfalfa_soybean.mat
load LWRF_sugarbeets_soybean.mat
load LWRF_switchgrass_soybean.mat
load LWRF_corn_soybean.mat

cd '/Users/liyang/Documents/Study/Biophysical Crops/Data final/LWRF_TOA/LWRF_TOA_ET/monthly'
load LWRF_TOA_ET_Monthly_alfalfa_corn.mat
load LWRF_TOA_ET_Monthly_sugarbeets_corn.mat
load LWRF_TOA_ET_Monthly_switchgrass_corn.mat
load LWRF_TOA_ET_Monthly_alfalfa_soybean.mat
load LWRF_TOA_ET_Monthly_sugarbeets_soybean.mat
load LWRF_TOA_ET_Monthly_switchgrass_soybean.mat
load LWRF_TOA_ET_Monthly_corn_soybean.mat

%%
TOA_LWRF_alfalfa_corn = LWRF_alfalfa_corn.*(22./390)+LWRF_TOA_ET_alfalfa_corn; 
TOA_LWRF_sugarbeets_corn = LWRF_sugarbeets_corn.*(22./390)+LWRF_TOA_ET_sugarbeets_corn; 
TOA_LWRF_switchgrass_corn = LWRF_switchgrass_corn.*(22./390)+LWRF_TOA_ET_switchgrass_corn; 
TOA_LWRF_alfalfa_soybean = LWRF_alfalfa_soybean.*(22./390)+LWRF_TOA_ET_alfalfa_soybean; 
TOA_LWRF_sugarbeets_soybean = LWRF_sugarbeets_soybean.*(22./390)+LWRF_TOA_ET_sugarbeets_soybean; 
TOA_LWRF_switchgrass_soybean = LWRF_switchgrass_soybean.*(22./390)+LWRF_TOA_ET_switchgrass_soybean; 
TOA_LWRF_corn_soybean = LWRF_corn_soybean.*(22./390)+LWRF_TOA_ET_corn_soybean; 

%%
TOA_RF_alfalfa_corn = Alfalfa_Corn_SWRF_TOA + TOA_LWRF_alfalfa_corn;
TOA_RF_sugarbeets_corn = Sugarbeets_Corn_SWRF_TOA + TOA_LWRF_sugarbeets_corn;
TOA_RF_switchgrass_corn = Switchgrass_Corn_SWRF_TOA + TOA_LWRF_switchgrass_corn;
TOA_RF_alfalfa_soybean = Alfalfa_Soybean_SWRF_TOA + TOA_LWRF_alfalfa_soybean;
TOA_RF_sugarbeets_soybean = Sugarbeets_Soybean_SWRF_TOA + TOA_LWRF_sugarbeets_soybean;
TOA_RF_switchgrass_soybean = Switchgrass_Soybean_SWRF_TOA + TOA_LWRF_switchgrass_soybean;
TOA_RF_corn_soybean = Corn_Soybean_SWRF_TOA + TOA_LWRF_corn_soybean;

%% annual
x1 = mean(TOA_RF_alfalfa_corn,2,'omitnan'); 
mean1 = mean(x1,'omitnan'); 

x2 = mean(TOA_RF_sugarbeets_corn,2,'omitnan'); 
mean2 = mean(x2,'omitnan'); 

x3 = mean(TOA_RF_switchgrass_corn,2,'omitnan'); 
mean3 = mean(x3,'omitnan'); 

x4 = mean(TOA_RF_alfalfa_soybean,2,'omitnan'); 
mean4 = mean(x4,'omitnan'); 

x5 = mean(TOA_RF_sugarbeets_soybean,2,'omitnan'); 
mean5 = mean(x5,'omitnan'); 

x6 = mean(TOA_RF_switchgrass_soybean,2,'omitnan'); 
mean6 = mean(x6,'omitnan'); 

x7 = mean(TOA_RF_corn_soybean,2,'omitnan'); 
mean7 = mean(x7,'omitnan'); 


%% globally
% mean1_global = mean1.*900.*size(TOA_RF_alfalfa_corn,1)./(510.1.*10^12);
% mean2_global = mean2.*900.*size(TOA_RF_sugarbeets_corn,1)./(510.1.*10^12);
% mean3_global = mean3.*900.*size(TOA_RF_switchgrass_corn,1)./(510.1.*10^12);
% mean4_global = mean4.*900.*size(TOA_RF_alfalfa_soybean,1)./(510.1.*10^12);
% mean5_global = mean5.*900.*size(TOA_RF_sugarbeets_soybean,1)./(510.1.*10^12);
% mean6_global = mean6.*900.*size(TOA_RF_switchgrass_soybean,1)./(510.1.*10^12);
% mean7_global = mean7.*900.*size(TOA_RF_corn_soybean,1)./(510.1.*10^12);

mean1_global = mean1./(510.1.*10^12);
mean2_global = mean2./(510.1.*10^12);
mean3_global = mean3./(510.1.*10^12);
mean4_global = mean4./(510.1.*10^12);
mean5_global = mean5./(510.1.*10^12);
mean6_global = mean6./(510.1.*10^12);
mean7_global = mean7./(510.1.*10^12);

%% read in SCF
cd '/Users/liyang/Documents/Study/Biophysical Crops/Data/SCF'
SCF = readtable('output_from_DICE.xlsx','PreserveVariableNames',true);
SC_BioPhysicalForcing = table2array(SCF(1:36,12))*(10^12); % 1~86 is 2015 to 2100

%% social cost of biophysicla forcing
SC_TOA_BPF_alfalfa_corn = mean1_global.*SC_BioPhysicalForcing.*10000;
SC_TOA_BPF_sugarbeets_corn = mean2_global.*SC_BioPhysicalForcing.*10000;
SC_TOA_BPF_switchgrass_corn = mean3_global.*SC_BioPhysicalForcing.*10000;
SC_TOA_BPF_alfalfa_soybean = mean4_global.*SC_BioPhysicalForcing.*10000;
SC_TOA_BPF_sugarbeets_soybean = mean5_global.*SC_BioPhysicalForcing.*10000;
SC_TOA_BPF_switchgrass_soybean = mean6_global.*SC_BioPhysicalForcing.*10000;
SC_TOA_BPF_corn_soybean = mean7_global.*SC_BioPhysicalForcing.*10000;

labels = { ... 
    'corn \rightarrow alfalfa', ... 
    'corn \rightarrow sugar beet', ... 
    'corn \rightarrow switchgrass', ... 
    'soybean \rightarrow alfalfa', ... 
    'soybean \rightarrow sugar beet', ... 
    'soybean \rightarrow switchgrass', ... 
    'soybean \rightarrow corn' ... 
    };
%%
SC_BPF = [SC_TOA_BPF_alfalfa_corn SC_TOA_BPF_sugarbeets_corn SC_TOA_BPF_switchgrass_corn...
    SC_TOA_BPF_alfalfa_soybean SC_TOA_BPF_sugarbeets_soybean SC_TOA_BPF_switchgrass_soybean SC_TOA_BPF_corn_soybean];
x = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36];

figure('Theme','light','Position',[100 100 800 400]);
ax = axes; hold(ax,'on');

% --- Plot lines first (important!)
h = plot(ax, x, SC_BPF, 'LineWidth', 1.5);

% --- Your colororder (keep exactly once)
c1 = [49, 55, 253]./255;
c2 = [29, 111, 87]./255;
c3 = [241, 143, 1]./255;
c4 = [131, 144, 250]./255;
c5 = [106, 153, 78]./255;
c6 = [250, 199, 72]./255;
c7 = [32, 42, 47]./255;
colororder(ax, [c1;c2;c3;c4;c5;c6;c7]);

% --- Axes limits / ticks (set xlim before patches)
xlim(ax,[1 36]);
majorX = [1 6 16 26 36];
ax.XTick = majorX;
ax.XTickLabel = {'2015','2020','2030','2040','2050'};
ax.XMinorTick = 'off';
ax.FontSize = 14;

% --- NOW get final axis limits and draw background
yl = ylim(ax);
xl = xlim(ax);

warmColor = [159, 52, 124]/255;  % light warm
coolColor = [71, 109, 93]/255;  % light cool
bgAlpha   = 0.1;

pTop = patch(ax, ...
    [xl(1) xl(2) xl(2) xl(1)], ...
    [0     0     yl(2) yl(2)], ...
    warmColor, 'EdgeColor','none', 'FaceAlpha',bgAlpha, 'HitTest','off');

pBot = patch(ax, ...
    [xl(1) xl(2) xl(2) xl(1)], ...
    [yl(1) yl(1) 0     0    ], ...
    coolColor, 'EdgeColor','none', 'FaceAlpha',bgAlpha, 'HitTest','off');

% --- Send patches behind the lines (critical)
uistack(pTop, 'bottom');
uistack(pBot, 'bottom');

% --- Remove dashed zero line (optional)
% yline(ax,0,'--','Color',[0 0 0],'LineWidth',2)  % <-- delete/comment this

% --- Final styling
ax.Box = 'off';
ylabel(ax,'SC of biophysical forcing ($ ha^{-1} yr^{-1})','FontSize',14);

xline(ax, 6,  '--', 'Color',[0.4 0.4 0.4], 'LineWidth',2);
xline(ax, 16, '--', 'Color',[0.4 0.4 0.4], 'LineWidth',2);
xline(ax, 26, '--', 'Color',[0.4 0.4 0.4], 'LineWidth',2);

% save
titleis = 'Social cost of biophysical forcing';
OutName = sprintf('%s%s.jpg', FigTab_out, titleis);
% print(gcf, '-djpeg', '-r600', OutName);
%% Inputs
years = (2015:2050)';              % 36x1

% Your 7 colors (normalized)
barColors = [c1;c2;c3;c4;c5;c6;c7];

% ------------------------------------------------------------
% Option A: End-to-end average rate (recommended)
% ------------------------------------------------------------
dt = years(end) - years(1)+1;                 % 35 years
rateA = (SC_BPF(end,:) - SC_BPF(1,:)) / dt; % 1x7  ($ ha^-1 yr^-1)

% ------------------------------------------------------------
% Option B: Linear-fit average rate (alternative)
% ------------------------------------------------------------
rateB = nan(1,7);
for i = 1:7
    p = polyfit(years, SC_BPF(:,i), 1);
    rateB(i) = p(1);
end

% Choose which rate to plot
rate = rateB;  % <- switch to rateB if you prefer regression slope

% ------------------------------------------------------------
% Rank rates from largest to smallest
% ------------------------------------------------------------
[rate_sorted, idx] = sort(rate, 'descend');

labels_sorted = labels(idx);
colors_sorted = barColors(idx,:);

% ------------------------------------------------------------
% Ranked bar plot
% ------------------------------------------------------------
figure('Theme','light','Position',[100 100 520 420]);
ax = axes; hold(ax,'on');

% -----------------------------
% 1. Bar plot (draw first)
% -----------------------------
b = bar(ax, rate_sorted, 0.75);
b.FaceColor = 'flat';
b.CData = colors_sorted;
b.EdgeColor = 'none';
b.FaceAlpha = 0.8;

% Zero line
yline(ax, 0, '-', 'LineWidth',1.2);

% -----------------------------
% 2. Axes formatting (set early)
% -----------------------------
ax.Box = 'off';
ax.TickDir = 'out';
ax.LineWidth = 1.2;
ax.FontName = 'Arial';
ax.FontSize = 14;

ax.XTick = 1:7;
ax.XTickLabel = [];
xtickangle(ax, 25);

ylabel(ax, 'Averaged change rate ($ ha^{-1} yr^{-1})', 'FontSize',14);

% Fix y-limits BEFORE background
ylim([-8 3])
xlim([0,8])

% -----------------------------
% 3. Background shading
% -----------------------------
yl = ylim(ax);
xl = xlim(ax);

% warmColor = [1.0 0.85 0.75];   % light warm
% coolColor = [0.85 0.92 1.0];   % light cool
% bgAlpha   = 0.35;

% Positive background
pTop = patch(ax, ...
    [xl(1) xl(2) xl(2) xl(1)], ...
    [0     0     yl(2) yl(2)], ...
    warmColor, ...
    'EdgeColor','none', ...
    'FaceAlpha',bgAlpha, ...
    'HitTest','off');

% Negative background
pBot = patch(ax, ...
    [xl(1) xl(2) xl(2) xl(1)], ...
    [yl(1) yl(1) 0     0    ], ...
    coolColor, ...
    'EdgeColor','none', ...
    'FaceAlpha',bgAlpha, ...
    'HitTest','off');

% Push background to bottom
uistack(pTop,'bottom');
uistack(pBot,'bottom');

% -----------------------------
% 4. Annotate values
% -----------------------------
yl = ylim(ax);
dy = 0.005 * range(yl);

for i = 1:7
    y = rate_sorted(i);
    if y >= 0
        va = 'bottom'; ytxt = y + dy;
    else
        va = 'top';    ytxt = y - dy;
    end

    text(ax, i, ytxt, sprintf('%.2f', y), ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment',va, ...
        'FontSize',12);
end

% save
titleis = 'Change rate of social cost of biophysical forcing';
OutName = sprintf('%s%s.jpg', FigTab_out, titleis);
% print(gcf, '-djpeg', '-r600', OutName);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%  social cost of biogeochemical forcing
SC_BioChemicalForcing = table2array(SCF(1:36,11)); % 1~86 is 2015 to 2100

% unit: tCO2 e-C ha-1 yr-1 
TOA_BCF_corn = -2.25;
TOA_BCF_soybean = -0.55;

TOA_BCF_alfalfa = -2.63;
TOA_BCF_sugarbeets = -7;
TOA_BCF_switchgrass = -2.1;
 
SC_TOA_BCF_alfalfa_corn = (TOA_BCF_alfalfa-TOA_BCF_corn).*SC_BioChemicalForcing;
SC_TOA_BCF_sugarbeets_corn = (TOA_BCF_sugarbeets-TOA_BCF_corn).*SC_BioChemicalForcing;
SC_TOA_BCF_switchgrass_corn = (TOA_BCF_switchgrass-TOA_BCF_corn).*SC_BioChemicalForcing;
SC_TOA_BCF_alfalfa_soybean = (TOA_BCF_alfalfa-TOA_BCF_soybean).*SC_BioChemicalForcing;
SC_TOA_BCF_sugarbeets_soybean = (TOA_BCF_sugarbeets-TOA_BCF_soybean).*SC_BioChemicalForcing;
SC_TOA_BCF_switchgrass_soybean = (TOA_BCF_switchgrass-TOA_BCF_soybean).*SC_BioChemicalForcing;
SC_TOA_BCF_corn_soybean = (TOA_BCF_corn-TOA_BCF_soybean).*SC_BioChemicalForcing;

SC_BCF = [SC_TOA_BCF_alfalfa_corn SC_TOA_BCF_sugarbeets_corn SC_TOA_BCF_switchgrass_corn...
    SC_TOA_BCF_alfalfa_soybean SC_TOA_BCF_sugarbeets_soybean SC_TOA_BCF_switchgrass_soybean SC_TOA_BCF_corn_soybean];

figure('Theme','light','Position',[100 100 800 400]);
ax = axes; hold(ax,'on');

% --- Plot lines first (important!)
h = plot(ax, x, SC_BCF, 'LineWidth', 1.5);
colororder(ax, [c1;c2;c3;c4;c5;c6;c7]);

% --- Axes limits / ticks (set xlim before patches)
xlim(ax,[1 36]);
majorX = [1 6 16 26 36];
ax.XTick = majorX;
ax.XTickLabel = {'2015','2020','2030','2040','2050'};
ax.XMinorTick = 'off';
ax.FontSize = 14;

% --- NOW get final axis limits and draw background
yl = ylim(ax);
xl = xlim(ax);

pTop = patch(ax, ...
    [xl(1) xl(2) xl(2) xl(1)], ...
    [0     0     yl(2) yl(2)], ...
    warmColor, 'EdgeColor','none', 'FaceAlpha',bgAlpha, 'HitTest','off');

pBot = patch(ax, ...
    [xl(1) xl(2) xl(2) xl(1)], ...
    [yl(1) yl(1) 0     0    ], ...
    coolColor, 'EdgeColor','none', 'FaceAlpha',bgAlpha, 'HitTest','off');

% --- Send patches behind the lines (critical)
uistack(pTop, 'bottom');
uistack(pBot, 'bottom');

% --- Remove dashed zero line (optional)
% yline(ax,0,'--','Color',[0 0 0],'LineWidth',2)  % <-- delete/comment this

% --- Final styling
ax.Box = 'off';
ylabel(ax,'SC of biogeochemical forcing ($ ha^{-1} yr^{-1})','FontSize',14);

xline(ax, 6,  '--', 'Color',[0.4 0.4 0.4], 'LineWidth',2);
xline(ax, 16, '--', 'Color',[0.4 0.4 0.4], 'LineWidth',2);
xline(ax, 26, '--', 'Color',[0.4 0.4 0.4], 'LineWidth',2);

% save
titleis = 'Social cost of biogeochemical forcing';
OutName = sprintf('%s%s.jpg', FigTab_out, titleis);
% print(gcf, '-djpeg', '-r600', OutName);

%% Inputs
years = (2015:2050)';              % 36x1

% ------------------------------------------------------------
% Option A: End-to-end average rate (recommended)
% ------------------------------------------------------------
dt = years(end) - years(1)+1;                 % 35 years
rateA = (SC_BCF(end,:) - SC_BCF(1,:)) / dt; % 1x7  ($ ha^-1 yr^-1)

% ------------------------------------------------------------
% Option B: Linear-fit average rate (alternative)
% ------------------------------------------------------------
rateB = nan(1,7);
for i = 1:7
    p = polyfit(years, SC_BCF(:,i), 1);
    rateB(i) = p(1);
end

% Choose which rate to plot
rate = rateB;  % <- switch to rateB if you prefer regression slope

% ------------------------------------------------------------
% Rank rates from largest to smallest
% ------------------------------------------------------------
[rate_sorted, idx] = sort(rate, 'descend');

labels_sorted = labels(idx);
colors_sorted = barColors(idx,:);

% ------------------------------------------------------------
% Ranked bar plot
% ------------------------------------------------------------
figure('Theme','light','Position',[100 100 520 420]);
ax = axes; hold(ax,'on');

% -----------------------------
% 1. Bar plot (draw first)
% -----------------------------
b = bar(ax, rate_sorted, 0.75);
b.FaceColor = 'flat';
b.CData = colors_sorted;
b.EdgeColor = 'none';
b.FaceAlpha = 0.8;

% Zero line
yline(ax, 0, '-', 'LineWidth',1.2);

% -----------------------------
% 2. Axes formatting (set early)
% -----------------------------
ax.Box = 'off';
ax.TickDir = 'out';
ax.LineWidth = 1.2;
ax.FontName = 'Arial';
ax.FontSize = 14;

ax.XTick = 1:7;
ax.XTickLabel = [];
xtickangle(ax, 25);

ylabel(ax, 'Averaged change rate ($ ha^{-1} yr^{-1})', 'FontSize',14);

% Fix y-limits BEFORE background
ylim([-8 3])
xlim([0,8])

% -----------------------------
% 3. Background shading
% -----------------------------
yl = ylim(ax);
xl = xlim(ax);

% warmColor = [1.0 0.85 0.75];   % light warm
% coolColor = [0.85 0.92 1.0];   % light cool
% bgAlpha   = 0.35;

% Positive background
pTop = patch(ax, ...
    [xl(1) xl(2) xl(2) xl(1)], ...
    [0     0     yl(2) yl(2)], ...
    warmColor, ...
    'EdgeColor','none', ...
    'FaceAlpha',bgAlpha, ...
    'HitTest','off');

% Negative background
pBot = patch(ax, ...
    [xl(1) xl(2) xl(2) xl(1)], ...
    [yl(1) yl(1) 0     0    ], ...
    coolColor, ...
    'EdgeColor','none', ...
    'FaceAlpha',bgAlpha, ...
    'HitTest','off');

% Push background to bottom
uistack(pTop,'bottom');
uistack(pBot,'bottom');

% -----------------------------
% 4. Annotate values
% -----------------------------
yl = ylim(ax);
dy = 0.005 * range(yl);

for i = 1:7
    y = rate_sorted(i);
    if y >= 0
        va = 'bottom'; ytxt = y + dy;
    else
        va = 'top';    ytxt = y - dy;
    end

    text(ax, i, ytxt, sprintf('%.2f', y), ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment',va, ...
        'FontSize',12);
end

% save
titleis = 'Change rate of social cost of biogeochemical forcing';
OutName = sprintf('%s%s.jpg', FigTab_out, titleis);
% print(gcf, '-djpeg', '-r600', OutName);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% social cost of both forcing
SC_Forcing = SC_BPF+ SC_BCF;
% SC_Forcing = SC_Forcing(:,[1:3,7,4:6]);
SC_Forcing = SC_Forcing(:,[1,4,2,5,3,6,7]);


figure('Theme','light','Position',[100 100 800 400]);
ax = axes; hold(ax,'on');

% --- Plot lines first (important!)
h = plot(ax, x, SC_Forcing, 'LineWidth', 1.5);

% --- Your colororder (keep exactly once)
c1 = [49, 55, 253]./255;
c2 = [131, 144, 250]./255;
c3 = [29, 111, 87]./255;
c4 = [106, 153, 78]./255;
c5 = [241, 143, 1]./255;
c6 = [250, 199, 72]./255;
c7 = [32, 42, 47]./255;
colororder(ax, [c1;c2;c3;c4;c5;c6;c7]);
barColors = [c1;c2;c3;c4;c5;c6;c7]; % update barColors

% % --- adjust the legend
% ax = gca;
% ax.Units = 'normalized';
% ax.Position = [0.08 0.12 0.68 0.80];   % leave right margin for legend
% 
% 
% lgd = legend( ...
%     {'aa          bb','         ','         ','         ','         ','         ','         '}, ...
%     'FontSize',11, ...
%     'Box','off');
% 
% lgd.Units = 'normalized';
% lgd.Location = 'none';
% 
% lgd.Position = [0.80 0.18 0.18 0.68];  % [x y width height]
% 
% pos = lgd.Position;
% pos(4) = 0.60;   % increase height → more space between rows
% lgd.Position = pos;

% --- Axes limits / ticks (set xlim before patches)
xlim(ax,[1 36]);
majorX = [1 6 16 26 36];
ax.XTick = majorX;
ax.XTickLabel = {'2015','2020','2030','2040','2050'};
ax.XMinorTick = 'off';
ax.FontSize = 14;

% --- NOW get final axis limits and draw background
yl = ylim(ax);
xl = xlim(ax);

% --- background color
warmColor = [159, 52, 124]/255;  % light warm
coolColor = [71, 109, 93]/255;  % light cool
bgAlpha   = 0.1;

pTop = patch(ax, ...
    [xl(1) xl(2) xl(2) xl(1)], ...
    [0     0     yl(2) yl(2)], ...
    warmColor, 'EdgeColor','none', 'FaceAlpha',bgAlpha, 'HitTest','off');
pTop.Annotation.LegendInformation.IconDisplayStyle = 'off';

pBot = patch(ax, ...
    [xl(1) xl(2) xl(2) xl(1)], ...
    [yl(1) yl(1) 0     0    ], ...
    coolColor, 'EdgeColor','none', 'FaceAlpha',bgAlpha, 'HitTest','off');
pBot.Annotation.LegendInformation.IconDisplayStyle = 'off';

% --- Send patches behind the lines (critical)
uistack(pTop, 'bottom');
uistack(pBot, 'bottom');

% --- Remove dashed zero line (optional)
% yline(ax,0,'--','Color',[0 0 0],'LineWidth',2)  % <-- delete/comment this

% --- Final styling
ax.Box = 'off';
ylabel(ax,'SC of total radiative forcing ($ ha^{-1} yr^{-1})','FontSize',14);

xline(ax, 6,  '--', 'Color',[0.4 0.4 0.4], 'LineWidth',2);
xline(ax, 16, '--', 'Color',[0.4 0.4 0.4], 'LineWidth',2);
xline(ax, 26, '--', 'Color',[0.4 0.4 0.4], 'LineWidth',2);

% save
titleis = 'Social cost of total radiative forcing';
OutName = sprintf('%s%s.jpg', FigTab_out, titleis);
% print(gcf, '-djpeg', '-r600', OutName);
%% Inputs
years = (2015:2050)';              % 36x1

% ------------------------------------------------------------
% Option A: End-to-end average rate (recommended)
% ------------------------------------------------------------
dt = years(end) - years(1)+1;                 % 35 years
rateA = (SC_Forcing(end,:) - SC_Forcing(1,:)) / dt; % 1x7  ($ ha^-1 yr^-1)

% ------------------------------------------------------------
% Option B: Linear-fit average rate (alternative)
% ------------------------------------------------------------
rateB = nan(1,7);
for i = 1:7
    p = polyfit(years, SC_Forcing(:,i), 1);
    rateB(i) = p(1);
end

% Choose which rate to plot
rate = rateB;  % <- switch to rateB if you prefer regression slope

% ------------------------------------------------------------
% Rank rates from largest to smallest
% ------------------------------------------------------------
[rate_sorted, idx] = sort(rate, 'descend');

labels_sorted = labels(idx);
colors_sorted = barColors(idx,:);

% ------------------------------------------------------------
% Ranked bar plot
% ------------------------------------------------------------
figure('Theme','light','Position',[100 100 520 420]);
ax = axes; hold(ax,'on');

% -----------------------------
% 1. Bar plot (draw first)
% -----------------------------
b = bar(ax, rate_sorted, 0.75);
b.FaceColor = 'flat';
b.CData = colors_sorted;
b.EdgeColor = 'none';
b.FaceAlpha = 0.8;

% Zero line
yline(ax, 0, '-', 'LineWidth',1.2);

% -----------------------------
% 2. Axes formatting (set early)
% -----------------------------
ax.Box = 'off';
ax.TickDir = 'out';
ax.LineWidth = 1.2;
ax.FontName = 'Arial';
ax.FontSize = 14;

ax.XTick = 1:7;
ax.XTickLabel = [];
xtickangle(ax, 25);

ylabel(ax, 'Averaged change rate ($ ha^{-1} yr^{-1})', 'FontSize',14);

% Fix y-limits BEFORE background
ylim([-8 3])
xlim([0,8])

% -----------------------------
% 3. Background shading
% -----------------------------
yl = ylim(ax);
xl = xlim(ax);

% warmColor = [1.0 0.85 0.75];   % light warm
% coolColor = [0.85 0.92 1.0];   % light cool
% bgAlpha   = 0.35;

% Positive background
pTop = patch(ax, ...
    [xl(1) xl(2) xl(2) xl(1)], ...
    [0     0     yl(2) yl(2)], ...
    warmColor, ...
    'EdgeColor','none', ...
    'FaceAlpha',bgAlpha, ...
    'HitTest','off');

% Negative background
pBot = patch(ax, ...
    [xl(1) xl(2) xl(2) xl(1)], ...
    [yl(1) yl(1) 0     0    ], ...
    coolColor, ...
    'EdgeColor','none', ...
    'FaceAlpha',bgAlpha, ...
    'HitTest','off');

% Push background to bottom
uistack(pTop,'bottom');
uistack(pBot,'bottom');

% -----------------------------
% 4. Annotate values
% -----------------------------
yl = ylim(ax);
dy = 0.005 * range(yl);

for i = 1:7
    y = rate_sorted(i);
    if y >= 0
        va = 'bottom'; ytxt = y + dy;
    else
        va = 'top';    ytxt = y - dy;
    end

    text(ax, i, ytxt, sprintf('%.2f', y), ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment',va, ...
        'FontSize',12);
end

% save
titleis = 'Change rate of social cost of total radiative forcing';
OutName = sprintf('%s%s.jpg', FigTab_out, titleis);
% print(gcf, '-djpeg', '-r600', OutName);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%