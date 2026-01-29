%Name: Li Weiming
%Student_ID: 524370910279

function Analysis_of_crime_location_density()
    Filename="Crimes_2024.csv";
    crime_data=readtable(Filename);
    figure('Position',[100, 100, 800, 600]);
    axes=geoaxes;
    hold (axes,'on');
    geobasemap('topographic');
    drawBoundary("CommArea_fixed.csv");
    geolimits('manual');
    geodensityplot(crime_data.Latitude,crime_data.Longitude,'Radius',5000,...
        'FaceColor','interp');
    %This is used to draw the density plot.
    % colormap(axes,'turbo');
    %This is used to assign the color of the density plot.
    color_legend=colorbar;
    color_legend.Label.String="Crime Density in Districts";
    title("Crime Density with Community Boundaries (2024)");
    hold (axes,'off');
    grid on;
    saveas(gcf,"Crime_location_density.jpg");
end