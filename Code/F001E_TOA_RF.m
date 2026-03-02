%% 
clc
clear
close all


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

%% -----------------------------
% 1) Labels + vectors (ORIGINAL ORDER)
% -----------------------------
labels = { ...
    'corn to alfalfa', ...
    'corn to sugar beet', ...
    'corn to switchgrass', ...
    'soybean to alfalfa', ...
    'soybean to sugar beet', ...
    'soybean to switchgrass', ...
    'soybean to corn' ...
};

k = numel(labels);
data = cell(k,1);

% each matrix is (pixels x 12 months), take per-pixel mean across months
data{1} = mean(TOA_RF_alfalfa_corn,        2,'omitnan');  % corn -> alfalfa
data{2} = mean(TOA_RF_alfalfa_soybean,     2,'omitnan');  % soybean -> alfalfa
data{3} = mean(TOA_RF_sugarbeets_corn,     2,'omitnan');  % corn -> sugar beet
data{4} = mean(TOA_RF_sugarbeets_soybean,  2,'omitnan');  % soybean -> sugar beet
data{5} = mean(TOA_RF_switchgrass_corn,    2,'omitnan');  % corn -> switchgrass
data{6} = mean(TOA_RF_switchgrass_soybean, 2,'omitnan');  % soybean -> switchgrass
data{7} = mean(TOA_RF_corn_soybean,        2,'omitnan');  % soybean -> corn

% clean: ensure column vectors, remove NaNs
for i = 1:k
    xi = data{i};
    xi = xi(:);
    xi = xi(~isnan(xi));
    data{i} = xi;
end

assert(numel(labels) == numel(data), 'labels and data must have the same length.');

%% -----------------------------
% 2) Summary stats (mean + bootstrap CI) + pos/neg counts
% -----------------------------
nboot = 1500;          % bootstrap reps
alpha = 0.05;          % 95% CI

mu  = nan(k,1);
ciL = nan(k,1);
ciU = nan(k,1);
nPos = zeros(k,1);
nNeg = zeros(k,1);
pPos = nan(k,1);
pNeg = nan(k,1);

for i = 1:k
    xi = data{i};
    mu(i) = mean(xi,'omitnan');

    % bootstrap CI for mean
    n = numel(xi);
    idx = randi(n, [n, nboot]);
    boots = mean(xi(idx), 1);
    ciL(i) = quantile(boots, alpha/2);
    ciU(i) = quantile(boots, 1 - alpha/2);

    % counts (exclude exact zeros)
    nPos(i) = sum(xi > 0);
    nNeg(i) = sum(xi < 0);

    nTot = nPos(i) + nNeg(i);
    pPos(i) = 100 * nPos(i) / max(nTot,1);
    pNeg(i) = 100 * nNeg(i) / max(nTot,1);
end

nTot = [24983,13086,3060,11579,13078,3061,50035];
%% -----------------------------
% 3) Plot (VERTICAL: LEFT-half violin + mean/CI + RIGHT-side bars + right count axis)
% -----------------------------

% -------- Forcing axis limits --------
ylimVals   = [-15 15];
yticksVals = -15:5:15;

% -------- Colors --------
colWarm = [159, 52, 124]/255;       % warming (positive)
colCool = [71, 109, 93]/255;        % cooling (negative)
colZero = 0.55*[1 1 1];             % zero line grey

% -------- Figure --------
figure('Theme','light','Position',[100 100 1000 520]);

% Main axis: forcing on Y
ax = axes('Position',[0.10 0.14 0.80 0.76]); hold(ax,'on');
box(ax,'off');

% Set forcing axis early
ylim(ax, ylimVals);
yticks(ax, yticksVals);

ax.FontSize = 14; % <-- add this
% ax.FontName = 'Arial'; % <-- optional

% Categories on X (original order left->right)
xTick = 1:k;
xPlot = 1:k;
xlim(ax, [0.5 k+0.5]);
xticks(ax, xTick);

