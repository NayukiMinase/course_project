%Name: Li Weiming
%Student_ID: 524370910279

function Analysis_of_crime_time()
    crime_data=readtable("Crimes_2024.csv");
    hours_data=hour(crime_data.Date);
    [frequency,hours_24]=groupcounts(hours_data);
    [hours_24,idx]=sortrows(hours_24);
    frequency=frequency(idx);
    
    % The polarplot is used here because a clock is also a circle.
    figure('Position',[100, 100, 800, 600]);
    hours(1:6)=hours_24(6:-1:1);
    hours(7:24)=hours_24(24:-1:7);
    hours(25)=hours_24(6);
    frequency(25)=frequency(1);
    %The 25th item is added to make the plot a closed loop.
    theta=deg2rad(90-hours*15-7.5);
    polarplot(theta,frequency,'r-o');

    axes=gca;
    axes.ThetaDir='clockwise';
    axes.ThetaZeroLocation='top';
    axes.ThetaTick=0:15:345;
    axes.ThetaTickLabel=num2str((0:23)');
    %These are used to adjust the label around the polarplot.
    axes.RLim=[0,max(frequency)*1.2];
    rticks([]);
    title("Crime Distribution in Different Hours (2024)");
    hold on;
    for i=1:length(hours)
        text(theta(i)-1/48,frequency(i)+3000,num2str(frequency(i)), ...
            'HorizontalAlignment','center','FontSize',8);
    end
    %This loop is used to label frequency around the points.

    formatSpec = "Created %s";
    tNow = datestr(now);
    dim = [.13,0,.07,.07];
    str = {sprintf(formatSpec, tNow)};
    annotation('textbox',dim,'String',str,'FitBoxToText','on');

    saveas(gcf,"Crime_time_polarplot.jpg");
end