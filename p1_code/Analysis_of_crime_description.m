%Name: Li Weiming
%Student_ID: 524370910279

function  Analysis_of_crime_description()
    Filename="Crimes_2024.csv";
    crime_data=readtable(Filename);
    crime_description=crime_data.Description;
    [frequency,descriptions]=groupcounts(crime_description);
    [frequency,idx]=sortrows(frequency,'descend');
    %This is used to sort the descriptions with descending order of frequency.
    descriptions=descriptions(idx);
    descriptions=string(descriptions);
    figure('Position',[100, 100, 1000, 600]);
    wordcloud(descriptions,frequency);
    title("Crime Description Wordcloud (2014-2024)")

    formatSpec = "Created %s";
    tNow = datestr(now);
    dim = [.13,0,.07,.07];
    str = {sprintf(formatSpec, tNow)};
    annotation('textbox',dim,'String',str,'FitBoxToText','on');

    saveas(gcf,"Crime_description_wordcloud.jpg");
end