% ===============================
% Background shading per group (7 parts)
% ===============================
bgAlpha = 0.1; % subtle; try 0.10 if you want stronger
groupWidth = 1.0;

bgH = gobjects(k,1);
for ii = 1:k
    if mu(ii) >= 0
        bgC = colWarm; % [159, 52, 124]/255
    else
        bgC = colCool; % [71, 109, 93]/255
    end


    bgH(ii) = patch(ax, ...
        [ii-groupWidth/2, ii+groupWidth/2, ii+groupWidth/2, ii-groupWidth/2], ...
        [ylimVals(1), ylimVals(1), ylimVals(2), ylimVals(2)], ...
        bgC, ...
        'FaceAlpha', bgAlpha, ...
        'EdgeColor', 'none');


    uistack(bgH(ii), 'bottom'); % keep behind violins/bars
end

% Zero line (forcing y=0)
plot(ax, [0 k+1], [0 0], '-', 'Color', colZero, 'LineWidth', 1.2);

% -------- Visual controls --------
halfWidth = 0.35;     % violin thickness (extends to the LEFT)
barOffset = 0.07;     % how far RIGHT of category center for the bar
barWidth  = 0.14;     % bar thickness (in x units)
barAlpha  = 0.55;     % bar opacity
vioAlpha  = 0.6;     % violin opacity
textOffset = 0.2;

% ---- Label controls (counts above/below bars) ----
txtOffset = 0.35;     % vertical offset in forcing units
txtFS     = 12;        % font size

% -------- Count->Forcing mapping (bars in forcing units, centered at y=0) --------
maxCount  = max([nPos; nNeg; 1]);
ySpan     = ylimVals(2) - ylimVals(1);

% Allocate fraction of y-range to count bars (increase to spread more)
countFrac = 0.75;
scale     = (ySpan * countFrac) / (2*maxCount); % forcing units per count

% -------- Violin colors (fixed per group) --------
c1 = [49, 55, 253]./ 255;
c2 = [131, 144, 250]./255;
c3 = [9 82 86]./255;
c4 = [106 153 78]./255;
c5 = [241, 143, 1]./255;
c6 = [250, 199, 72]./255;
c7 = [32, 42, 47]./255;

violinColors = [c1;c2;c3;c4;c5;c6;c7];

