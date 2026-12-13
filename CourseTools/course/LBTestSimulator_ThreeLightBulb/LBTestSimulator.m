function varargout = LBTestSimulator(varargin)
%Dave Bowen, ENEE 473, Spring 2022
%Three light bulb tester simulator
% LBTESTSIMULATOR MATLAB code for LBTestSimulator.fig
%      LBTESTSIMULATOR, by itself, creates a new LBTESTSIMULATOR or raises the existing
%      singleton*.
%
%      H = LBTESTSIMULATOR returns the handle to a new LBTESTSIMULATOR or the handle to
%      the existing singleton*.
%
%      LBTESTSIMULATOR('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in LBTESTSIMULATOR.M with the given input arguments.
%
%      LBTESTSIMULATOR('Property','Value',...) creates a new LBTESTSIMULATOR or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before LBTestSimulator_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to LBTestSimulator_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help LBTestSimulator

% Last Modified by GUIDE v2.5 22-Apr-2022 07:10:29

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
    'gui_Singleton',  gui_Singleton, ...
    'gui_OpeningFcn', @LBTestSimulator_OpeningFcn, ...
    'gui_OutputFcn',  @LBTestSimulator_OutputFcn, ...
    'gui_LayoutFcn',  [] , ...
    'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before LBTestSimulator is made visible.
function LBTestSimulator_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to LBTestSimulator (see VARARGIN)

% Choose default command line output for LBTestSimulator
handles.output = hObject;

set(handles.edit7, 'String', '1'); %initialize hidden loopstop variable to 1

axes(handles.axes1); %initialize channel 1 axes
axis off

axes(handles.axes2); %initialize channel 2 axes
axis off

axes(handles.axes3); %initialize channel 3 axes
axis off

axes(handles.axes1);
handles.hch1 = rectangle('Position', [0,0,100,100], 'curvature', [1 1], 'FaceColor', [1 0 0]); %initialize channel 1 circle plot

axes(handles.axes2);
handles.hch2 = rectangle('Position', [0,0,100,100], 'curvature', [1 1], 'FaceColor', [0 1 0]);%initialize channel 2 circle plot

axes(handles.axes3);
handles.hch3 = rectangle('Position', [0,0,100,100], 'curvature', [1 1], 'FaceColor', [0 0 1]);%initialize channel 3 circle plot

title(handles.axes5,  'Channel 1 voltage difference'); %initialize Voltage plot axes with labels
xlabel(handles.axes5,  'time (seconds)');
ylabel(handles.axes5, 'Voltage');

title(handles.axes6,  'Lamp intensity of all channels'); %initialize Intensity plot axes with labels
xlabel(handles.axes6,  'time (seconds)');
ylabel(handles.axes6, 'Intensity');

set(handles.popupmenu1, 'String', {'A, B, C', 'A, C, B'}); %initialize phase sequence popup menus
set(handles.popupmenu2, 'String', {'A, B, C', 'A, C, B'}); %initialize phase sequence popup menus

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes LBTestSimulator wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = LBTestSimulator_OutputFcn(hObject, eventdata, handles)
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;



function edit1_Callback(hObject, eventdata, handles)
% hObject    handle to edit1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit1 as text
%        str2double(get(hObject,'String')) returns contents of edit1 as a double


% --- Executes during object creation, after setting all properties.
function edit1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit2_Callback(hObject, eventdata, handles)
% hObject    handle to edit2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit2 as text
%        str2double(get(hObject,'String')) returns contents of edit2 as a double


% --- Executes during object creation, after setting all properties.
function edit2_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit3_Callback(hObject, eventdata, handles)
% hObject    handle to edit3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit3 as text
%        str2double(get(hObject,'String')) returns contents of edit3 as a double


% --- Executes during object creation, after setting all properties.
function edit3_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu1.
function popupmenu1_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu1 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu1


% --- Executes during object creation, after setting all properties.
function popupmenu1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit4_Callback(hObject, eventdata, handles)
% hObject    handle to edit4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit4 as text
%        str2double(get(hObject,'String')) returns contents of edit4 as a double


% --- Executes during object creation, after setting all properties.
function edit4_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit5_Callback(hObject, eventdata, handles)
% hObject    handle to edit5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit5 as text
%        str2double(get(hObject,'String')) returns contents of edit5 as a double


% --- Executes during object creation, after setting all properties.
function edit5_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit6_Callback(hObject, eventdata, handles)
% hObject    handle to edit6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit6 as text
%        str2double(get(hObject,'String')) returns contents of edit6 as a double


% --- Executes during object creation, after setting all properties.
function edit6_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu2.
function popupmenu2_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu2 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu2


% --- Executes during object creation, after setting all properties.
function popupmenu2_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.text19, 'String', 'Running...');  %set status text to 'Running..."
set(handles.text19, 'BackgroundColor', [0 1 0]); %set status background color to green
Vsg = str2num(get(handles.edit1, 'String')); %get the SG voltage from the textbox
fsg = str2num(get(handles.edit2, 'String')); %get the sg frequency from the textbox
p = str2num(get(handles.edit9, 'String')); %get the pole number from the textbox
phisg =  pi/180*str2num(get(handles.edit3, 'String')); %get the SG phase from the text bax, and convert it to radians
SGseq = get(handles.popupmenu1, 'value'); %get the SG phase sequence from the popup menu

