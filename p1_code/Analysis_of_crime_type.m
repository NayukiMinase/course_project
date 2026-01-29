%Name: Li Weiming
%Student_ID: 524370910279

function Analysis_of_crime_type()
    Filename="Crimes_2014_to_2024.csv";
    crime_data=readtable(Filename);
    [unsorted_numbers,unsorted_primary_type]=groupcounts(crime_data.PrimaryType);
    [numbers,idx]=sortrows(unsorted_numbers);
    primary_type=unsorted_primary_type(idx);
    top10_and_others(10:-1:1)=string(primary_type(end-9:end));   
    %This is used to find the top 10 crime type since the result of
    %sortrows is in ascending order.
    top10_and_others(11)="OTHERS";  
    rank(10:-1:1)=numbers(end-9:end);
    rank(11)=sum(numbers(1:end-10));
    proportion(:)=rank(:)/length(crime_data.PrimaryType);
    for i=1:11
        percentage(i)=sprintf("%s: %.2f%%",top10_and_others(i),proportion(i)*100);       
    end
    %These are used to save the numbers, name and proportion of top 10 types into three vectors. 
    
    figure('Position',[100, 100, 1000, 600]);
    colors=[
        0.00 0.00 0.00; 
        0.30 0.15 0.45; 
        0.45 0.20 0.60; 
        0.55 0.20 0.75; 
        0.20 0.10 0.70; 
        0.15 0.20 0.80; 
        0.00 0.35 0.90; 
        0.20 0.50 0.95; 
        0.40 0.70 1.00; 
        0.60 0.85 1.00; 
        0.80 0.90 1.00; 
        0.93 0.93 0.93  
    ];
    %This is used to generate friendly colors.
    piechart=pie(rank,percentage);
    colormap(colors);
    set(findobj(piechart,'Type','Text'),'FontSize',7);
    legend(top10_and_others,'Position',[0.1,0.5,0.1,0.1]);
    %This is used to adjust the fontsize of the label.

    formatSpec = "Created %s";
    tNow = datestr(now);
    dim = [.13,0,.07,.07];
    str = {sprintf(formatSpec, tNow)};
    annotation('textbox',dim,'String',str,'FitBoxToText','on');

    grid on;
    title("Distribution of Crime Primary Type (2014-2024)");
    saveas(gcf,"Crime_type_pie.jpg");
end