% -------- Plot violins + mean/CI + count bars + labels --------
for ii = 1:k
    xi = data{ii};
    x0 = xPlot(ii);

    % ---- LEFT-half vertical violin (distribution) ----
    % ksdensity 'Support' requires all input data within bounds.
    % So we bound the KDE visualization only; stats (mu/CI/counts) use full xi.
    xi_kde = xi(xi >= ylimVals(1) & xi <= ylimVals(2));
    if numel(xi_kde) < 5
        continue
    end

    [f, y] = ksdensity(xi_kde, ...
        'Function','pdf', ...
        'Support', ylimVals);

    if all(f==0) || any(isnan(f))
        continue
    end
    f = f / max(f) * halfWidth;

    % LEFT-half polygon: from x0-f to x0
    Ypoly = [y, fliplr(y)];
    Xpoly = [x0 - f, fliplr(x0 + 0*f)];

    % color by sign of mean
    fc = violinColors(ii,:);

    patch(ax, 'XData',Xpoly,'YData',Ypoly, ...
        'FaceColor',fc,'FaceAlpha',vioAlpha, ...
        'EdgeColor','none');

    % ---- Mean CI + mean dot ----
    line(ax, [x0 x0], [ciL(ii) ciU(ii)], 'Color','k', 'LineWidth',0.8);
    plot(ax, x0, mu(ii), 'ko', 'MarkerFaceColor','k', 'MarkerSize',4);

    % ---- Count bars (RIGHT side, in forcing units, centered at y=0) ----
    xb = x0 + barOffset;

    Lneg = nNeg(ii) * scale;   % downward
    Lpos = nPos(ii) * scale;   % upward

    % Negative bar: [-Lneg, 0]
    if Lneg > 0
        patch(ax, ...
            [xb-barWidth/2 xb+barWidth/2 xb+barWidth/2 xb-barWidth/2], ...
            [-Lneg -Lneg 0 0], ...
            colCool, 'FaceAlpha',barAlpha, 'EdgeColor','none');
    end

    % Positive bar: [0, Lpos]
    if Lpos > 0
        patch(ax, ...
            [xb-barWidth/2 xb+barWidth/2 xb+barWidth/2 xb-barWidth/2], ...
            [0 0 Lpos Lpos], ...
            colWarm, 'FaceAlpha',barAlpha, 'EdgeColor','none');
    end

    % ---- Count labels above (pos) and below (neg) the bars ----
    xText = xb+ textOffset;

    if nPos(ii) > 0
    text(ax, xText, Lpos + txtOffset, sprintf('%.1f%%', pPos(ii)), ...
    'FontSize', txtFS, ...
    'Color', colWarm, ...
    'HorizontalAlignment','center', ...
    'VerticalAlignment','bottom');
    end
    
    
    if nNeg(ii) > 0
    text(ax, xText, -Lneg - txtOffset, sprintf('%.1f%%', pNeg(ii)), ...
    'FontSize', txtFS, ...
    'Color', colCool, ...
    'HorizontalAlignment','center', ...
    'VerticalAlignment','top');
    end

    yTot = ylimVals(1) + 0.8;   % near bottom of axis; adjust if you want
    text(ax, x0, yTot, sprintf('N=%d', nTot(ii)), ...
        'FontSize', 12, ...
        'Color', [0.2 0.2 0.2], ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment','bottom');
end

% ---- X labels (original order) ----
% set(ax, 'XTick', xTick, ...
%         'XTickLabel', labels, ...
%         'TickDir','out', ...
%         'FontName','Arial', ...
%         'FontSize',12, ...
%         'LineWidth',1.0);

xtickangle(ax, 30);
set(ax,'XTickLabel',[])

ylabel(ax, 'TOA biophysical radiative forcing (W/m^{2})', 'FontSize',16);
% =========================================================================
% RIGHT Y-AXIS: Counts (ticks aligned to forcing axis)
% =========================================================================
axR = axes('Position',ax.Position, 'Color','none');
axR.XAxis.Visible = 'off';
axR.YAxisLocation = 'right';
axR.TickDir = 'in';
axR.FontName = 'Arial';
axR.FontSize = 14;
axR.LineWidth = 1.0;

ylabel(axR, 'Paired pixel numbers', 'FontSize',16);

% Align limits with main axis
xlim(axR, xlim(ax));
ylim(axR, ylim(ax));

% ---- Clean count ticks: 0, 10000, 20000, 30000, ... ----
tickVals = -3:1:3; % positions
tickCounts = tickVals * 1e4;
yt = tickCounts * scale;


% Labels as magnitudes only
tickLabels = string(abs(tickVals));

set(axR, ...
'YTick', yt, ...
'YTickLabel', tickLabels);

% Add ×10^4 multiplier at top of right axis
text(axR, 1.01, 1.01, '×10^{4}', ...
'Units','normalized', ...
'FontSize',14, ...
'HorizontalAlignment','left', ...
'VerticalAlignment','bottom');

% Ensure main axis is on top
uistack(axR,'top');
    %% save
root_dir = '/Users/liyang/Documents/Study/';
FigTab_out = sprintf('%sBiophysical Crops/Figures final/final wrap up updated/',root_dir);
titleis = 'TOA biophysical radiative forcing';
OutName = sprintf('%s%s.jpg', FigTab_out, titleis);
print(gcf, '-djpeg', '-r600', OutName);