Vgrid = str2num(get(handles.edit4, 'String')); %Get the grid voltage from the textbox
fgrid = str2num(get(handles.edit5, 'String')); %get the grid frequency from the textbox
phigrid = pi/180*str2num(get(handles.edit6, 'String')); %get the grid phase from the textbox, convert it to radians
Gridseq = get(handles.popupmenu2, 'value'); %Get grid phase sequency from the popup menu

fdif = abs(fsg - fgrid); %beat frequency
fmin = min(fsg, fgrid); %minimum frequency of SG or grid
fmax = max(fsg, fgrid); %maximum frequency of SG or grid
Tdif = abs(1/fdif); %period of beat frequency

Fs = 60*fmax; %Set sample rate proportional to the highest frequency
Ts = 1/Fs; %computer sample period

nsg = 120*fsg/p; %Calculate the SG rotor speed
set(handles.edit10, 'String', num2str(nsg, 5)); %set indicator to the rotor speed

global brightChange; %Set global brightness changed flag
brightChange = 1; %Set global brightness changed flag

if fdif < 1e-3 %if the beat frequency is exceptionally low
    t = [0:Ts:5]; %create time vector for analysis of signal, cap calculation period at 5 seconds
    fincMax = 25; %Maxmium observable frequency from incandescent bulb
    fval = floor(fincMax*5); %compute FFT frequency index of 25 Hz
    stepf = 0.025; %1/number of points per period of beat frequency
else
    t = [0:Ts:2*Tdif]; %%create time vector for analysis of signal, up to twice the beat period
    f0 = 0.5*fdif; %The fundamental FFT frequency
    fincMax = 25; %Maxmium observable frequency from incandescent bulb
    fval = floor(fincMax/f0); %compute FFT frequency index of 25 Hz
    stepf = min(0.1, 0.1/(10*Tdif)); %calculate the step factor, at a maximum of 10 points/beat period
end

wgrid = 2*pi*fgrid; %grid angular frequency
wsg = 2*pi*fsg; %SG angular frequency

VDiffMax = (Vgrid+Vsg); %The maximum possible voltage difference

StopSim = '1'; %Control indicator for stopping the loop
% Calculate the voltage difference, depending on the phase sequences
if Gridseq == 1 %Grid is A, B, C
    Vgrid1 = Vgrid*cos(wgrid*t+phigrid);
    Vgrid2 = Vgrid*cos(wgrid*t+phigrid-2*pi/3);
    Vgrid3 = Vgrid*cos(wgrid*t+phigrid-4*pi/3);
    if SGseq == 1 %SG is A, B, C
        Vsg1 = Vsg*cos(wsg*t+phisg);
        Vsg2 = Vsg*cos(wsg*t+phisg-2*pi/3);
        Vsg3 = Vsg*cos(wsg*t+phisg-4*pi/3);
    else    %SG is A, C, B
        Vsg1 = Vsg*cos(wsg*t+phisg);
        Vsg2 = Vsg*cos(wsg*t+phisg-4*pi/3);
        Vsg3 = Vsg*cos(wsg*t+phisg-2*pi/3);
    end
