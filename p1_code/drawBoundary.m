%Name: Li Weiming
%Student_ID: 524370910279

function drawBoundary(Filename)
    comm_areas=readtable(Filename);
    coordinates=extractBetween(comm_areas.the_geom, '(((', ')))');
    for i=1:height(coordinates)
        pairs_in_coord=strsplit(coordinates{i},', ');
        %This is used to split the string between ((( and ))) into pairs.
        length_pairs=length(pairs_in_coord);
        for j=1:length_pairs
            x_y_pairs{j}=strsplit(pairs_in_coord{j}, ' ');
            x_y_pairs{j}=strtrim(x_y_pairs{j});
            longi(j)=str2double(x_y_pairs{j}(1));
            lati(j)=str2double(x_y_pairs{j}(2)); 
        end
        %This for loop is used to get the latitude and longitude of each
        %point of the multipolygon.

        geoplot(lati,longi,'Color','r');
        text(mean(lati),mean(longi),num2str(comm_areas.AREA_NUMBE(i)), ...
            'HorizontalAlignment','center','VerticalAlignment','middle', ...
            'FontSize',6,'Color','k');
        %This is used to label the district numbers.
        lati=[];
        longi=[];
    end

    formatSpec = "Created %s";
    tNow = datestr(now);
    dim = [.13,0,.07,.07];
    str = {sprintf(formatSpec, tNow)};
    annotation('textbox',dim,'String',str,'FitBoxToText','on');

    % hold (axes,'off');
    % grid on;
    % saveas(gcf, "");
end