%Name: Li Weiming
%Student_ID: 524370910279

function Analysis_of_crimeNumber_yearly()
    Filename="Crimes_2014_to_2024.csv";
    crime_data=readtable(Filename);
    for i=2014:2024
        years(i-(2014-1))=i;
        yearly_crime_times(i-(2014-1))=sum(crime_data.Year==i);
    end
    %This is used to judge in which year the crime happened.

    figure('Position',[100, 100, 800, 600]);
    hold on;
    bar(years, yearly_crime_times,0.6,'FaceColor','r');
    for j=1:(2024-2014+1)
        text(years(j)+0.2, yearly_crime_times(j)+max(yearly_crime_times)*0.06, num2str(yearly_crime_times(j)), ...
            'HorizontalAlignment', 'center', 'VerticalAlignment', 'bottom', ...
            'Rotation', 45, 'FontSize', 9);        
    end
    %This loop is used to add text above each bar to make the data visible.
    xlabel('Year');
    ylabel('Yearly Number of Crimes');
    title('Yearly Crime Number (2014-2024)');
    ylim([0, max(yearly_crime_times)*1.25]);

    formatSpec = "Created %s";
    tNow = datestr(now);
    dim = [.13,0,.07,.07];
    str = {sprintf(formatSpec, tNow)};
    annotation('textbox',dim,'String',str,'FitBoxToText','on');

    grid on;
    saveas(gcf,"Yearly_crimeNumber_bar.jpg");
    hold off;
end