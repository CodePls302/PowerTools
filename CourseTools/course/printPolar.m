%printPolar.m, ver. 3.0
%Dave Bowen, Fall 2025
%This function prints a complex number in polar form to the standard output
% The function works for single complex numbers, but also arrays or matrices of
% complex numbers with a cell array of labels. The third argument indiates
% whether to print in radians ('rad') or degrees ('deg').
%Example
% val = 3 + j*(3);
% printPolar(val, 'Zin', 'rad') returns 'Zin=4.2426*exp(1j*0.7854)'
% or an example of a vector of complex numbers

%Example
% val = 3 + j*(3);
% printPolar(val, 'Zin', 'deg') returns 'Zin=4.2426*exp(1j*0.7854) = 4.2426*exp(-1j*5.4978)'

%...or an example of a vector of complex numbers
% val = [3 + j*3; 20+j8];
% label = {'Ztrans'; 'Zload'} (cell array of string labels)
%UPDATE : passing an empty cell array will still print out the polar
%expression, with a label that matches the variable name
% e. g. printPolar(val, {}) or printPolar(val, [])
% printPolar(val, label) returns
%     'Ztrans=4.2426*exp(1j*0.7854)
%      Zload=21.5407*exp(1j*0.38051)
%printPolar also prints the expression to the standard output

function str = printPolar(val, label, format)
%'val' is the complex number (or matrix of numbers) to print in magnitude/phase angle form
%'label' is how the value should be labeled, as a string or cell array of strings if 'val is a matrix
%'format' in dicates to print in either radian ('rad') or degrees ('deg')

arguments (Input)
    val
    label = 'none'
    format (1,1) string = 'raddeg';    
end

[n m] = size(val); %get dimensions of complex number matrix


if logical(sum(strcmp(label, 'none'))) || isempty(label)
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

        if strcmp(format{1},'deg')
            str = [str label{i,k} '=' num2str(abs(val(i,k))) ' @ '  num2str(180/pi*(angle(val(i,k))))  '° = '...
                num2str(abs(val(i,k))) ' @ ' num2str(180/pi*altAng) '°'   char(10)];% Form epression String
        elseif strcmp(format{1},'rad')
            str = [str label{i,k} '=' num2str(abs(val(i,k))) '*exp(' num2str(sign(angle(val(i,k)))) 'j*' num2str(abs(angle(val(i,k))))  ') = '...
                num2str(abs(val(i,k))) '*exp(' num2str(sign(altAng)) 'j*' num2str(abs(altAng))  ')' char(10)];% Form epression String
        else
            str = [str label{i,k} '=' num2str(abs(val(i,k))) ' @ '  num2str(180/pi*(angle(val(i,k))))  '° = '...
                num2str(abs(val(i,k))) ' @ ' num2str(180/pi*altAng) '°' ... 
                ' =' num2str(abs(val(i,k))) '*exp(' num2str(sign(angle(val(i,k)))) 'j*' num2str(abs(angle(val(i,k))))  ') = '...
                num2str(abs(val(i,k))) '*exp(' num2str(sign(altAng)) 'j*' num2str(abs(altAng))  ')' char(10)];% Form epression String
        end
    end
    str = [str char(10)];
end

disp(str); %Print Expression string to standard output
end