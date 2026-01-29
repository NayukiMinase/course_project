%Name: Li Weiming
%Student_ID: 524370910279

function correctBoundary(Filename)
    comm_areas=readtable(Filename);
    rows=height(comm_areas);
    coordinates=extractBetween(comm_areas.the_geom, '(((', ')))');
    final_comm_areas=comm_areas;
    for i=1:rows
        joint_pairs={};
        temp_coordinates={};
        pairs_in_coord=strsplit(coordinates{i},', ');
        %This is used to split the string between ((( and ))) into pairs, 
        %which is easier for following judging.
        length_pairs=length(pairs_in_coord);
        count=0;
        for j=1:length_pairs
            x_y_pairs{j}=strsplit(pairs_in_coord{j}, ' ');
            x_y_pairs{j}=strtrim(x_y_pairs{j});  
            temp_coordinates{i}{j}=str2double(x_y_pairs{j});
            %The following if-loop is used to judge whether the coordinates are valid.
            if isnan(temp_coordinates{i}{j}(1)) || isnan(temp_coordinates{i}{j}(2))
                break;
            else
                count=count+1;
                joint_pairs{j}=strjoin(x_y_pairs{j},' ');
            end
        end
        joint_str=strjoin(joint_pairs,', ');
        %The two strjoin is used to join splited strings back together.
        if count~=length_pairs
            final_coordinates{i}{:}=temp_coordinates{i}{1:end-1};
            final_comm_areas.the_geom{i}=strrep(comm_areas.the_geom{i},...
                ['(((', coordinates{i}, ')))'],['(((', joint_str, ')))']);
            %This is used to replace original string with changed string
            %where there are some error characters.
        end
    end
    writetable(final_comm_areas,'CommArea_fixed.csv');
end