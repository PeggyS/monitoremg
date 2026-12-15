function pctInhib = compute_pct_inhib(app)
% calc the percent inhibition during the cortical silent period
% hAx = handle to the axes with the data
% sampFreq = the sampling frequency of the data
% blEmg = getLineValue(hAx, 'meanPreEmgLine', 'YData');
blEmg = app.h_pre_stim_emg_line.YData(1);

% mepEndT = getLineValue(hAx, 'endMEPline', 'XData');
mepEndT = app.h_line_mep_end.XData(1);

% cspOffset = getLineValue(hAx, 'endCSPline', 'XData');
cspOffset = app.h_line_csp_offset.XData(1);

% hDataLine = findobj(hAx, 'Tag', 'dispLine');
data = abs( app.h_emg_line.YData);
t = app.h_emg_line.XData;

sampFreq = app.params.sampFreq;

blToDataArea = trapz(blEmg - data(t>=mepEndT & t<=cspOffset)) / sampFreq;
blArea = blEmg * (cspOffset-mepEndT) / 1000; % in sec not ms
pctInhib = blToDataArea / blArea * 100;

end % function