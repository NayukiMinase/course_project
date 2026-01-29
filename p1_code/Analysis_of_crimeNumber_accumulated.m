%Name: Li Weiming
%Student_ID: 524370910279

function Analysis_of_crimeNumber_accumulated()
    Filename="Crimes_2014_to_2024.csv";
    crime_data=readtable(Filename);
    monthly_crime_data=str2double(extractBefore(crime_data.Date,"/"));
    months=1:12;
    for i=1:12        
        monthly_crime_times(i)=sum(monthly_crime_data==i);
        avg_accumulated_crime(i)=round(sum(monthly_crime_times(1:i))/(2024-2014+1));
    end
    %This is used to judge in which month the crime happened.

    figure('Position',[100, 100, 800, 600]);
    hold on;
    plot(months, avg_accumulated_crime,'Color','r','LineWidth',1.5, ...
        'Marker','o','MarkerSize',6,'MarkerFaceColor','auto');
    for j=1:12 
        text(months(j)+1, avg_accumulated_crime(j), ...
            ['(', num2str(months(j)), ',', num2str(avg_accumulated_crime(j)), ')'], ...
            'HorizontalAlignment','center','VerticalAlignment','middle','FontSize',8);
    end
    %This loop is used to add text around each point to make the data visible.
    
    xlabel('Month');
    ylabel('Average Accumulated Number of Crimes');
    title('Average Accumulated Crime Number by Month (2014-2024)');
    xlim([-1,14]);
    xticks(1:12);
    % ylim([150000,300000]);

    formatSpec = "Created %s";
    tNow = datestr(now);
    dim = [.13,0,.07,.07];
    str = {sprintf(formatSpec, tNow)};
    annotation('textbox',dim,'String',str,'FitBoxToText','on');

    grid on;
    saveas(gcf,"Accumulated_crimeNumber_line.jpg");
    hold off;
end