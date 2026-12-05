% Coulomb Counting Baseline - Intra-cycle Accuracy Verification
% NASA B0005 Dataset
%
% Instructions:
% 1. Download NASA Battery Prognostics Dataset from:
%    https://ti.arc.nasa.gov/tech/dash/groups/pcoe/prognostic-data-repository/
% 2. Place 'B0005.mat' in the same directory as this script
% 3. Run the script

% Load dataset (assumes B0005.mat is in the same folder)
dataFile = 'B0005.mat';

if ~exist(dataFile, 'file')
    error('B0005.mat not found. Please download NASA Battery Dataset and place it in the same directory.');
end

nasa_data = load(dataFile);
B0005 = nasa_data.B0005;

cycles = B0005.cycle;
didx = find(strcmp({cycles.type}, 'discharge'));

% Verify cycles exist
if isempty(didx)
    error('No discharge cycles found in B0005.mat');
end

fprintf('Found %d discharge cycles in B0005 dataset.\n', length(didx));

% Test cycles for baseline verification
testCycles = [1, 50, 100, 168];

for i = 1:length(testCycles)
    c = testCycles(i);
    
    % Find the actual discharge cycle index
    if c > length(didx)
        fprintf('Cycle %d not available (only %d discharge cycles exist).\n', c, length(didx));
        continue;
    end
    
    d = cycles(didx(c)).data;
    I = abs(d.Current_measured(:));
    t = d.Time(:);
    dt = diff(t);
    
    % Coulomb Counting integration
    Q_cc = sum(I(1:end-1) .* dt) / 3600;  % Convert to Ah
    
    % Reference capacity from dataset
    Q_ref = d.Capacity;
    
    % Calculate error
    error_abs = Q_cc - Q_ref;
    error_pct = (error_abs / Q_ref) * 100;
    
    fprintf('Cycle %3d: CC=%.4f Ah, Ref=%.4f Ah, Diff=%+.4f Ah (%+.2f%%)\n', ...
            c, Q_cc, Q_ref, error_abs, error_pct);
end

fprintf('\nCoulomb Counting baseline verification complete.\n');