clc
clear
close all

root_dir = '/Users/liyang/Documents/Study/';
FigTab_out = sprintf('%sBiophysical Crops/Figures final/final wrap up updated/',root_dir);

% unit: tCO2 e-C ha-1 yr-1 
TOA_BCF_corn = -2.25;
TOA_BCF_soybean = -0.55;

TOA_BCF_alfalfa = -2.63;
TOA_BCF_sugarbeets = -7;
TOA_BCF_switchgrass = -2.1;
 
TOA_BCF_alfalfa_corn = TOA_BCF_alfalfa-TOA_BCF_corn;
TOA_BCF_sugarbeets_corn = TOA_BCF_sugarbeets-TOA_BCF_corn;
TOA_BCF_switchgrass_corn = TOA_BCF_switchgrass-TOA_BCF_corn;
TOA_BCF_alfalfa_soybean = TOA_BCF_alfalfa-TOA_BCF_soybean;
TOA_BCF_sugarbeets_soybean = TOA_BCF_sugarbeets-TOA_BCF_soybean;
TOA_BCF_switchgrass_soybean = TOA_BCF_switchgrass-TOA_BCF_soybean;
TOA_BCF_corn_soybean = TOA_BCF_corn-TOA_BCF_soybean;

mean = [TOA_BCF_alfalfa_corn; TOA_BCF_alfalfa_soybean; TOA_BCF_sugarbeets_corn; TOA_BCF_sugarbeets_soybean;...
    TOA_BCF_switchgrass_corn; TOA_BCF_switchgrass_soybean; TOA_BCF_corn_soybean];
cats2= categorical({'a','b','c','d','e','f','g'});

% plot horizontal bars
fig = figure('Theme','light');
fig.Position = [100 100 1200 600];

% ---------- Left subplot ----------
ax1 = subplot(1,2,1);   % <--- store handle ONCE
cats1 = categorical({'a','b','c','d','e'});

b1 = bar(ax1, cats1, [TOA_BCF_corn,TOA_BCF_soybean,TOA_BCF_alfalfa,TOA_BCF_sugarbeets,TOA_BCF_switchgrass], ...
    'FaceColor',[0.75,0.75,0.75], 'EdgeColor','k', 'LineWidth',2, 'BaseValue',0);
b1.BaseLine.LineWidth = 1.5;
set(ax1,'FontSize',18);
ylim(ax1,[-8 0]);
box(ax1,'on');
ylabel(ax1, { ...
    'GHG savings (tCO_{2} eq ha^{-1} yr^{-1})', ...
});
t1 = title('GHG savings relative to fossil fuels','FontSize',18);
t1.Position(2) = t1.Position(2) + 0.3;
ax1.XTickLabel = [];

% ---------- Right subplot ----------
c1 = [49, 55, 253]./255;
c2 = [131, 144, 250]./255;
c3 = [29, 111, 87]./255;
c4 = [106, 153, 78]./255;
c5 = [241, 143, 1]./255;
c6 = [250, 199, 72]./255;
c7 = [32, 42, 47]./255;
C = [c1;c2;c3;c4;c5;c6;c7];

ax2 = subplot(1,2,2);   % <--- store handle ONCE
b2 = bar(ax2, cats2, mean, ...
    'EdgeColor','none', 'LineWidth',2, 'BaseValue',0);
b2.FaceColor = 'flat';   
b2.CData = C; 
b2.FaceAlpha = 0.8;      % transparency

b2.BaseLine.LineWidth = 1.5;
set(ax2,'FontSize',18);
ylim(ax2,[-8 2]);
box(ax2,'on');
ylabel(ax2,'GHG savings (tCO_{2} eq ha^{-1} yr^{-1} )');
t2 = title('GHG savings between bioenergy crops','FontSize',18);
t2.Position(2) = t2.Position(2) + 0.3;
ax2.XTickLabel = [];

% ========== Resize panels (DO NOT call subplot again) ==========

bottom = 0.15;
height = 0.75;
gap = 0.05;

left_width  = 0.30;
right_width = 0.48;

ax1.Position = [0.10, bottom, left_width,  height];
ax2.Position = [0.15 + left_width + gap, bottom, right_width, height];

drawnow;  % finalize after resizing

% ===== Background patches =====
warmColor = [159, 52, 124]/255;
coolColor = [71, 109, 93]/255;
bgAlpha   = 0.10;

ax2.Units = 'normalized';
axPos = ax2.Position;   % [x y width height] in figure space

yl = ax2.YLim;          % data limits
y0_frac = (0 - yl(1)) / (yl(2) - yl(1));   % 0 position in [0,1]

% ---- Warm (positive)
annotation('rectangle', ...
    [axPos(1), ...
     axPos(2) + y0_frac*axPos(4), ...
     axPos(3), ...
     (1 - y0_frac)*axPos(4)], ...
    'FaceColor', warmColor, ...
    'EdgeColor','none', ...
    'FaceAlpha', bgAlpha);

% ---- Cool (negative)
annotation('rectangle', ...
    [axPos(1), ...
     axPos(2), ...
     axPos(3), ...
     y0_frac*axPos(4)], ...
    'FaceColor', coolColor, ...
    'EdgeColor','none', ...
    'FaceAlpha', bgAlpha);

%%
titleis = 'GHG savings';
OutName = sprintf('%s%s.jpg', FigTab_out, titleis);
print(gcf, '-djpeg', '-r600', OutName);