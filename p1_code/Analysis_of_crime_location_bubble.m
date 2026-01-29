%Name: Li Weiming
%Student_ID: 524370910279

function Analysis_of_crime_location_bubble()
    Filename="Crimes_2024.csv";
    crime_data=readtable(Filename);
    crime_data=crime_data((~isnan(crime_data.Latitude)) ...
        & (~isnan(crime_data.Longitude)),:);
    [crime_numbers,districts]=groupcounts(crime_data.District);
    [~,first]=unique(crime_data.District,'first');
    lati=crime_data.Latitude(first);
    longi=crime_data.Longitude(first);

    for i=1:length(districts)
        districts_crimes(i)=sprintf("%d: %d",districts(i),crime_numbers(i));
    end
    %This is used to join the district numbers and crime numbers together.
    districts_crimes=districts_crimes';
    [~, idx] = sort(districts);
    districts_crimes=districts_crimes(idx);
    %This is used to rank the contents with ascending order of district numbers.
    districts_crimes=reordercats(categorical(districts_crimes),districts_crimes(idx));
    %This is used to turn districts_crimes into category
    %with the criterion of the ascending district numbers (which is recorded in idx),
    %and this category will be used in geobubble to set colors.

    figure('Position',[100, 100, 800, 600]);
    %This is used to enlarge the size of the canvas.
    map=geobubble(lati,longi,crime_numbers,categorical(districts_crimes),'Basemap','topographic', ...
        'BubbleColorList',parula(length(districts_crimes)));
    geolimits(map, [min(lati)-0.1,max(lati)+0.1],[min(longi)-0.1,max(longi)+0.1]);
    map.LegendVisible='on';
    map.ColorLegendTitle="District: Crime Numbers";
    %This is used to label different districts with their colors.
    map.SizeLegendTitle="Crime Number Scale";
    title("Crimes Distribution in Police District (2024)");

    formatSpec = "Created %s";
    tNow = datestr(now);
    dim = [.13,0,.07,.07];
    str = {sprintf(formatSpec, tNow)};
    annotation('textbox',dim,'String',str,'FitBoxToText','on');

    grid on;
    saveas(gcf, "Crime_distribution_bubble.jpg");
end