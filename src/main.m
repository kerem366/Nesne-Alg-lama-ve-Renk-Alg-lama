% Project: Smart Color Tracker & Classifier
% Author: [Senin Adın]
% Description: Real-time object tracking and color classification using HSV color space.

clear; clc; close all;

% --- CAMERA SETUP ---
clear cam; 
try
    cam = webcam();
catch
    error('Camera not found. Please ensure "MATLAB Support Package for USB Webcams" is installed.');
end

% --- FIGURE SETUP ---
hFig = figure('Name', 'Smart Color Classification', 'NumberTitle', 'off');
hizliCizim = animatedline('Color', 'y', 'LineWidth', 3); 

% Initial snapshot for setup
img = snapshot(cam);
img = imresize(img, [240, 320]); % Resize for performance
img = fliplr(img);

hImage = imshow(img); 
hold on;

% Tracking Box (Initialized as hidden)
hKutu = rectangle('Position', [0 0 1 1], 'EdgeColor', 'w', 'LineWidth', 3, 'Visible', 'off');
hText = text(10, 20, 'Initializing...', 'FontSize', 12, 'FontWeight', 'bold', 'Color', 'w', 'BackgroundColor', 'k');

% --- MAIN LOOP ---
while ishandle(hFig)
    try
        imgRaw = snapshot(cam);
    catch
        break; 
    end
    
    % Resize and Flip
    img = imresize(imgRaw, [240, 320]); 
    img = fliplr(img);
    hsvImg = rgb2hsv(img);
    
    % Channel Separation
    hChannel = hsvImg(:,:,1); 
    sChannel = hsvImg(:,:,2); 
    vChannel = hsvImg(:,:,3); 
    
    % Masking (Filter out grays/blacks/whites)
    genelMaske = (sChannel > 0.25) & (vChannel > 0.20);
    genelMaske = bwareaopen(genelMaske, 300); 
    
    % Analysis
    stats = regionprops(genelMaske, hChannel, 'Area', 'Centroid', 'BoundingBox', 'MeanIntensity');
    
    % Update Visuals
    if isvalid(hImage); set(hImage, 'CData', img); end
    
    if ~isempty(stats)
        [~, enBuyukIndex] = max([stats.Area]);
        nesne = stats(enBuyukIndex);
        ortalamaTon = nesne.MeanIntensity;
        
        % Color Classification Logic
        tespitEdilenRenk = 'Unknown';
        kutuRengi = 'w';
        
        if (ortalamaTon >= 0.94) || (ortalamaTon <= 0.12)
            tespitEdilenRenk = 'RED'; kutuRengi = 'r';
        elseif (ortalamaTon > 0.16) && (ortalamaTon < 0.45)
            tespitEdilenRenk = 'GREEN'; kutuRengi = 'g';
        elseif (ortalamaTon >= 0.50) && (ortalamaTon <= 0.85)
            tespitEdilenRenk = 'BLUE'; kutuRengi = 'b';
        end
        
        if ~strcmp(tespitEdilenRenk, 'Unknown')
            set(hKutu, 'Position', nesne.BoundingBox, 'EdgeColor', kutuRengi, 'Visible', 'on');
            if isvalid(hizliCizim); addpoints(hizliCizim, nesne.Centroid(1), nesne.Centroid(2)); end
            set(hText, 'String', ['Detected: ' tespitEdilenRenk], 'Color', kutuRengi);
        else
            set(hKutu, 'Visible', 'off');
            set(hText, 'String', 'Unknown Color', 'Color', 'w');
        end
    else
        set(hKutu, 'Visible', 'off');
        set(hText, 'String', 'No Object', 'Color', 'w');
    end
    
    drawnow limitrate;
end
clear cam;
