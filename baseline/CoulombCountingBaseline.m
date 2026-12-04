% Coulomb Counting Baseline - Intra-cycle Accuracy Verification
% NASA B0005 Dataset
nasa_data = load('C:\Users\dell\Downloads\5.+Battery+Data+Set\5. Battery Data Set\1. BatteryAgingARC-FY08Q4\B0005.mat');
B0005 = nasa_data.B0005;

cycles = B0005.cycle;
didx = find(strcmp({cycles.type},'discharge'));

for c = [1, 50, 100, 168]
    d = cycles(didx(c)).data;
    I = abs(d.Current_measured(:));
    t = d.Time(:);
    dt = diff(t);
    Q_cc = sum(I(1:end-1) .* dt) / 3600;
    Q_ref = d.Capacity;
    fprintf('Cycle %3d: CC=%.4f Ah, Ref=%.4f Ah, Diff=%+.4f Ah (%+.2f%%)\n', ...
            c, Q_cc, Q_ref, Q_cc-Q_ref, (Q_cc-Q_ref)/Q_ref*100);
end