else %Grid is A, C, B
    Vgrid1 = Vgrid*cos(wgrid*t+phigrid);
    Vgrid2 = Vgrid*cos(wgrid*t+phigrid-4*pi/3);
    Vgrid3 = Vgrid*cos(wgrid*t+phigrid-2*pi/3);
    if SGseq == 1 %SG is A, B, C
        Vsg1 = Vsg*cos(wsg*t+phisg);
        Vsg2 = Vsg*cos(wsg*t+phisg-2*pi/3);
        Vsg3 = Vsg*cos(wsg*t+phisg-4*pi/3);
    else    %SG is A, C, B
        Vsg1 = Vsg*cos(wsg*t+phisg);
        Vsg2 = Vsg*cos(wsg*t+phisg-4*pi/3);
        Vsg3 = Vsg*cos(wsg*t+phisg-2*pi/3);
    end
end
Vdiff1 = Vsg1 - Vgrid1; %Channel 1 voltage difference
Vdiff2 = Vsg2 - Vgrid2; %Channel 2 voltage difference
Vdiff3 = Vsg3 - Vgrid3; %Channel 3 voltage difference

preMax = ([max(Vdiff1.^2) max(Vdiff2.^2) max(Vdiff3.^2)]); %Calculate the prefiltering maxima of the data

fd1 = fft(Vdiff1.^2); %Channel 1 - Take the fourier transformer of the power (Vdifference squared)
fd2 = fft(Vdiff2.^2); %Channel 2 - Take the fourier transformer of the power (Vdifference squared)
fd3 = fft(Vdiff3.^2); %Channel 3 - Take the fourier transformer of the power (Vdifference squared)

fd1(fval:end) = 0; %Channel 1 - Filter out frequencies beyond the observable frequencies on an incandescent bulb
fd2(fval:end) = 0; %Channel 2 - Filter out frequencies beyond the observable frequencies on an incandescent bulb
fd3(fval:end) = 0; %Channel 3 - Filter out frequencies beyond the observable frequencies on an incandescent bulb

VdFilt1 = real(ifft(fd1)); %Channel 1 - Reconstruct Power signal (poorly labeled as VdFilt) from filtered frequency data
VdFilt2 = real(ifft(fd2)); %Channel 2 - Reconstruct Power signal (poorly labeled as VdFilt) from filtered frequency data
VdFilt3 = real(ifft(fd3)); %Channel 3 - Reconstruct Power signal (poorly labeled as VdFilt) from filtered frequency data

postMax = ([max(VdFilt1) max(VdFilt2) max(VdFilt3)]); %Calculate the postfiltering maximum of the data
filtRat = preMax./postMax; % calculate the ratio of filtering for each channel
p1 = filtRat(1)/VDiffMax^2; %Channel 1 - Compute scale factor to recover intensity lost from filtering, divide by the theoretical maximum voltage difference squared
p2 = filtRat(2)/VDiffMax^2; %Channel 2 - Compute scale factor to recover intensity lost from filtering, divide by the theoretical maximum voltage difference squared
p3 = filtRat(3)/VDiffMax^2; %Channel 3 - Compute scale factor to recover intensity lost from filtering, divide by the theoretical maximum voltage difference squared

VdFilt1 = p1*VdFilt1; %Channel 1 - rescale filtered power data to match the peak of the original data
VdFilt2 = p2*VdFilt2; %Channel 2 - rescale filtered power data to match the peak of the original data
VdFilt3 = p3*VdFilt3; %Channel 3 - rescale filtered power data to match the peak of the original data

axes(handles.axes5); %Select figure axes
plot(t, Vdiff1); %Plot channel 1 unfiltered voltage difference signal
grid on
title(handles.axes5,  'Channel 1 voltage difference');
xlabel(handles.axes5,  'time (seconds)');
ylabel(handles.axes5, 'Voltage');
axis('tight');


if fdif==0 %If the frequencies truly match, assume a fdif of 2.5Hz
    step = floor(stepf*Fs/2.5); %Calculate step size to sample larger data set, appropriate for lower frequencies
else
    step = floor(stepf*Fs/fdif); %Calculate step size to sample larger data set, appropriate for lower frequencies
end

tp = t(1:step:length(t)); %Subset time vector

if max(VdFilt1)==0 || isnan(max(VdFilt1)) %if the signal difference is 0 everywhere, the signals match
    I1 = zeros(1,length(tp)); %Inensity will be 0
