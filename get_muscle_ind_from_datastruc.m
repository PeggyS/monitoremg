function muscle_ind = get_muscle_ind_from_datastruc(dataStruc)
muscle_ind = [];

% get the muscle name from the comments field with the file name
[~, muscle_str] = parse_fname_for_session_muscle(dataStruc.comments);

% check each chanlocs labels field
for ind = 1:length(dataStruc.chanlocs)
	if contains(dataStruc.chanlocs(ind).labels, muscle_str)
		muscle_ind = ind;
		break
	end
end


end % function