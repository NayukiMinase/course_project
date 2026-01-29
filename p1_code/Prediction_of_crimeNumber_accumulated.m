%Name: Li Weiming
%Student_ID: 524370910279

function Prediction_of_crimeNumber_accumulated()
    crime_2023=readtable("Crimes_2023.csv");
    monthly_crime_data_2023=str2double(extractBefore(crime_2023.Date,"/"));
    for i=1:12
        monthly_crime_2023(i)=sum(monthly_crime_data_2023==i);
        accumulated_crime_2023(i)=sum(monthly_crime_2023(1:i));
    end
    crime_2024=readtable("Crimes_2024.csv");
    monthly_crime_data_2024=str2double(extractBefore(crime_2024.Date,"/"));
    for i=1:12
        monthly_crime_2024(i)=sum(monthly_crime_data_2024==i);
        accumulated_crime_2024(i)=sum(monthly_crime_2024(1:i));
    end
    months=1:12;

    %This is used to judge in which month the crime happened in 2023 and 2024.
    accumulated_prediction(1:4)=accumulated_crime_2024(1:4);
    for m=5:12
        accumulated_prediction(m)=accumulated_prediction(m-1)...
            +accumulated_crime_2023(m)-accumulated_crime_2023(m-1);
    end
    figure('Position',[100, 100, 800, 600]);
    hold on;

    %This is the actual line from January to April.
    plot_1=plot(months(1:4), accumulated_crime_2024(1:4),'-o','Color','m','LineWidth',1, ...
        'MarkerSize',6,'MarkerFaceColor','auto');
    %This for-loop is used to add text around each point to make the data visible.
    for j=1:4       
        text(months(j)+1, accumulated_crime_2024(j), ...
            ['(', num2str(months(j)), ',', num2str(accumulated_crime_2024(j)), ')'], ...
            'HorizontalAlignment', 'center', 'VerticalAlignment','middle', ...
            'FontSize',8,'Color','m');
    end

    %This is the predicted line from May to December.
    plot(months(4:5), accumulated_prediction(4:5),'--','Color','b','LineWidth',1.5);
    plot_2=plot(months(5:12), accumulated_prediction(5:12),'--','Color','b',...
        'LineWidth',1.5,'Marker','d','MarkerSize',6,'MarkerFaceColor','auto');
    for j=5:12
        text(months(j)-1, accumulated_prediction(j), ...
            ['(', num2str(months(j)), ',', num2str(accumulated_prediction(j)), ')'], ...
            'HorizontalAlignment', 'center', 'VerticalAlignment','middle', ...
            'FontSize', 8,'Color','b');
    end

    %This is the actual line from May to December.
    plot(months(4:5), accumulated_crime_2024(4:5),'-','Color','r','LineWidth',1);
    plot_3=plot(months(5:12), accumulated_crime_2024(5:12),'-o','Color','r','LineWidth',1, ...
        'MarkerSize',6,'MarkerFaceColor','auto');
    for j=5:12       
        text(months(j)+1, accumulated_crime_2024(j), ...
            ['(', num2str(months(j)), ',', num2str(accumulated_crime_2024(j)), ')'], ...
            'HorizontalAlignment', 'center', 'VerticalAlignment','middle', ...
            'FontSize',8,'Color','r');
    end

    xlabel('Month');
    ylabel('Accumulated Number of Crimes');
    title('Predicted and Actual Accumulated Crime Number (2024)');
    xlim([-1,14]);
    xticks(1:12);
    legend([plot_1,plot_3,plot_2],'Actual (Jan(1)~Apr(4))','Actual (May(5)~Dec(12))', ...
        'Predicted (May(5)~Dec(12))','Location','northwest');

    formatSpec = "Created %s";
    tNow = datestr(now);
    dim = [.13,0,.07,.07];
    str = {sprintf(formatSpec, tNow)};
    annotation('textbox',dim,'String',str,'FitBoxToText','on');

    grid on;
    saveas(gcf,"Predicted_accumulated_crimeNumber_line.jpg");
    hold off;
end