else
    I1 = (VdFilt1(1:step:length(t))); %Channel 1 - Take sample set of high resolution data
end

if max(VdFilt2)==0 || isnan(max(VdFilt2))%if the signal difference is 0 everywhere, the signals match
    I2 = zeros(1,length(tp));%Inensity will be 0
else
    I2 = (VdFilt2(1:step:length(t)));%Channel 2 - Take sample set of high resolution data
end

if max(VdFilt3)==0 || isnan(max(VdFilt3)) %if the signal difference is 0 everywhere, the signals match
    I3 =zeros(1,length(tp));%Inensity will be 0
else
    I3 = (VdFilt3(1:step:length(t)));%Channel 3 - Take sample set of high resolution data
end

axes(handles.axes6)
plot(tp, I1, tp, I2, tp, I3, 'linewidth', 3) %Plot intensity of all three channels of the 3LBT
grid on
title(handles.axes6,  'Lamp intensity of all channels');
xlabel(handles.axes6,  'time (seconds)');
ylabel(handles.axes6, 'Intensity GRGRGR');
axis('tight');
drawnow

bco = 1;
Color = get(handles.checkbox1, 'Value'); %Check to see if the lightbulbs should be in color
while strcmp(StopSim, '1') %Check stop variable (StopSim = 1 means continue, StopSim = 0 means stop)
    i=1; %Initialize loop counter variable
    loopstart = tic; %Get start time of the outer loop
    while i<=length(tp) && strcmp(get(handles.edit7, 'String'), '1') %step through the subset time vector, while checking to see if the stop button was pressed
        itstart = tic; %get start time of the inner loop
        if brightChange %check the brightness change flag
            Bright = 3*get(handles.radiobutton1,'Value')+2*get(handles.radiobutton2,'Value')+get(handles.radiobutton3,'Value'); %check the front panel buttons and set the bright control type
            switch Bright %switch on the case of brightness control
                case 3 %autoset brightness
                    set(handles.slider1, 'Value', 1); %set slider value to a default of 1
                    minI = min([min(VdFilt1) min(VdFilt2) min(VdFilt3)]); %find the min of the new scaled data
                    %                     I1p = I1/maxI; %divide the intensity by the all-channel max intensity
                    %                     I2p = I2/maxI;
                    %                     I3p = I3/maxI;
                    
                    I1p = I1-minI; %divide the intensity by the all-channel max intensity
                    I2p = I2-minI;
                    I3p = I3-minI;
                    
                    maxI = max([max(I1p) max(I2p) max(I3p)]); %find the max of the max intensity of the three channels
                    %                     minI = min([min(VdFilt1) min(VdFilt2) min(VdFilt3)]); %find the min of the new scaled data
                    %                     midpoint = (1-minI)/2+minI; %calculate the midpoint of all of the channels
                    if maxI<1e-4
                        I1p = I1p+0.5; %position data at the midpoint
                        I2p = I2p+0.5;
                        I3p = I3p+0.5;
                    else
                        I1p = I1p/maxI; %position data at the midpoint
                        I2p = I2p/maxI;
                        I3p = I3p/maxI;
                    end
                case 2 %Default static brightness value
                    set(handles.slider1, 'Value', 1); %set slider default value
                    I1p = I1;
                    I2p = I2;
                    I3p = I3;
                case 1 %manual control brightness
                    magDiff = str2num(get(handles.edit8, 'String')); %Get max slider value from front panel
                    bco = magDiff*get(handles.slider1, 'Value'); %Calculate scale value for intensity
                    I1p = bco*I1; %scale the data
                    I2p = bco*I2;
                    I3p = bco*I3;
                    I1p(find(I1p>=1)) = 1; %Cap the data at intensity = 1
                    I2p(find(I2p>=1)) = 1;
                    I3p(find(I3p>=1)) = 1;
            end
            axes(handles.axes6)
            plot(tp, I1p, tp, I2p, tp, I3p, 'linewidth', 3) %Plot intensity of all three channels of the 3LBT
            grid on
            title(handles.axes6,  'Lamp intensity of all channels');
            xlabel(handles.axes6,  'time (seconds)');
            ylabel(handles.axes6, 'Intensity');
            axis('tight');
            drawnow
            brightChange = 0; %Reset the brightChange flag
        end
        
        if Color==1 %if light bulbs in color
            set(handles.hch1, 'FaceColor', I1p(i)*[1 0 0]); %Set color of channel 1 bulb
            set(handles.hch2, 'FaceColor', I2p(i)*[0 1 0]);%Set color of channel 2 bulb
            set(handles.hch3, 'FaceColor', I3p(i)*[0 0 1]);%Set color of channel 3 bulb
            drawnow
            while toc(itstart) < step*Ts %Check inner loop timer, wait until elapsed time is equal to the new sampling period
            end
        else %if light bulbs in grayscale
            set(handles.hch1, 'FaceColor', I1p(i)*[1 1 1]);%Set shade of channel 1 bulb
            set(handles.hch2, 'FaceColor', I2p(i)*[1 1 1]);%Set shade of channel 2 bulb
            set(handles.hch3, 'FaceColor', I3p(i)*[1 1 1]);%Set shade of channel 3 bulb
            drawnow
            while toc(itstart) < step*Ts%Check inner loop timer, wait until elapsed time is equal to the new sampling period
            end
        end
        i = i+1; %Increment loop
    end
    dtf = toc(loopstart); %get elapsed outer loop time
    StopSim = get(handles.edit7, 'String'); %check stop button
    Color = get(handles.checkbox1, 'Value'); %check color checkbox
    set(handles.text19, 'String', ['Running...Displayed f=' num2str(2/(dtf)) 'Hz']); %Update status with actual display frequency
