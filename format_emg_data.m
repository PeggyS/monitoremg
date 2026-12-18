function formatted_data = format_emg_data(app, dataStruc)


% extract the indices of the "epoch" events (data points/indices) for event.type=='R128' type events
% 			epochBegInds = getEventByType(dataStruc, 'R128');
epochBegInds = [];	% initialize empty
% chech each event.type
for i=1:length(dataStruc.event)
	match = strcmp(dataStruc.event(i).type, type);
	if match	%% append it to the vector
		epochBegInds = [epochBegInds dataStruc.event(i).latency];
	end
end

% get index of muscle to export
muscle_ind = [];

% get time relative to stim/epochBegInds to export (in mSec)
tmin = []
tmax = []

% time vector (srate is in Hz)
t = [tmin : 1/h.dataStruc.srate*1000 : tmax-1/h.dataStruc.srate*1000];	%% in mSec
n_samples_pre = length(find(t<0));
n_samples_post = length(find(t>=0)) - 1;

% initialize formatted data as all nans
formatted_data = nan(length(epochBegInds), n_samples_pre+n_samples_post+5);

% use (logical variable/checkbox) is 1st column of exported emg data
formatted_data(:,1) = double(cell2mat(app.h_uitable.Data(:,1)));

% col 2 = magstim value, col 3 = bistim value, col 4 = isi, col 5 = ESO
formatted_data(:,2:5) = cell2mat(app.h_uitable.Data(:,2:5));


% data for each epoch
for epNum = 1:length(epochBegInds)

	% index into data of the epoch
	indT0 = epochBegInds(epNum);	%% at this index t = 0 for the epoch
	% number of data points before 0 = length(find(t<0))
	leftInd = indT0 - n_samples_pre;
	if leftInd < 0
		error('format_emg_data: attempting to export less than index 0');
	end
	% point to the right of 0
	rightInd = indT0 + n_samples_post;
	if rightInd > length(dataStruc.data)
		error('format_emg_data: attempting to export beyond length of data');
	end
	
	% hp filter the data like it was for display in emg_rc.mlapp
	raw_data = double(dataStruc.data(muscle_ind, leftInd:rightInd));
% 	hp_filt_data = filtfilt(b, a, raw_data);
 
	formatted_data(epNum,3:end) =  raw_data;  %% data from the struc
end % each epoch


% end function