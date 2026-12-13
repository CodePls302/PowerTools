function varargout = StatorFieldSim(varargin)
% STATORFIELDSIM MATLAB code for StatorFieldSim.fig
%      STATORFIELDSIM, by itself, creates a new STATORFIELDSIM or raises the existing
%      singleton*.
%
%      H = STATORFIELDSIM returns the handle to a new STATORFIELDSIM or the handle to
%      the existing singleton*.
%
%      STATORFIELDSIM('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in STATORFIELDSIM.M with the given input arguments.
%
%      STATORFIELDSIM('Property','Value',...) creates a new STATORFIELDSIM or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before StatorFieldSim_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to StatorFieldSim_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help StatorFieldSim

% Last Modified by GUIDE v2.5 28-Feb-2026 05:55:19

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
    'gui_Singleton',  gui_Singleton, ...
    'gui_OpeningFcn', @StatorFieldSim_OpeningFcn, ...
    'gui_OutputFcn',  @StatorFieldSim_OutputFcn, ...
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


% --- Executes just before StatorFieldSim is made visible.
function StatorFieldSim_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to StatorFieldSim (see VARARGIN)

% Choose default command line output for StatorFieldSim
handles.output = hObject;
set(handles.popupmenu1,'Value',3);
global running;
running = false;
% Update handles structure
guidata(hObject, handles);

% set(handles.get('axes1'),

% UIWAIT makes StatorFieldSim wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = StatorFieldSim_OutputFcn(hObject, eventdata, handles)
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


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


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% set(handles.pushbutton1, 'Value', 0)
global running;
running = true;

set(handles.pushbutton1, 'Enable', 'off');
set(handles.pushbutton1, 'Fontsize', 12);
set(handles.pushbutton1, 'String', 'Simulating...');
set(handles.pushbutton1, 'BackgroundColor', [0.94 0.94 0.94]);

set(handles.pushbutton2, 'Enable', 'on');
set(handles.pushbutton2, 'String', 'Stop Sim');
set(handles.pushbutton2, 'BackgroundColor', 'r');

%REcord a video?
RecVideo = get(handles.checkbox8, 'Value');

%Load Variables from GUI objects
I0A = str2num(get(handles.edit7, 'String')); % Phase A Current Magnitude
I0B = str2num(get(handles.edit8, 'String'));% Phase B Current Magnitude
I0C = str2num(get(handles.edit9, 'String'));% Phase C Current Magnitude

PhiA = pi/180*str2num(get(handles.edit10, 'String')); %Phase A phase shift
PhiB = pi/180*str2num(get(handles.edit2, 'String'));%Phase B phase shift
PhiC = pi/180*str2num(get(handles.edit3, 'String'));%Phase C phase shift


ThetA = pi/180*str2num(get(handles.edit14, 'String')); %Phase A angular location
ThetB = pi/180*str2num(get(handles.edit15, 'String'));%Phase B angular location
ThetC = pi/180*str2num(get(handles.edit16, 'String'));%Phase C angular location

polnumCells = (get(handles.popupmenu2, 'String'));%number of poles
polnum = str2num(polnumCells{get(handles.popupmenu2, 'Value')});
pnumCells = (get(handles.popupmenu1, 'String'));%number of phases
pnum = str2num(pnumCells(get(handles.popupmenu1, 'Value')));

PlotFieldMap = get(handles.checkbox1, 'Value');

RotorR = str2num(get(handles.edit21, 'String'));
RotorL = 1e-3*str2num(get(handles.edit22, 'String'));

distribute = get(handles.checkbox2, 'Value'); %Checkbox whether to distribute the windings
dbllayer = get(handles.checkbox5, 'Value'); %Checkbox whether to distribute the windings

BarNum = str2num(get(handles.edit18, 'String')); %Number of rotor bar pairs
slip = str2num(get(handles.edit19, 'String')); %Rotor slip
BarNum = polnum*pnum/2;
set(handles.edit18, 'String',num2str(BarNum));
a = 5; %Radius of stator
mu0 = 4*pi*1e-7;  %Vacuum permeability
mur = 5000;  %Relative Permeability of stator pole piece material
mu = mur*mu0; %Effective permeability
wr = 0.25; %Radius of wires carrying current

f = 60; % Electrical frequency of current
T = 1/f; % Period of current
dt = T*str2num(get(handles.edit17, 'String'));   % Time increment of simulation
w = 2*pi*f;  %angular frequency of winding current
t = [0:dt:2*T-dt];  %time span of simulation

BarCoord = zeros(2,2,BarNum); %Initialize rotor Bar Coordinate variable

%Calculate rotor bar coords
arot = str2num(get(handles.edit20, 'String'))*a; %rotor radius
dbarthet = pi/BarNum; %angular separation between rotor par pairs
barThet0 = PhiA; %initial angle of rotor bars
nsync = 120*f/polnum; % synchronous speed (rpm)
OmegaSyn = 4*pi*f/polnum;
n = nsync*(1-slip); % rotor speed in (rpm)
wrot = 2*pi*n/(60); % rotor angular speed
Zrot = RotorR + j*w*RotorL;
PF = atan(w*RotorL/RotorR);
dtelect = PF/w; %time shift of power factor;
PFdisc = floor(dtelect/dt); % number of discrete time increments equal to the power factor of the rotor

thetAg = [0:0.01*pi:2*pi]; %Define the circle for the air gap
CirclePol = [thetAg', a*ones(length(thetAg),1)]; %Define stator circle for drawing on plot
CircleCart = zeros(length(thetAg), 2); %Convert stator circle to cartesian coords
[CircleCart(:,1) CircleCart(:,2)] = pol2cart(CirclePol(:,1), CirclePol(:,2));

[xag yag] = pol2cart(thetAg, (a-0.025*a)*ones(1,length(thetAg)));

ki = 0;

slots = 1; %set default slots to 1
dr = 0; %set default layer offset to 0
% Determine the number of distribution slots
if distribute
    if pnum ==1 
        slots = 6;
    elseif pnum == 2
        if polnum == 4
            slots = 4;
        else
            slots = 6;
        end
    elseif pnum == 3
    if polnum ==4
        if dbllayer
            slots = 6;
            dr = 0.1*a; %distance offset for plotting double layer windings
        else
            slots = 3;
        end
    else        
        if dbllayer
            slots = 6;
        else
            slots = 6;
        end
    end
    end
end

%Calculate coordinates of Rotor bars
for i=1:polnum/2
    for k=1:pnum
        ki = ki+1;
        BarCoord(:,:,ki) = [arot, barThet0+(k-1)*dbarthet+(i-1)*4*pi/polnum; arot, barThet0+(k-1)*dbarthet+(i-1)*4*pi/polnum+2*pi/polnum];
    end
end

% 3-Phase current definitions
switch pnum %Inactive phases are set to have 0 current
    case 1 %Phase A active
        Ia = I0A*cos(w*t-PhiA);
        Ib = zeros(1,length(t));
        Ic = zeros(1,length(t));
    case 2 %Phase A and B active
        Ia = I0A*cos(w*t-PhiA);
        Ib = I0B*cos(w*t-PhiB);
        Ic = zeros(1,length(t));
    case 3 %Phase A, B, and C active
        Ia = I0A*cos(w*t-PhiA);
        Ib = I0B*cos(w*t-PhiB);
        Ic = I0C*cos(w*t-PhiC);
end
gamma = 2*pi/36; %angle between stator slots
AcoordPol = zeros(slots*polnum, 2); %Initialize wire coordinate vector for phase A
BcoordPol = zeros(slots*polnum, 2); %Initialize wire coordinate vector for phase B
CcoordPol = zeros(slots*polnum, 2);%Initialize wire coordinate vector for phase C

AcoordPolPlots = zeros(slots*polnum, 2); %Initialize wire coordinate vector for phase A
BcoordPolPlots = zeros(slots*polnum, 2); %Initialize wire coordinate vector for phase B
CcoordPolPlots = zeros(slots*polnum, 2);%Initialize wire coordinate vector for phase C

%Polar coordinates of wires (2D cross section of stator)
switch polnum
    case 2
        for di = 1:slots
            AcoordPol(di,:) = [a, ThetA - (di-1)*gamma]; 
            AcoordPol(di+slots,:) = [a, ThetA - (di-1)*gamma+pi]; 
            BcoordPol(di,:) = [a, ThetB - (di-1)*gamma]; 
            BcoordPol(di+slots,:) = [a, ThetB - (di-1)*gamma+pi]; 
            CcoordPol(di,:) = [a, ThetC - (di-1)*gamma]; 
            CcoordPol(di+slots,:) = [a, ThetC - (di-1)*gamma+pi];             
            
            AcoordPolPlots(di,:) = [a, ThetA - (di-1)*gamma]; 
            AcoordPolPlots(di+slots,:) = [a+dr, ThetA - (di-1)*gamma+pi]; 
            BcoordPolPlots(di,:) = [a, ThetB - (di-1)*gamma]; 
            BcoordPolPlots(di+slots,:) = [a+dr, ThetB - (di-1)*gamma+pi]; 
            CcoordPolPlots(di,:) = [a, ThetC - (di-1)*gamma]; 
            CcoordPolPlots(di+slots,:) = [a+dr, ThetC - (di-1)*gamma+pi]; 
        end
%         if distribute % 1 layer, 36 slot distribution, 6 slots/segment
%             AcoordPol = [a, ThetA-6*gamma; a, ThetA-4*gamma;a, ThetA-2*gamma; a, ThetA; a, ThetA+2*gamma;a, ThetA+4*gamma;...
%                 a, ThetA-6*gamma+pi;a, ThetA-4*gamma+pi;a, ThetA-2*gamma+pi; a, ThetA+pi; a, ThetA+2*gamma+pi;a, ThetA+4*gamma+pi];
%             BcoordPol = [a, ThetB-6*gamma;a, ThetB-4*gamma;a, ThetB-2*gamma; a, ThetB; a, ThetB+2*gamma;a, ThetB+4*gamma;...
%                 a, ThetB-6*gamma+pi;a, ThetB-4*gamma+pi;a, ThetB-2*gamma+pi; a, ThetB+pi; a, ThetB+2*gamma+pi;a, ThetB+4*gamma+pi];
%             CcoordPol = [a, ThetC-6*gamma;a, ThetC-4*gamma;a, ThetC-2*gamma; a, ThetC; a, ThetC+2*gamma;a, ThetC+4*gamma;...
%                 a, ThetC-6*gamma+pi;a, ThetC-4*gamma+pi;a, ThetC-2*gamma+pi; a, ThetC+pi; a, ThetC+2*gamma+pi;a, ThetC+4*gamma+pi];
%             %         AcoordPol = [a, ThetA-6*gamma; a, ThetA-5*gamma; a, ThetA-4*gamma; a, ThetA-3*gamma; a, ThetA-2*gamma; a, ThetA-gamma; a, ThetA; a, ThetA+1*gamma;a, ThetA+2*gamma;a, ThetA+3*gamma;a, ThetA+4*gamma;a, ThetA+5*gamma;...
%             %             a, ThetA-6*gamma+pi;a, ThetA-5*gamma+pi; a, ThetA-4*gamma+pi;a, ThetA-3*gamma+pi;a, ThetA-2*gamma+pi; a, ThetA-gamma+pi; a, ThetA+pi; a, ThetA+gamma+pi; a, ThetA+2*gamma+pi;a, ThetA+3*gamma+pi; a, ThetA+4*gamma+pi;a, ThetA+5*gamma+pi];
%             %         BcoordPol = [a, ThetB-6*gamma; a, ThetB-5*gamma; a, ThetB-4*gamma; a, ThetB-3*gamma; a, ThetB-2*gamma; a, ThetB-gamma; a, ThetB; a, ThetB+1*gamma;a, ThetB+2*gamma;a, ThetB+3*gamma;a, ThetB+4*gamma;a, ThetB+5*gamma;...
%             %             a, ThetB-6*gamma+pi;a, ThetB-5*gamma+pi; a, ThetB-4*gamma+pi;a, ThetB-3*gamma+pi;a, ThetB-2*gamma+pi; a, ThetB-gamma+pi; a, ThetB+pi; a, ThetB+gamma+pi; a, ThetB+2*gamma+pi;a, ThetB+3*gamma+pi; a, ThetB+4*gamma+pi;a, ThetB+5*gamma+pi];
%             %         CcoordPol = [a, ThetC-6*gamma; a, ThetC-5*gamma; a, ThetC-4*gamma; a, ThetC-3*gamma; a, ThetC-2*gamma; a, ThetC-gamma; a, ThetC; a, ThetC+1*gamma;a, ThetC+2*gamma;a, ThetC+3*gamma;a, ThetC+4*gamma;a, ThetC+5*gamma;...
%             %             a, ThetC-6*gamma+pi;a, ThetC-5*gamma+pi; a, ThetC-4*gamma+pi;a, ThetC-3*gamma+pi;a, ThetC-2*gamma+pi; a, ThetC-gamma+pi; a, ThetC+pi; a, ThetC+gamma+pi; a, ThetC+2*gamma+pi;a, ThetC+3*gamma+pi; a, ThetC+4*gamma+pi;a, ThetC+5*gamma+pi];
%             %         BcoordPol = [a, ThetB-6*gamma;a, ThetB-4*gamma;a, ThetB-2*gamma; a, ThetB; a, ThetB+2*gamma;a, ThetB+4*gamma;...
%             %             a, ThetB-6*gamma+pi;a, ThetB-4*gamma+pi;a, ThetB-2*gamma+pi; a, ThetB+pi; a, ThetB+2*gamma+pi;a, ThetB+4*gamma+pi];
%             %         CcoordPol = [a, ThetC-6*gamma;a, ThetC-4*gamma;a, ThetC-2*gamma; a, ThetC; a, ThetC+2*gamma;a, ThetC+4*gamma;...
%             %             a, ThetC-6*gamma+pi;a, ThetC-4*gamma+pi;a, ThetC-2*gamma+pi; a, ThetC+pi; a, ThetC+2*gamma+pi;a, ThetC+4*gamma+pi];
%         else
%             AcoordPol = [a, ThetA; a, ThetA+pi];
%             BcoordPol = [a, ThetB; a, ThetB+pi];
%             CcoordPol = [a, ThetC; a, ThetC+pi];
%         end
    case 4        
        for di = 1:slots
            AcoordPol(di,:) = [a, ThetA - (di-1)*gamma]; 
            AcoordPol(di+slots,:) = [a, ThetA - (di-1)*gamma+pi/2];
            AcoordPol(di+2*slots,:) = [a, ThetA - (di-1)*gamma+pi]; 
            AcoordPol(di+3*slots,:) = [a, ThetA - (di-1)*gamma+3*pi/2];  
            BcoordPol(di,:) = [a, ThetB - (di-1)*gamma]; 
            BcoordPol(di+slots,:) = [a, ThetB - (di-1)*gamma+pi/2];
            BcoordPol(di+2*slots,:) = [a, ThetB - (di-1)*gamma+pi]; 
            BcoordPol(di+3*slots,:) = [a, ThetB - (di-1)*gamma+3*pi/2]; 
            CcoordPol(di,:) = [a, ThetC - (di-1)*gamma]; 
            CcoordPol(di+slots,:) = [a, ThetC - (di-1)*gamma+pi/2];
            CcoordPol(di+2*slots,:) = [a, ThetC - (di-1)*gamma+pi]; 
            CcoordPol(di+3*slots,:) = [a, ThetC - (di-1)*gamma+3*pi/2]; 
            
            
            AcoordPolPlots(di,:) = [a, ThetA - (di-1)*gamma]; 
            AcoordPolPlots(di+slots,:) = [a+dr, ThetA - (di-1)*gamma+pi/2];
            AcoordPolPlots(di+2*slots,:) = [a, ThetA - (di-1)*gamma+pi]; 
            AcoordPolPlots(di+3*slots,:) = [a+dr, ThetA - (di-1)*gamma+3*pi/2];  
            BcoordPolPlots(di,:) = [a, ThetB - (di-1)*gamma]; 
            BcoordPolPlots(di+slots,:) = [a+dr, ThetB - (di-1)*gamma+pi/2];
            BcoordPolPlots(di+2*slots,:) = [a, ThetB - (di-1)*gamma+pi]; 
            BcoordPolPlots(di+3*slots,:) = [a+dr, ThetB - (di-1)*gamma+3*pi/2]; 
            CcoordPolPlots(di,:) = [a, ThetC - (di-1)*gamma]; 
            CcoordPolPlots(di+slots,:) = [a+dr, ThetC - (di-1)*gamma+pi/2];
            CcoordPolPlots(di+2*slots,:) = [a, ThetC - (di-1)*gamma+pi]; 
            CcoordPolPlots(di+3*slots,:) = [a+dr, ThetC - (di-1)*gamma+3*pi/2]; 
        end
%         if distribute
%             AcoordPol = [a, ThetA-6*gamma; a, ThetA-4*gamma;a, ThetA-2*gamma; a, ThetA; a, ThetA+2*gamma;a, ThetA+4*gamma;...
%                 a, ThetA-6*gamma+pi/2;a, ThetA-4*gamma+pi/2;a, ThetA-2*gamma+pi/2; a, ThetA+pi/2; a, ThetA+2*gamma+pi/2;a, ThetA+4*gamma+pi/2;...
%                 a, ThetA-6*gamma+pi; a, ThetA-4*gamma+pi;a, ThetA-2*gamma+pi; a, ThetA+pi; a, ThetA+2*gamma+pi;a, ThetA+4*gamma+pi;...
%                 a, ThetA-6*gamma+3*pi/2;a, ThetA-4*gamma+3*pi/2;a, ThetA-2*gamma+3*pi/2; a, ThetA+3*pi/2; a, ThetA+2*gamma+3*pi/2;a, ThetA+4*gamma+3*pi/2];
%             BcoordPol = [a, ThetB-6*gamma;a, ThetB-4*gamma;a, ThetB-2*gamma; a, ThetB; a, ThetB+2*gamma;a, ThetB+4*gamma;...
%                 a, ThetB-6*gamma+pi/2;a, ThetB-4*gamma+pi/2;a, ThetB-2*gamma+pi/2; a, ThetB+pi/2; a, ThetB+2*gamma+pi/2;a, ThetB+4*gamma+pi/2;...
%                 a, ThetB-6*gamma+pi;a, ThetB-4*gamma+pi;a, ThetB-2*gamma+pi; a, ThetB+pi; a, ThetB+2*gamma+pi;a, ThetB+4*gamma+pi;...
%                 a, ThetB-6*gamma+3*pi/2;a, ThetB-4*gamma+3*pi/2;a, ThetB-2*gamma+3*pi/2; a, ThetB+3*pi/2; a, ThetB+2*gamma+3*pi/2;a, ThetB+4*gamma+3*pi/2];
%             CcoordPol = [a, ThetC-6*gamma;a, ThetC-4*gamma;a, ThetC-2*gamma; a, ThetC; a, ThetC+2*gamma;a, ThetC+4*gamma;...
%                 a, ThetC-6*gamma+pi/2;a, ThetC-4*gamma+pi/2;a, ThetC-2*gamma+pi/2; a, ThetC+pi/2; a, ThetC+2*gamma+pi/2;a, ThetC+4*gamma+pi/2;...
%                 a, ThetC-6*gamma+pi;a, ThetC-4*gamma+pi;a, ThetC-2*gamma+pi; a, ThetC+pi; a, ThetC+2*gamma+pi;a, ThetC+4*gamma+pi;...
%                 a, ThetC-6*gamma+3*pi/2;a, ThetC-4*gamma+3*pi/2;a, ThetC-2*gamma+3*pi/2; a, ThetC+3*pi/2; a, ThetC+2*gamma+3*pi/2;a, ThetC+4*gamma+3*pi/2];
%         else
%             AcoordPol = [a, ThetA; a, ThetA+pi/2;a, ThetA+pi;a, ThetA+3*pi/2];
%             BcoordPol = [a, ThetB; a, ThetB+pi/2; a, ThetB+pi; a, ThetB+3*pi/2];
%             CcoordPol = [a, ThetC; a, ThetC+pi/2;a, ThetC+pi; a, ThetC+3*pi/2];
%         end
end

AcoordPol(find(AcoordPol(:,2)<0),2 ) = AcoordPol(find(AcoordPol(:,2)<0),2 )+2*pi;
BcoordPol(find(BcoordPol(:,2)<0),2) = BcoordPol(find(BcoordPol(:,2)<0), 2)+2*pi;
CcoordPol(find(CcoordPol(:,2)<0),2 ) = CcoordPol(find(CcoordPol(:,2)<0), 2)+2*pi;


AcoordPol(find(AcoordPol(:,2)>2*pi),2 ) = AcoordPol(find(AcoordPol(:,2)>2*pi),2 )-2*pi;
BcoordPol(find(BcoordPol(:,2)>2*pi),2) = BcoordPol(find(BcoordPol(:,2)>2*pi), 2)-2*pi;
CcoordPol(find(CcoordPol(:,2)>2*pi),2 ) = CcoordPol(find(CcoordPol(:,2)>2*pi), 2)-2*pi;


% Create and initialize objects to store wire coordinates in cartesian
% format
[n m] = size(AcoordPol);
AcoordCart = zeros(n,m);
BcoordCart = zeros(n,m);
CcoordCart = zeros(n,m);

AcoordCartPlots = zeros(n,m);
BcoordCartPlots = zeros(n,m);
CcoordCartPlots = zeros(n,m);

%Convert polar wire coordinates to cartesian
[AcoordCart(:,1), AcoordCart(:,2)] = pol2cart(AcoordPol(:,2), AcoordPol(:,1)) ;
[BcoordCart(:,1), BcoordCart(:,2)] = pol2cart(BcoordPol(:,2), BcoordPol(:,1));
[CcoordCart(:,1), CcoordCart(:,2)] = pol2cart(CcoordPol(:,2), CcoordPol(:,1));

[AcoordCartPlots(:,1), AcoordCartPlots(:,2)] = pol2cart(AcoordPolPlots(:,2), AcoordPolPlots(:,1)) ;
[BcoordCartPlots(:,1), BcoordCartPlots(:,2)] = pol2cart(BcoordPolPlots(:,2), BcoordPolPlots(:,1));
[CcoordCartPlots(:,1), CcoordCartPlots(:,2)] = pol2cart(CcoordPolPlots(:,2), CcoordPolPlots(:,1));
%###################################################

fig = handles.figure1; % get figure handle

%Create coordinate visualization plane to visualize flux slope field
del = 0.2*a; % increment between flux calculation points in the slope field plane
% x = [-1.5*a:del:1.5*a]; %Create x and y vectors for point matrix to calculate flux slope field
% y = [-1.5*a:del:1.5*a];
x = [-1.75*a:del:1.75*a]; %Create x and y vectors for point matrix to calculate flux slope field
y = [-1.75*a:del:1.75*a];
Brot = zeros(length(t), BarNum); % Make variable to store calculations of the flux density at (x=0, y=), normal to each rotor bar pair
Phirotxtot = zeros(1,length(t)-1); %make variable to store the total flux through the rotor in the x direction
Phirotytot = zeros(1,length(t)-1); %make variable to store the total flux through the rotor in the x direction


% VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO  VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO 
if RecVideo
    VideoFilename = get(handles.edit25, 'String');
writerObj = VideoWriter([VideoFilename '.avi']); % If recording a movie, make movie writer object
writerObj.FrameRate = 10;
open(writerObj); % open movie writer object
end
% VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO  VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO 


FT = zeros(1,length(t));
% PersistData = zeros(length(t), 2);
PersistData = [];
for ti = 1:length(t) % For each point in time, calculate flux at each point in the visualization plane
    StatScale = str2num(get(handles.edit24, 'String')); %read in the scale factor for the stator field vector
    persist = get(handles.checkbox7, 'Value');
    if(running == 0)
        break;
    end
    Flux = zeros(length(y), length(x),2); %Create empty flux matrix
    if(mod(ti,10) == 0) % Dump a time increment indicator to the command line output every 10 time increments
        disp(num2str(ti))
    end
    
    dbthet = wrot*t(ti); %Calculate the angle increment that the rotor rotates with each time increment
    
    for i=1:BarNum    % For each rotor bar pair, calculate bar coordinates based on current time, initial position, and angular speed
        [BarCoordCart(1,1), BarCoordCart(1,2)] = pol2cart(BarCoord(1,2,i)+dbthet, BarCoord(1,1,i)); %First bar of the pair
        [BarCoordCart(2,1), BarCoordCart(2,2)]  = pol2cart(BarCoord(2,2,i)+dbthet, BarCoord(2,1,i)); %second bar of the pair
        [Brot(ti,i) thet]= Phinorm(0, 0, AcoordCart, BcoordCart, CcoordCart, BarCoordCart, Ia(ti), Ib(ti), Ic(ti), wr, mu, slots); % calculate the flux density component normal to the line formed by the pair of rotor bars
        if ti>1 %If not the first time point, evaluate differentials
            dphi(ti-1, i) = (Brot(ti,i) - Brot(ti-1,i))/dt; %Change in flux between time points, divided by time increment. This is in phase with the rotor bar current, and in phase with the rotor bar field
            Phirotx(ti-1, i) = dphi(ti-1, i)*cos(thet); %break flux change into x and y components to superimpose flux from different rotor bar pairs
            Phiroty(ti-1, i) = dphi(ti-1, i)*sin(thet);
        end
    end
    
    if ti>1 %if not the first time point, sum flux contributions from all rotor bars in x and y directions. This is proportional to rotor field.
        Phirotxtot(ti-1) = sum(Phirotx(ti-1,:));
        Phirotytot(ti-1) = sum(Phiroty(ti-1,:));
    end
    %     if ti == 1
    for iag = 1:length(thetAg) %Find flux density in the airgap
        IenclA = 0;
        IenclB = 0;
        IenclC = 0;
        if polnum == 4
            start = thetAg(iag);
            stop = thetAg(iag)+pi/2;
        else
            start = thetAg(iag);
            stop = thetAg(iag)+pi;
        end
        if stop>2*pi
            stop = stop - 2*pi;
        end
        for i = 1:slots
            if polnum ==4
                if stop<start
                    if (AcoordPol(i,2) <= start && AcoordPol(i,2) < stop) || (AcoordPol(i,2) >= start)
                        IenclA = IenclA+Ia(ti);
                    end
                    if (BcoordPol(i,2) <= start && BcoordPol(i,2) < stop) || (BcoordPol(i,2) >= start)
                        IenclB = IenclB+Ib(ti);
                    end
                    if (CcoordPol(i,2) <= start && CcoordPol(i,2) < stop) || (CcoordPol(i,2) >= start)
                        IenclC = IenclC+Ic(ti);
                    end
                    
                    if (AcoordPol(i+2*slots,2) <= start && AcoordPol(i+2*slots,2) < stop) || (AcoordPol(i+2*slots,2) >= start)
                        IenclA = IenclA+Ia(ti);
                    end
                    if (BcoordPol(i+2*slots,2) <= start && BcoordPol(i+2*slots,2) < stop) || (BcoordPol(i+2*slots,2) >= start)
                        IenclB = IenclB+Ib(ti);
                    end
                    if (CcoordPol(i+2*slots,2) <= start && CcoordPol(i+2*slots,2) < stop) || (CcoordPol(i+2*slots,2) >= start)
                        IenclC = IenclC+Ic(ti);
                    end
                else
                    if AcoordPol(i,2)<stop && AcoordPol(i,2)>=start
                        IenclA = IenclA+Ia(ti);
                    end
                    if BcoordPol(i,2) >= start && BcoordPol(i,2) < stop
                        IenclB = IenclB+Ib(ti);
                    end
                    if CcoordPol(i,2)>= start && CcoordPol(i,2) < stop
                        IenclC = IenclC+Ic(ti);
                    end
                    
                    
                    if AcoordPol(i+2*slots,2)<stop && AcoordPol(i+2*slots,2)>=start
                        IenclA = IenclA+Ia(ti);
                    end
                    if BcoordPol(i+2*slots,2) >= start && BcoordPol(i+2*slots,2) < stop
                        IenclB = IenclB+Ib(ti);
                    end
                    if CcoordPol(i+2*slots,2)>= start && CcoordPol(i+2*slots,2) < stop
                        IenclC = IenclC+Ic(ti);
                    end
                end
            else
                if stop<start
                    if (AcoordPol(i,2) <= start && AcoordPol(i,2) < stop) || (AcoordPol(i,2) >= start)
                        IenclA = IenclA+Ia(ti);
                    end
                    if (BcoordPol(i,2) <= start && BcoordPol(i,2) < stop) || (BcoordPol(i,2) >= start)
                        IenclB = IenclB+Ib(ti);
                    end
                    if (CcoordPol(i,2) <= start && CcoordPol(i,2) < stop) || (CcoordPol(i,2) >= start)
                        IenclC = IenclC+Ic(ti);
                    end
                else
                    if AcoordPol(i,2)<stop && AcoordPol(i,2)>=start
                        IenclA = IenclA+Ia(ti);
                    end
                    if BcoordPol(i,2) >= start && BcoordPol(i,2) < stop
                        IenclB = IenclB+Ib(ti);
                    end
                    if CcoordPol(i,2)>= start && CcoordPol(i,2) < stop
                        IenclC = IenclC+Ic(ti);
                    end
                end
            end
        end
        for i = slots+1:2*slots
            if polnum ==4
                if stop<start
                    if (AcoordPol(i,2) <= start && AcoordPol(i,2) < stop) || (AcoordPol(i,2) >= start)
                        IenclA = IenclA-Ia(ti);
                    end
                    if (BcoordPol(i,2) <= start && BcoordPol(i,2) < stop) || (BcoordPol(i,2) >= start)
                        IenclB = IenclB-Ib(ti);
                    end
                    if (CcoordPol(i,2) <= start && CcoordPol(i,2) < stop) || (CcoordPol(i,2) >= start)
                        IenclC = IenclC-Ic(ti);
                    end
                    
                    if (AcoordPol(i+2*slots,2) <= start && AcoordPol(i+2*slots,2) < stop) || (AcoordPol(i+2*slots,2) >= start)
                        IenclA = IenclA-Ia(ti);
                    end
                    if (BcoordPol(i+2*slots,2) <= start && BcoordPol(i+2*slots,2) < stop) || (BcoordPol(i+2*slots,2) >= start)
                        IenclB = IenclB-Ib(ti);
                    end
                    if (CcoordPol(i+2*slots,2) <= start && CcoordPol(i+2*slots,2) < stop) || (CcoordPol(i+2*slots,2) >= start)
                        IenclC = IenclC-Ic(ti);
                    end
                else
                    if AcoordPol(i,2) >= start && AcoordPol(i,2) < stop
                        IenclA = IenclA-Ia(ti);
                    end
                    if BcoordPol(i,2) >= start && BcoordPol(i,2) < stop
                        IenclB = IenclB-Ib(ti);
                    end
                    if CcoordPol(i,2) >= start && CcoordPol(i,2) < stop
                        IenclC = IenclC-Ic(ti);
                    end
                    
                    if AcoordPol(i+2*slots,2) >= start && AcoordPol(i+2*slots,2) < stop
                        IenclA = IenclA-Ia(ti);
                    end
                    if BcoordPol(i+2*slots,2) >= start && BcoordPol(i+2*slots,2) < stop
                        IenclB = IenclB-Ib(ti);
                    end
                    if CcoordPol(i+2*slots,2) >= start && CcoordPol(i+2*slots,2) < stop
                        IenclC = IenclC-Ic(ti);
                    end
                end
            else
                if stop<start
                    if (AcoordPol(i,2) <= start && AcoordPol(i,2) < stop) || (AcoordPol(i,2) >= start)
                        IenclA = IenclA-Ia(ti);
                    end
                    if (BcoordPol(i,2) <= start && BcoordPol(i,2) < stop) || (BcoordPol(i,2) >= start)
                        IenclB = IenclB-Ib(ti);
                    end
                    if (CcoordPol(i,2) <= start && CcoordPol(i,2) < stop) || (CcoordPol(i,2) >= start)
                        IenclC = IenclC-Ic(ti);
                    end
                else
                    if AcoordPol(i,2) >= start && AcoordPol(i,2) < stop
                        IenclA = IenclA-Ia(ti);
                    end
                    if BcoordPol(i,2) >= start && BcoordPol(i,2) < stop
                        IenclB = IenclB-Ib(ti);
                    end
                    if CcoordPol(i,2) >= start && CcoordPol(i,2) < stop
                        IenclC = IenclC-Ic(ti);
                    end
                end
            end
            mmfA(iag) = IenclA/2;
            mmfB(iag) = IenclB/2;
            mmfC(iag) = IenclC/2;
            mmf(iag) = mmfA(iag) + mmfB(iag) + mmfC(iag);
            %     FluxAg(iag,:) = getFlux(xag(i), yag(i), Ia(ti),AcoordCart, Ib(ti),BcoordCart, Ic(ti),CcoordCart, wr, mu, slots); %Calculate the stator flux density at the point x(i), y(k)
            %     [FluxAgCompAngle FluxAgCompMag] = cart2pol(FluxAg(iag, 1), FluxAg(iag, 2));
            %     FluxAgRadial(iag) = FluxAgCompMag*(cos(FluxAgCompAngle-thetAg(iag)));
            %     FluxAgRadial(iag) = FluxAgCompMag;
        end
        end
    
    if PlotFieldMap ==1 %calculate stator flux density over many grid points (field map) around the stator
        for i=1:length(x) % loop through rows
            for k=1:length(y) % loop through columns
                Flux(k,i,:) = getFlux(x(i), y(k), Ia(ti),AcoordCart, Ib(ti),BcoordCart, Ic(ti),CcoordCart, wr, mu, slots); %Calculate the stator flux density at the point x(i), y(k)
                FluxMag(k,i) = sqrt(Flux(k,i,1)^2 + Flux(k,i,2)^2); %Magnitude of flux
            end
        end
        FluxTmp = getFlux(0, 0, Ia(ti),AcoordCart, Ib(ti),BcoordCart, Ic(ti),CcoordCart, wr, mu, slots); %Calculate flux at stator center
        FT(ti) = sqrt(FluxTmp(1)^2 + FluxTmp(2)^2); %Calculate flux density magnitude for graph vs time
        
    else % Plotting a single arrow at the stator center to represent stator field
        i = 1; %set single values for calculating stator flux density at the origin only
        k = 1;
        x = 0;
        y = 0;
        [n m] = size(AcoordPol); % Get the size of the wire location vector
        for l = 1:n % loop through each wire location
            Flux(k,i,:) = getFlux(x(i), y(k), Ia(ti),AcoordCart, Ib(ti),BcoordCart, Ic(ti),CcoordCart, wr,mu, slots);  %Get flux density at stator center
            FluxMag(k,i) = sqrt(Flux(k,i,1)^2 + Flux(k,i,2)^2); %Magnitude of flux
        end
        FT(ti) = FluxMag(k,i); %Stator Center flux density magnitude
    end
    
     axes(handles.axes1); %Select the main axes on the left of the window   
    if pnum ==3 %Draw only active windings, '+' indicates current out of the screen and 'x' indicates current going into the screen
        if polnum == 2
            h = plot3(AcoordCartPlots(1:slots,1), AcoordCartPlots(1:slots,2), 1e-3*ones(slots,1), 'bx',... % Plot the wire markers on the left
                BcoordCartPlots(1:slots,1), BcoordCartPlots(1:slots,2), 1e-3*ones(slots,1), 'rx',...
                CcoordCartPlots(1:slots,1), CcoordCartPlots(1:slots,2), 1e-3*ones(slots,1), 'gx',...
                AcoordCartPlots(slots+1:end,1), AcoordCartPlots(slots+1:end,2), 1e-3*ones(slots,1), 'b+',...
                BcoordCartPlots(slots+1:end,1), BcoordCartPlots(slots+1:end,2), 1e-3*ones(slots,1), 'r+',...
                CcoordCartPlots(slots+1:end,1), CcoordCartPlots(slots+1:end,2), 1e-3*ones(slots,1), 'g+');
        elseif polnum==4
            h = plot3(AcoordCartPlots(1:slots,1), AcoordCartPlots(1:slots,2), 1e-3*ones(slots,1), 'bx',... % Plot the wire markers on the left
                BcoordCartPlots(1:slots,1), BcoordCartPlots(1:slots,2), 1e-3*ones(slots,1), 'rx',...
                CcoordCartPlots(1:slots,1), CcoordCartPlots(1:slots,2), 1e-3*ones(slots,1), 'gx',...
                AcoordCartPlots(slots+1:2*slots,1), AcoordCartPlots(slots+1:2*slots,2), 1e-3*ones(slots,1), 'b+',...
                BcoordCartPlots(slots+1:2*slots,1), BcoordCartPlots(slots+1:2*slots,2), 1e-3*ones(slots,1), 'r+',...
                CcoordCartPlots(slots+1:2*slots,1), CcoordCartPlots(slots+1:2*slots,2), 1e-3*ones(slots,1), 'g+',...
                AcoordCartPlots(2*slots+1:3*slots,1), AcoordCartPlots(2*slots+1:3*slots,2), 1e-3*ones(slots,1), 'bx',...
                BcoordCartPlots(2*slots+1:3*slots,1), BcoordCartPlots(2*slots+1:3*slots,2), 1e-3*ones(slots,1), 'rx',...
                CcoordCartPlots(2*slots+1:3*slots,1), CcoordCartPlots(2*slots+1:3*slots,2), 1e-3*ones(slots,1), 'gx',...
                AcoordCartPlots(3*slots+1:4*slots,1), AcoordCartPlots(3*slots+1:4*slots,2), 1e-3*ones(slots,1), 'b+',...
                BcoordCartPlots(3*slots+1:4*slots,1), BcoordCartPlots(3*slots+1:4*slots,2), 1e-3*ones(slots,1), 'r+',...
                CcoordCartPlots(3*slots+1:4*slots,1), CcoordCartPlots(3*slots+1:4*slots,2), 1e-3*ones(slots,1), 'g+');
        end
    elseif pnum==2
        if polnum == 2
            h = plot3(AcoordCartPlots(1:slots,1), AcoordCartPlots(1:slots,2), 1e-3*ones(1,slots), 'bx',... % Plot the wire markers on the left
                BcoordCartPlots(1:slots,1), BcoordCartPlots(1:slots,2), 1e-3*ones(1,slots), 'rx',...
                AcoordCartPlots(slots+1:2*slots,1), AcoordCartPlots(slots+1:2*slots,2), 1e-3*ones(1,slots), 'b+',...
                BcoordCartPlots(slots+1:2*slots,1), BcoordCartPlots(slots+1:2*slots,2), 1e-3*ones(1,slots), 'r+');
        elseif polnum==4
            h = plot3(AcoordCartPlots(1:slots,1), AcoordCartPlots(1:slots,2), 1e-3*ones(1,slots), 'bx',... % Plot the wire markers on the left
                BcoordCartPlots(1:slots,1), BcoordCartPlots(1:slots,2), 1e-3*ones(1,slots), 'rx',...
                AcoordCartPlots(slots+1:2*slots,1), AcoordCartPlots(slots+1:2*slots,2), 1e-3*ones(1,slots), 'b+',...
                BcoordCartPlots(slots+1:2*slots,1), BcoordCartPlots(slots+1:2*slots,2), 1e-3*ones(1,slots), 'r+',...
                AcoordCartPlots(2*slots+1:3*slots,1), AcoordCartPlots(2*slots+1:3*slots,2), 1e-3*ones(1,slots), 'bx',...
                BcoordCartPlots(2*slots+1:3*slots,1), BcoordCartPlots(2*slots+1:3*slots,2), 1e-3*ones(1,slots), 'rx',...
                AcoordCartPlots(3*slots+1:end,1), AcoordCartPlots(3*slots+1:end,2), 1e-3*ones(1,slots), 'b+',...
                BcoordCartPlots(3*slots+1:end,1), BcoordCartPlots(3*slots+1:end,2), 1e-3*ones(1,slots), 'r+');
        end
    else
        if polnum == 2
            h = plot3(AcoordCartPlots(1:slots,1), AcoordCartPlots(1:slots,2), 1e-3*ones(slots,1), 'bx',... % Plot the wire markers on the left
                AcoordCartPlots(slots+1:2*slots,1), AcoordCartPlots(slots+1:2*slots,2), 1e-3*ones(slots,1), 'b+');
        elseif polnum==4
            h = plot3(AcoordCartPlots(1:slots,1), AcoordCartPlots(1:slots,2), 1e-3*ones(1,slots), 'bx',... % Plot the wire markers on the left
                AcoordCartPlots((slots+1):2*slots,1), AcoordCartPlots((slots+1):2*slots,2), 1e-3*ones(1,slots), 'b+',...
                AcoordCartPlots((2*slots+1):(3*slots),1), AcoordCartPlots((2*slots+1):(3*slots),2), 1e-3*ones(1,slots), 'bx',... % Plot the wire markers on the left
                AcoordCartPlots((3*slots+1):(4*slots),1), AcoordCartPlots((3*slots+1):(4*slots),2), 1e-3*ones(1,slots), 'b+');
        end
    end
    
    set(h, 'markersize',18 ); %set slope field plot marker size
    set(h, 'linewidth', 3);%set slope field plot line width
    hold on
    if get(handles.checkbox6, 'value') %if checkbox selected to plot stator circle, plot it
         h = plot3(CircleCart(:,1), CircleCart(:,2), -1e-3*ones(1,length(thetAg)),'c', 'linewidth', 3);
    end
    
    if get(handles.checkbox3, 'value')
        for i=1:BarNum %loop through and plot rotor bar locations on slope field
            [BarCoordCart(1,1), BarCoordCart(1,2)] = pol2cart(BarCoord(1,2,i)+dbthet, BarCoord(1,1,i));
            [BarCoordCart(2,1), BarCoordCart(2,2)]  = pol2cart(BarCoord(2,2,i)+dbthet, BarCoord(2,1,i));
            h(i) = plot3(BarCoordCart(:,1), BarCoordCart(:,2), [1e-3 1e-3], 'o');
        end
    set(h, 'markersize', 22);
    set(h, 'linewidth', 3);
    end
    
    if get(handles.checkbox1, 'value') %If plotting slope field
        FluxNorm(:,:,1) = 0.8*Flux(:,:,1)./sqrt(Flux(:,:,1).^2 + Flux(:,:,2).^2);
        FluxNorm(:,:,2) = 0.8*Flux(:,:,2)./sqrt(Flux(:,:,1).^2 + Flux(:,:,2).^2);
        if pnum==1 % if only 1 phase, weight the quiver by the phase A current
            hs = quiver(x,y,FluxNorm(:,:,1), FluxNorm(:,:,2), abs(Ia(ti))); %plot quiver
        else
            hs = quiver(x,y,FluxNorm(:,:,1), FluxNorm(:,:,2));  % Draw flux vector field
            set(hs, 'AutoScale', 0);
        end
        set(hs,'color', [0.6 0.5 0.7]);
        set(gca, 'xlim', [-1.75*a 1.75*a]);
        set(gca, 'ylim', [-1.75*a 1.75*a]);
    else
        if pnum==1 % if only 1 phase, weight the quiver by the phase A current
            hs = quiver(x,y,Flux(1,1,1), Flux(1,1,2), abs(Ia(ti))); %plot quiver
        else
            PersistData = [PersistData; StatScale*Flux(1,1,1), StatScale*Flux(1,1,2)];
            if persist
                plot(PersistData(:,1), PersistData(:,2), 'linewidth', 2);
            end
            hs = quiver(x,y,StatScale*Flux(1,1,1), StatScale*Flux(1,1,2), 0,'linewidth', 3);  % Draw flux vector field
        end
        set(hs,'color', [0.6 0.5 0.7]);
        set(gca, 'xlim', [-1.25*a 1.25*a]);
        set(gca, 'ylim', [-1.25*a 1.25*a]);
    end
    
    rfsf = str2num(get(handles.edit23, 'String'));
    if get(handles.checkbox4, 'value')
        if ti>1+PFdisc %if past the first time point, plot the rotor flux density as a single quiver point
            hr = quiver(0,0,rfsf*10*slip*Phirotxtot(ti-1-PFdisc), rfsf*10*slip*Phirotytot(ti-1-PFdisc), 'linewidth', 3);  % Draw vector representing rotor field
            set(hr,'color', [0.7 0.5 0.2]);
        end
    end
    
    axis('square')
    title(['Stator cross section magnetic flux density, ' num2str(polnum) ' poles, ' num2str(pnum) ' phases, t= ' num2str(t(ti)/T) ' * T ']);
    view(2)
    hold off
    
    set(gca, 'fontsize', 10);
    switch pnum %Draw legend
        case 1
            legend({'Phase A'});
        case 2
            legend({'Phase A', 'Phase B'});
        case 3
            legend({'Phase A', 'Phase B', 'Phase C'});
    end
    %     legend([num2str(polnum) ' poles, ' num2str(pnum) ' Phases']);
    
    tp = t./T; %Calculate time prime, which is time normalized by the electrical period.
    
    axes(handles.axes2); %Make current axes the top right axes
    plot(tp,Ia, tp, Ib, 'r',tp, Ic,'g', [tp(ti), tp(ti)], [-1, 1], 'linewidth', 3); %plot the current in each winding phase, and a vertical line corresponding to this moment in time (time loop)
    title('Phase currents');
    %     xlabel('time (s)');
    ylabel('Winding current (A)');
    grid on
    set(gca, 'fontsize', 8);
    legend('A phase', 'B phase', 'C phase');
    set(gca,'xticklabel',[]);
    
    
    axes(handles.axes3);  %Make current axes the right side, second row from top axes
    h  = plot(tp(1:ti),FT(1:ti)*1e3, 'linewidth' ,3); %plot the magnitude of the stator flux density at the center of the rotor
    % Magphi  = sqrt(Phirotxtot.^2 + Phirotytot.^2);
    %     plot(tp(1:end-1),Magphi, 'linewidth' ,3); %plot the current in each winding phase, and a vertical line corresponding to this moment in time (time loop)
    title('Stator center magnetic flux density magnitude');
    xlabel('time (Electrical Periods)');
    ylabel('B (Wb/m^2)');
    grid on
    set(gca, 'fontsize', 8);
%     set(gca,'xticklabel',[]);
    set(gca, 'xlim', [0 2]);
    handles.axes3.YAxis.TickLabelFormat = '%.3f';
    
    %     axes(handles.axes5);  %Make current axes the right side, third row from top axes
    %     h1 = plot(tp(1:ti),Brot(1:ti,:)); %plot the stator flux passing through the rotor
    %     title('Stator Flux passing through cross section of each rotor bar pair, (\Phi) per length');
    %     %     xlabel('time (s)');
    %     ylabel('Flux/m (Wb/m)');
    %     grid on
    %     set(gca, 'fontsize', 8);
    %     set(h1, 'linewidth', 3);
    %     set(gca, 'xlim', [0 2]);
    %     set(gca,'xticklabel',[]);
    
    axes(handles.axes5);  %Make current axes the right side, third row from top axes
    %     h1 = plot(thetAg,FluxAgRadial); %plot the stator flux passing through the rotor
    h1 = plot(thetAg*180/pi,mmfA,':b',thetAg*180/pi,mmfB,':r',thetAg*180/pi,mmfC,':g',thetAg*180/pi,mmf, 'k'); %plot the stator flux passing through the rotor
    title('Air-gap magnetomotive force');
        xlabel('Spatial Angle (degrees) in the air-gap');
    ylabel('Magnetomotive Force (A*turns)');
    grid on
    set(gca, 'fontsize', 8);
    set(h1, 'linewidth', 3);
    set(gca, 'ylim', [-pnum*slots/2 pnum*slots/2]);
        set(gca, 'xlim', [0 360]);
    %     set(gca,'xticklabel',[]);
    
    
    %     axes(handles.axes4);%Make current axes the right side,bottom axes
    %     if ti>1 % if time past the first time point
    %         for i=1:BarNum %loop through each rotor bar pair and calculate the differential flux through the pair up to the current time point
    %             plttmp(1:ti-1,i) = diff(Brot(1:ti,i));
    %         end
    %         h1 = plot(tp(1:ti-1),plttmp); %plot the the differential flux through the rotor
    %     end
    %     %     h1 = plot(tp(1:ti-1),10*Phirotxtot,tp(1:ti-1),10*Phirotytot); %plot the current in each winding phase, and a vertical line corresponding to this moment in time (time loop)
    %     title('Stator d\Phi/dt normal to each rotor bar pair per length \propto Pair current \propto Rotor Field');
    %     xlabel('time (Electrical Periods)');
    %     ylabel('Rotor d\Phi/dt /m');
    %     grid on
    %     set(gca, 'fontsize', 8);
    %     set(h1, 'linewidth', 3);
    %     set(gca, 'xlim',[tp(1) tp(end)]);
    %     end
    %     set(h2, 'linewidth', 3);
    %     axes(ax(2));
    %     set(gca, 'fontsize', 15);
    
    %     axes(handles.axes4);
    %     [ax, h1, h2] = plotyy(tp,arot*Btest,tp(1:end-1),diff(arot*Btest)); %plot the current in each winding phase, and a vertical line corresponding to this moment in time (time loop)
    %     title('Rotor Flux (\Phi) and d\Phi/dt per depth');
    %     xlabel('time (s)');
    %     ylabel('Rotor Flux/m (Wb/m)');
    %     grid on
    %     set(gca, 'fontsize', 15);
    %     set(h1, 'linewidth', 3);
    %     set(h2, 'linewidth', 3);
    %     axes(ax(2));
    %     ylabel('Rotor d\Phi/dt');
    %     set(gca, 'fontsize', 15);
    drawnow %plot
    
    % VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO  VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO
    if RecVideo
            F = getframe(gcf); %If recording a movie, grab screenshot
            writeVideo(writerObj,F); %Write frame to file
    end
            % VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO  VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO VIDEO 
end

running = false;
set(handles.pushbutton1, 'Enable', 'on');
set(handles.pushbutton1, 'Fontsize', 16);
set(handles.pushbutton1, 'String', 'Simulate');
set(handles.pushbutton1, 'BackgroundColor', [0.94 0.94 0.94]);


set(handles.pushbutton2, 'Enable', 'off');
set(handles.pushbutton2, 'String', 'Stop Sim');
set(handles.pushbutton2, 'BackgroundColor', [0.94 0.94 0.94]);
if RecVideo
% close(writerObj); %Close movie object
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



function edit8_Callback(hObject, eventdata, handles)
% hObject    handle to edit8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit8 as text
%        str2double(get(hObject,'String')) returns contents of edit8 as a double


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



function edit14_Callback(hObject, eventdata, handles)
% hObject    handle to edit14 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit14 as text
%        str2double(get(hObject,'String')) returns contents of edit14 as a double


% --- Executes during object creation, after setting all properties.
function edit14_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit14 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit15_Callback(hObject, eventdata, handles)
% hObject    handle to edit15 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit15 as text
%        str2double(get(hObject,'String')) returns contents of edit15 as a double


% --- Executes during object creation, after setting all properties.
function edit15_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit15 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit16_Callback(hObject, eventdata, handles)
% hObject    handle to edit16 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit16 as text
%        str2double(get(hObject,'String')) returns contents of edit16 as a double


% --- Executes during object creation, after setting all properties.
function edit16_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit16 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit17_Callback(hObject, eventdata, handles)
% hObject    handle to edit17 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit17 as text
%        str2double(get(hObject,'String')) returns contents of edit17 as a double


% --- Executes during object creation, after setting all properties.
function edit17_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit17 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit18_Callback(hObject, eventdata, handles)
% hObject    handle to edit18 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit18 as text
%        str2double(get(hObject,'String')) returns contents of edit18 as a double


% --- Executes during object creation, after setting all properties.
function edit18_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit18 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit19_Callback(hObject, eventdata, handles)
% hObject    handle to edit19 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit19 as text
%        str2double(get(hObject,'String')) returns contents of edit19 as a double


% --- Executes during object creation, after setting all properties.
function edit19_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit19 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit20_Callback(hObject, eventdata, handles)
% hObject    handle to edit20 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit20 as text
%        str2double(get(hObject,'String')) returns contents of edit20 as a double


% --- Executes during object creation, after setting all properties.
function edit20_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit20 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit21_Callback(hObject, eventdata, handles)
% hObject    handle to edit21 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit21 as text
%        str2double(get(hObject,'String')) returns contents of edit21 as a double


% --- Executes during object creation, after setting all properties.
function edit21_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit21 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit22_Callback(hObject, eventdata, handles)
% hObject    handle to edit22 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit22 as text
%        str2double(get(hObject,'String')) returns contents of edit22 as a double


% --- Executes during object creation, after setting all properties.
function edit22_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit22 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit23_Callback(hObject, eventdata, handles)
% hObject    handle to edit23 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit23 as text
%        str2double(get(hObject,'String')) returns contents of edit23 as a double


% --- Executes during object creation, after setting all properties.
function edit23_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit23 (see GCBO)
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

% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global running;
running = false;
set(handles.pushbutton1, 'Enable', 'on');
set(handles.pushbutton1, 'Fontsize', 16);
set(handles.pushbutton1, 'String', 'Simulate');
set(handles.pushbutton1, 'BackgroundColor', [0.94 0.94 0.94]);


set(handles.pushbutton2, 'Enable', 'off');
set(handles.pushbutton2, 'String', 'Stop Sim');
set(handles.pushbutton2, 'BackgroundColor', [0.94 0.94 0.94]);


% --- Executes on button press in checkbox2.
function checkbox2_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox2


% --- Executes on button press in checkbox3.
function checkbox3_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox3


% --- Executes on button press in checkbox4.
function checkbox4_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox4


% --- Executes on button press in checkbox5.
function checkbox5_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox5


% --- Executes on button press in checkbox6.
function checkbox6_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox6



function edit24_Callback(hObject, eventdata, handles)
% hObject    handle to edit24 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit24 as text
%        str2double(get(hObject,'String')) returns contents of edit24 as a double


% --- Executes during object creation, after setting all properties.
function edit24_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit24 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in checkbox7.
function checkbox7_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox7


% --- Executes on button press in checkbox8.
function checkbox8_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox8



function edit25_Callback(hObject, eventdata, handles)
% hObject    handle to edit25 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit25 as text
%        str2double(get(hObject,'String')) returns contents of edit25 as a double


% --- Executes during object creation, after setting all properties.
function edit25_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit25 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