end
set(handles.edit7, 'String', '1'); %Reset StopSim variable
set(handles.text19, 'String', 'Stopped'); %Update status to 'Stopped'
set(handles.text19, 'BackgroundColor', [1 0 0]); %Update status background color to red



% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.edit7, 'String', '0'); %Stop button sets hidden loopstop variable to 0



function edit7_Callback(hObject, eventdata, handles)
% hObject    handle to edit7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit7 as text
%        str2double(get(hObject,'String')) returns contents of edit7 as a double


% --- Executes during object creation, after setting all properties.
function edit7_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in checkbox1.
function checkbox1_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox1


% --- Executes on slider movement.
function slider1_Callback(hObject, eventdata, handles)
% hObject    handle to slider1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global brightChange;
brightChange = 1;
% Hints: get(hObject,'Value') returns position of slider
%        get(hObject,'Min') and get(hObject,'Max') to determine range of slider


% --- Executes during object creation, after setting all properties.
function slider1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to slider1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: slider controls usually have a light gray background.
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end


% --- Executes on button press in radiobutton1.
function radiobutton1_Callback(hObject, eventdata, handles)
% hObject    handle to radiobutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global brightChange;
brightChange = 1;
set(handles.radiobutton2, 'Value', 0)
set(handles.radiobutton3, 'Value', 0)

% Hint: get(hObject,'Value') returns toggle state of radiobutton1


% --- Executes on button press in radiobutton2.
function radiobutton2_Callback(hObject, eventdata, handles)
% hObject    handle to radiobutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global brightChange;
brightChange = 1;
set(handles.radiobutton1, 'Value', 0)
set(handles.radiobutton3, 'Value', 0)

% Hint: get(hObject,'Value') returns toggle state of radiobutton2


% --- Executes on button press in radiobutton3.
function radiobutton3_Callback(hObject, eventdata, handles)
% hObject    handle to radiobutton3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global brightChange;
brightChange = 1;
set(handles.radiobutton1, 'Value', 0)
set(handles.radiobutton2, 'Value', 0)
% Hint: get(hObject,'Value') returns toggle state of radiobutton3



function edit8_Callback(hObject, eventdata, handles)
% hObject    handle to edit8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit8 as text
%        str2double(get(hObject,'String')) returns contents of edit8 as a double
changeBright = 1;


% --- Executes during object creation, after setting all properties.
function edit8_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit9_Callback(hObject, eventdata, handles)
% hObject    handle to edit9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit9 as text
%        str2double(get(hObject,'String')) returns contents of edit9 as a double


% --- Executes during object creation, after setting all properties.
function edit9_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit10_Callback(hObject, eventdata, handles)
% hObject    handle to edit10 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit10 as text
%        str2double(get(hObject,'String')) returns contents of edit10 as a double


% --- Executes during object creation, after setting all properties.
function edit10_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit10 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
