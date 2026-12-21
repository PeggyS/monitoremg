function formatted_data = format_emg_data(app, dataStruc)

% get index of muscle to export. muscle name is in the comments field of the dataStruc
muscle_ind = get_muscle_ind_from_datastruc(dataStruc);
if isempty(muscle_ind)
	disp('did not find the muscle index in dataStruc')
	keyboard
end

% extract the indices of the "epoch" events (data points/indices) for event.type=='R128' type events
% 			epochBegInds = getEventByType(dataStruc, 'R128');
epochBegInds = [];	% initialize empty
% chech each event.type
matching_type = 'R128';
for i=1:length(dataStruc.event)
	match = strcmp(dataStruc.event(i).type, matching_type);
	if match	%% append it to the vector
		epochBegInds = [epochBegInds dataStruc.event(i).latency]; %#ok<AGROW> 
	end
end
% verify number of epochs matches the size of the uitable
if length(epochBegInds) ~= height(app.h_uitable.Data)
	beep
	disp(['number of epochs in BrainVision file: ' num2str(length(epochBegInds))])
	disp(['number of epochs/samples in datapoint table: ' num2str(height(app.h_uitable.Data))])
	keyboard
end

% get time relative to stim/epochBegInds to export (in mSec)
tmin = str2double(app.PrestimulusEditField.Value);
tmax = str2double(app.PoststimulusEditField.Value);

% time vector (srate is in Hz)
t = tmin : 1/dataStruc.srate*1000 : tmax-1/dataStruc.srate*1000;	%% in mSec
n_samples_pre = length(find(t<0));
n_samples_post = length(find(t>=0)) - 1;

% initialize formatted data as all nans
formatted_data = nan(length(epochBegInds), n_samples_pre+n_samples_post+1+5); % +1 for t=0 and +5 for extra info columns at the beginning of the row

% use (logical variable/checkbox) is 1st column of exported emg data
% app.h_uitable.Data has an extra col at the left for epoch number
formatted_data(:,1) = double(cell2mat(app.h_uitable.Data(:,2)));

% col 2 = magstim value, col 3 = bistim value, col 4 = isi, col 5 = ESO
formatted_data(:,2:5) = cell2mat(app.h_uitable.Data(:,3:6));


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
 
	formatted_data(epNum,6:end) =  raw_data;  %% data from the struc
end % each epoch


% end function