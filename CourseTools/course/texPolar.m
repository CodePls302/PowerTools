%texPolar.m, ver. 1.0
%Dave Bowen, Fall 2025
%This function prints a complex number in polar form to a figure window,
%interpreting the typesetting languages 'TeX' or 'LaTeX'. Units and labels
%can be scripted with TeX or Latex and properly rendered.
% The function works for single complex numbers, but also arrays or matrices of
% complex numbers with a cell array of labels. If you wish to give an individual label...
% to each value in a matrix, you can pass a cell array of labels corresponding to the
% positions in the matrix. If you don't want to assign labels to the individual matrix values, pass an empty cell array as the label ('{}') and the script will take the variable name as the label.
% The fourth argument indiates whether to print in radians ('rad') or degrees ('deg') or both ('raddeg').

%Example : unlabeled 3x3 matrix of admittances.
% Ydel = [Yab+Yca+Yatrans, -Yab, -Yca; -Yab, Ybc+Yab+Ybtrans, -Ybc; -Yca, -Ybc, Yca+Ybc+Yctrans];
% texPolar(Ydel, {}, 'S', 'raddeg', 3, 16, 'latex');

%Example : 3 voltage phasors in a column array
% Vtmp = [Va_load; Vb_load; Vc_load;];
% VLabel = {'\hat{V}^{load}_{A}'; '\hat{V}^{load}_{B}'; '\hat{V}^{load}_{C}'};
% texPolar(Vtmp, VLabel, 'V_{rms}', 'raddeg', 3, 16, 'latex')

function str = texPolar(val, label,  units, format, precision, fntSize, interp)
%'val' is the complex number (or matrix of numbers) to print in magnitude/phase angle form
%'label' is how the value should be labeled, as a string or cell array of strings if 'val is a matrix
% 'Units' TeX or Latex string to place after the value as a unit
%'format' indicates to print in either radian ('rad') or degrees ('deg') or %both ('raddeg')
%'precision' is an integer, indicating how many numbers to place after the decimal point for both magnitude and angle
% 'fntSize' indicates the fontsize to render the text
% 'interp' indicates which interpreter to use, 'tex' or 'latex'. The default is Tex.

arguments (Input)
    val
    label = 'none'
    units = '';
    format (1,1) string = 'rad';
    precision = 3;
    fntSize = 16;
    interp = 'tex';
end

step = 3.5; %ystep for multi-line output
sind = 0;
pos = [50,50,1400,700]; %####NOTE: If the figure is too large for the screen you're using, change (1400,700) = (figure width, figure height) to fit your screen.
fmtStr = ['%.' num2str(precision) 'f'];
precision = fmtStr;

[n m] = size(val); %get dimensions of complex number matrix

if logical(sum(strcmp(label, 'none'), 'all')) || isempty(label)
    label = cell(n,m);
    for ip = 1:n
        for iq = 1:m
            label{ip,iq} = [inputname(1) '(' num2str(ip) ',' num2str(iq) ')'];
        end
    end
end

str = ''; %Initialize the string variable to be empty
if ~iscell(label) %check if the label is a string or a cell
    label = {label}; %If a string, turn into a cell
end

for i = 1:n;
    for k = 1:m
        if sign(angle(val(i,k))) <0
            altAng = angle(val(i,k))+2*pi;
        else
            altAng = angle(val(i,k))-2*pi;
        end

        if strcmp(interp, 'tex')
            if strcmp(format{1},'deg')
                str = [str label{i,k} '=' num2str(abs(val(i,k)), precision) ' \angle'  num2str(180/pi*(angle(val(i,k))), precision)  '° ' units ' = '...
                    num2str(abs(val(i,k)), precision) ' \angle' num2str(180/pi*altAng, precision) '°' units   char(10)];% Form epression String
            elseif strcmp(format{1},'rad')
                str = [str label{i,k} '=' num2str(abs(val(i,k))) 'e^{' num2str(sign(angle(val(i,k)))) 'j' num2str(abs(angle(val(i,k))), precision)  '} ' units ' = '...
                    num2str(abs(val(i,k)), precision) 'e^{' num2str(sign(altAng)) 'j' num2str(abs(altAng), precision)  '} ' units  char(10)];% Form epression String
            elseif strcmp(format{1},'raddeg')
                str = [str label{i,k} '=' num2str(abs(val(i,k)), precision) 'e^{' num2str(sign(angle(val(i,k)))) 'j' num2str(abs(angle(val(i,k))), precision)  '} ' units ' = '...
                    num2str(abs(val(i,k)), precision) 'e^{' num2str(sign(altAng)) 'j' num2str(abs(altAng), precision)  '} ' units ' = '...
                    num2str(abs(val(i,k)), precision) ' \angle'  num2str(180/pi*(angle(val(i,k))), precision)  '° ' units ' = '...
                    num2str(abs(val(i,k)), precision) ' \angle' num2str(180/pi*altAng, precision) '° ' units char(10)];% Form epression String
            end
        else
            if strcmp(format{1},'deg')
                str = [str '$' label{i,k} '=' num2str(abs(val(i,k)), precision) ' \angle'  num2str(180/pi*(angle(val(i,k))), precision)  '^\circ ' units ' = '...
                    num2str(abs(val(i,k)), precision) ' \angle' num2str(180/pi*altAng, precision) '^\circ' units  '$' char(10)];% Form epression String
            elseif strcmp(format{1},'rad')
                str = [str '$' label{i,k} '=' num2str(abs(val(i,k))) 'e^{' num2str(sign(angle(val(i,k)))) 'j' num2str(abs(angle(val(i,k))), precision)  '} ' units ' = '...
                    num2str(abs(val(i,k)), precision) 'e^{' num2str(sign(altAng)) 'j' num2str(abs(altAng), precision)  '} ' units '$' char(10)];% Form epression String
            elseif strcmp(format{1},'raddeg')
                str = [str '$' label{i,k} '=' num2str(abs(val(i,k)), precision) 'e^{' num2str(sign(angle(val(i,k)))) 'j' num2str(abs(angle(val(i,k))), precision)  '} ' units ' = '...
                    num2str(abs(val(i,k)), precision) 'e^{' num2str(sign(altAng)) 'j' num2str(abs(altAng), precision)  '} ' units ' = '...
                    num2str(abs(val(i,k)), precision) ' \angle'  num2str(180/pi*(angle(val(i,k))), precision)  '^\circ ' units ' = '...
                    num2str(abs(val(i,k)), precision) ' \angle' num2str(180/pi*altAng, precision) '^\circ ' units '$' char(10)];% Form epression String
            end
        end
    end
    str = [str char(10)];
end
figure('Position', pos);
plot(0,0)
set(gca, 'xlim', [0 15]);

if strcmp(interp, 'latex');
    run = 1;
    while run
        if length(str) > 1000
            inds = find(str == 10)
            grp = find(inds < 1000);
            newstr = str(1:inds(grp(end)));
            length(newstr);
            text(0.5,-step*sind, newstr, 'fontsize', fntSize, 'interpreter', interp);
            str = str(inds(grp(end))+1:end);
            sind = sind +1;
        else
            text(0.5,-step*sind, str, 'fontsize', fntSize, 'interpreter', interp);
            run = 0;
        end
    end
else
    text(0.5,0, str, 'fontsize', fntSize, 'interpreter', interp);
end
set(gca, 'ylim', [-step*(sind+0.5) 2]);
disp(str); %Print Expression string to standard output
end