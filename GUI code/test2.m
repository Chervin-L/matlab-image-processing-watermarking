function varargout = test2(varargin)
% TEST2 MATLAB code for test2.fig
%      TEST2, by itself, creates a new TEST2 or raises the existing
%      singleton*.
%
%      H = TEST2 returns the handle to a new TEST2 or the handle to
%      the existing singleton*.
%
%      TEST2('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in TEST2.M with the given input arguments.
%
%      TEST2('Property','Value',...) creates a new TEST2 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before test2_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to test2_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help test2

% Last Modified by GUIDE v2.5 26-Dec-2024 00:35:06

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @test2_OpeningFcn, ...
                   'gui_OutputFcn',  @test2_OutputFcn, ...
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


% --- Executes just before test2 is made visible.
function test2_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to test2 (see VARARGIN)

% Choose default command line output for test2
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes test2 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = test2_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in load.
function load_Callback(hObject, eventdata, handles)
[file path]=uigetfile({'*.jpg';'*.bmp';'*.jpeg';'*.png'}, '打开文件');
image=[path file];
handles.file=image;
if (file==0)
    warndlg('请选择一张图片...') ;
end
[fpath, fname, fext]=fileparts(file);
validex=({'.bmp','.jpg','.jpeg','.png'});
found=0;
for (x=1:length(validex))
   if (strcmpi(fext,validex{x}))
       found=1;
handles.img=imread(image);
handles.i=imread(image);       
h = waitbar(0,'等待...');
steps = 100;

for step = 1:steps
    waitbar(step / steps)
end
close(h) 
axes(handles.g1); 
cla; 
imshow(handles.img);
axes(handles.g2); 
cla; 
imshow(handles.img);
guidata(hObject,handles);
break; 
end
end
if (found==0)
     errordlg('文件扩展名不正确，请从可用扩展名[.jpg、.jpeg、.bmp、.png]中选择文件','Image Format Error');
end


% --- Executes on button press in save.
function save_Callback(hObject, eventdata, handles)

[file path]= uiputfile('*.jpg','Save Image as');
save=[path file]; imwrite(handles.img,save,'jpg');


% --- Executes on button press in exit.
function exit_Callback(hObject, eventdata, handles)

close all;


% --- Executes on button press in reset.
function reset_Callback(hObject, eventdata, handles)

handles.img=handles.i;
axes(handles.g2); 
cla; 
imshow(handles.img);
guidata(hObject,handles);


% --- Executes on button press in n1.
function n1_Callback(hObject, eventdata, handles)
h = waitbar(0,'等待...');
steps = 200;
for step = 1:steps
    waitbar(step / steps)
end
close(h) 
handles.img = imnoise(handles.img,'poisson');
    axes(handles.g2); cla; imshow(handles.img);
guidata(hObject,handles);


% --- Executes on button press in n2.
function n2_Callback(hObject, eventdata, handles)

handles.img = imnoise(handles.img,'salt & pepper',0.02);
axes(handles.g2); cla; imshow(handles.img);
guidata(hObject,handles);


% --- Executes on button press in n3.
function n3_Callback(hObject, eventdata, handles)

handles.img = imnoise(handles.img,'gaussian',0,0.01);
axes(handles.g2); cla; imshow(handles.img);
guidata(hObject,handles);


% --- Executes on button press in f1.均值滤波
function f1_Callback(hObject, eventdata, handles)

h=fspecial('average');
handles.img=imfilter(handles.img,h,'replicate');
axes(handles.g2); cla; imshow(handles.img)
guidata(hObject,handles);


% --- Executes on button press in f2.中值滤波
function f2_Callback(hObject, eventdata, handles)

r=medfilt2(handles.img(:,:,1));
g=medfilt2(handles.img(:,:,2));
b=medfilt2(handles.img(:,:,3)); 
handles.img=cat(3,r,g,b);
axes(handles.g2); cla; imshow(handles.img);
guidata(hObject,handles);


% --- Executes on button press in c1.
function c1_Callback(hObject, eventdata, handles)
sh2=graythresh(handles.img);
handles.img=im2bw(handles.img,sh2);
axes(handles.g2); cla; imshow(handles.img);
guidata(hObject,handles);


% --- Executes on button press in c2.迭代滤值
function c2_Callback(hObject, eventdata, handles)
handles.img=rgb2gray(handles.img);
thres = 0.5*(   double(min(handles.img(:))) + double(max(handles.img(:)))  );  

done = false;   % 预设逻辑值
while ~done    % ~ 为计算逻辑NOT，即while ture
    g = handles.img >=thres; 
    Tnext = 0.5 * (   mean(handles.img(g)) + mean(handles.img(~g))  ); 
    done = abs(thres - Tnext)<0.5;  
    thres = Tnext;
end
Ibw = imbinarize(handles.img,thres/255); 
handles.img=Ibw;
axes(handles.g2); cla; imshow(handles.img);
guidata(hObject,handles);

% --- Executes on button press in c3.多阈值
function c3_Callback(hObject, eventdata, handles)
I1=handles.img;
I1=rgb2gray(I1);
I2=I1;%第二个阈值用
I3=I2;%两个阈值分为三段，循环中执行用
I1=double(I1);
[m,n]=size(I1);

Th=161;%初始阈值
count=zeros(256,1);%返回一个256*1的矩阵
pcount=zeros(256,1);
for i=1:m
    for j=1:n
        pixel=I1(i,j);
        count(pixel+1)=count(pixel+1)+1; %计算每个灰度值的个数
    end
end
dw=0;%图像总体的灰度均值
x=0;
for i=1:m
    for j=1:n
        if(I1(i,j)<Th)%得到小于Th的个数
            x=x+1;
        end
    end
end
for i=0:Th
    pcount(i+1)=count(i+1)/x;%计算每个灰度值在总矩阵中所占的比例，存放在pcount中
    dw=dw+i*pcount(i+1);%计算出图像总体的灰度均值
end
Th1=0;%初始化阈值从0开始遍历
Thbest=0;%初始化最佳阈值为0
dfc=0;
dfcmax=0;
while(Th1>=0 && Th1<=Th)%while循环找出最佳阈值
    dp1=0;
    dw1=0;
    for i=0:Th1
        dp1=dp1+pcount(i+1);%计算出小于Th阈值的比例
        dw1=dw1+i*pcount(i+1);%算出小于阈值Th部分的灰度均值
    end
    if dp1>0%如果小于Th阈值的比例不为0
        dw1=dw1/dp1;
    end
    dp2=0;
    dw2=0;
    for i=Th1+1:Th
        dp2=dp2+pcount(i+1);%计算出大于Th阈值的比例
        dw2=dw2+i*pcount(i+1);%算出大于阈值Th部分的灰度均值
    end
     if dp2>0
        dw2=dw2/dp2;
     end
    dfc=dp1*(dw1-dw)^2+dp2*(dw2-dw)^2;%计算类间方差
    if dfc>=dfcmax %去类间方差的最大值作为最佳阈值
    dfcmax=dfc;
    Thbest=Th1;
    end
    Th1=Th1+1;
end
T1=Thbest;

Th=161;
count1=zeros(256,1);
pcount1=zeros(256,1);
for i=1:m
    for j=1:n
        pixe2=I2(i,j);
        count1(pixe2+1)=count1(pixe2+1)+1; %计算每个灰度值的个数
    end
end
dw=0;
x=0;
for i=1:m
    for j=1:n
        if(I2(i,j)>Th)
            x=x+1;
        end
    end
end
for i=Th:255
    pcount1(i+1)=count1(i+1)/x;%计算每个灰度值在总矩阵中所占的比例，存放在pcount中
    dw=dw+i*pcount1(i+1);%计算出图像总体的灰度均值
end
Th2=Th;%初始化阈值从0开始遍历
Thbest=0;%初始化最佳阈值为0
dfc=0;
dfcmax=0;
while(Th2>=Th && Th2<=255)%while循环找出最佳阈值
    dp1=0;
    dw1=0;
    for i=Th:Th2
        dp1=dp1+pcount1(i+1);%计算出小于Th阈值的比例
        dw1=dw1+i*pcount1(i+1);%算出小于阈值Th部分的灰度均值
    end
    if dp1>0%如果小于Th阈值的比例不为0
        dw1=dw1/dp1;
    end
    dp2=0;
    dw2=0;
    for i=Th2+1:255
        dp2=dp2+pcount1(i+1);%计算出大于Th阈值的比例
        dw2=dw2+i*pcount1(i+1);%算出大于阈值Th部分的灰度均值
    end
     if dp2>0
        dw2=dw2/dp2;
     end
    dfc=dp1*(dw1-dw)^2+dp2*(dw2-dw)^2;%计算类间方差
    if dfc>=dfcmax %去类间方差的最大值作为最佳阈值
    dfcmax=dfc;
    Thbest=Th2;
    end
    Th2=Th2+1;
end
T2=Thbest;

for i=1:m
    for j=1:n
        if (I2(i,j)>=0 && I2(i,j)<T1)
            I3(i,j)=255;
        else if(I2(i,j)>=T1 && I2(i,j)<Th)
            I3(i,j)=170;
             else if(I2(i,j)>=Th && I2(i,j)<T2)
            I3(i,j)=85;
            else if(I2(i,j)>=T2 && I2(i,j)<255)
            I3(i,j)=0;
                end
                 end
            end           
        end
    end
end
handles.img=I3;
axes(handles.g2); cla; imshow(handles.img);
guidata(hObject,handles);

% --- Executes on button press in c4.求面积,test6中有详细说明,
%此处只能求冰山面积，人像过于复杂。
%中间换图，有莫名2倍放缩
function c4_Callback(hObject, eventdata, handles)

image=handles.img;
sh1=graythresh(image);
I1=im2bw(image,sh1);
I1=double(I1);

L=bwlabel(I1);%运用bwlabe函数寻找联通成分并且用唯一数字分类标记
s=regionprops(L,'Area','Centroid');
k=ismember(L,find([s.Area]>=2200));
number=size(s,1);%孔数
area=[s.Area];%面积，Area图像各个区域中像素总个数.//不要与文件同名
centroid=cat(1,s.Centroid);%centroid,每个区域的质心（重心）.为以后标记提供位置
handles.img=k;
axes(handles.g2); cla; imshow(handles.img);
guidata(hObject,handles);
hold on;
for i=1:number
    text(centroid(i,1),centroid(i,2),num2str(area(i)));%标记
end

% --- Executes on button press in r1.
function r1_Callback(hObject, eventdata, handles)
I=handles.img;%若想保存图片，第一句需要为图窗句柄
gray=rgb2gray(I);%转化为灰度图像gray=rgb2gray(gray=rgb2gray(I));
M=size(gray,1);   %计算原图像尺寸 行
N=size(gray,2);   %列
jd=45;    %旋转角度
X=[0;(M-1)*cosd(jd);(M-1)*cosd(jd)+(N-1)*sind(jd);(N-1)*sind(jd);];
Y=[0;-(M-1)*sind(jd);-(M-1)*sind(jd)+(N-1)*cosd(jd);(N-1)*cosd(jd)];%计算原图像四个角绕原点旋转后新的坐标
MAXX=round(max(X(:)-min(X(:))+1));
MAXY=round(max(Y(:)-min(Y(:))+1)); %确定旋转后图像的尺寸
g=zeros(MAXX,MAXY);   %生成一个空矩阵
 
for i=0:1:(MAXX-1)
    for j=0:1:(MAXY-1)
   X1=(i+min(X(:)))*cosd(jd)-(j+min(Y(:)))*sind(jd); 
   Y1=(i+min(X(:)))*sind(jd)+(j+min(Y(:)))*cosd(jd);%旋转后的坐标逆变换到原图像上
   if X1<0||X1>=(M-1)||Y1<0||Y1>=(N-1);  %超出范围赋背景色
       g(i+1,j+1)=255;
   else
       A1=gray(floor(X1)+1,floor(Y1)+1)+(Y1-floor(Y1))*(gray(floor(X1)+1,ceil(Y1)+1)-gray(floor(X1)+1,floor(Y1)+1));
       A2=gray(ceil(X1)+1,floor(Y1)+1)+(Y1-floor(Y1))*(gray(ceil(X1)+1,ceil(Y1)+1)-gray(ceil(X1)+1,floor(Y1)+1));
       C=A1+(X1-floor(X1))*(A2-A1);
      g(i+1,j+1)=C;  %双线性插值法 加1因为矩阵下标从1开始
    end
   end
end
axes(handles.g2); cla; imshow(g/255);
guidata(hObject,handles);


% --- Executes on button press in r2.
function r2_Callback(hObject, eventdata, handles)
I=handles.img;
[H,W,Z]=size(I);%H presents height,W presents the weight

 alp=45;  % 旋转角度
 alp=alp/180*pi;
 trans= [cos(alp) -sin(alp) 0;cos(alp)  sin(alp)  0;0 0 1];
 W1=ceil(cos(alp)*W+sin(alp)*H);
 H1=ceil(cos(alp)*H+sin(alp)*W);
 res=zeros(H1,W1,Z);
center=[H W ]/2;
center1=[H1 W1]/2;
for x=1:H1 % 计算几何变换后的新坐标，先变换后的矩阵，再原，无噪点，旋转方向为顺时针
    for y=1:W1
        temp=[x;y;1];
        temp=trans*(temp-center1)+center;        
        x0=round(temp(1,1));
        y0=round(temp(2,1));
         if (x0<=H)&(y0<=W)&(x0>=1)&(y0>=1)
           res(x,y,:)=I(x0,y0,:);
         end
    end
end
J=uint8(res); %将灰度值控制在0~255 范围
axes(handles.g2); cla; imshow(J);
guidata(hObject,handles);


% --- Executes on button press in r3.
function r4_Callback(hObject, eventdata, handles)
I=handles.img;
[H,W,Z]=size(I);
res1=ones(H,W,Z);
trans2=[-1 0 H;0 1 0;0 0 1];%垂直镜像，长反了
for x0=1:H
    for y0=1:W
        temp=[x0;y0;1];
        temp=trans2*temp;
        x1=temp(1,1);
        y1=temp(2,1);
        if(x1<=H)&(y1<=W)&(x1>=1)&(y1>=1)
            res1(x1,y1,:)=I(x0,y0,:);
        end
    end
end
J1=res1/255;
axes(handles.g2); cla; imshow(J1);
guidata(hObject,handles);


% --- Executes on button press in r4.
function r3_Callback(hObject, eventdata, handles)
I=handles.img;
[H,W,Z]=size(I);
res2=ones(H,W,Z);
trans3=[1 0 0;0 -1 W;0 0 1];%水平镜像,宽反了
for x0=1:H
    for y0=1:W
        temp=[x0;y0;1];
        temp=trans3*temp;
        x1=temp(1,1);
        y1=temp(2,1);
        if(x1<=H)&(y1<=W)&(x1>=1)&(y1>=1)
            res2(x1,y1,:)=I(x0,y0,:);
        end
    end
end
J2=res2/255;
axes(handles.g2); cla; imshow(J2);
guidata(hObject,handles);

% --- Executes on button press in r5.
function r5_Callback(hObject, eventdata, handles)
I=handles.img;
num=get(handles.r5,'Value');
J3=imresize(I,num);
axes(handles.g2); cla; imshow(J3);
guidata(hObject,handles);

% --- Executes on button press in d2.soble
function d1_Callback(hObject, eventdata, handles)

handles.img=rgb2gray(handles.img);
handles.img=edge(handles.img,'sobel');
axes(handles.g2);
cla;
imshow(handles.img);
guidata(hObject,handles);


%Laplace
function d2_Callback(hObject, eventdata, handles)
I=handles.img;
image_R=I(:,:,1); %读取矩阵中第一层数据
image_G=I(:,:,2);
image_B=I(:,:,3);
i_2=0.2989*image_R + 0.5870*image_G + 0.1140*image_B;%对三个通道进行计算转换为单通道灰度
i_3=0.2989*image_R + 0.5870*image_G + 0.1140*image_B;
i_2 = double(i_2);
size_1=size(i_2);
h=size_1(1);
w=size_1(2);
for i=2:h-1
    for j=2:w-1
%         i_3(i,j) = -i_2(i-1,j) - i_2(i+1,j)  - i_2(i,j-1)-i_2(i,j+1) +4 * i_2(i,j);
         i_3(i,j) = i_2(i-1,j) + i_2(i+1,j)  + i_2(i,j-1)+i_2(i,j+1) - 4 * i_2(i,j);
    end
end
axes(handles.g2); cla; imshow(i_3);
guidata(hObject,handles);

%反锐化
function d3_Callback(hObject, eventdata, handles)
f=handles.img;
gn=double(f);     % 数据类型转换，MATLAB不支持图像的无符号整型的计算
Gn=double(gn);     % 数据类型转换，MATLAB不支持图像的无符号整型的计算
[N,M]=size(gn);
gn=imnoise(f,'gaussian',0,0.03);
H = fspecial('gaussian',[20 20],5);%gaussian%sobel
Blurimage = imfilter(gn,H,'replicate');%模糊预处理后的图像
DI=imsubtract(gn,Blurimage);%与原图逐点做差值运算
Di=uint8(DI);
g3=f+3*Di;
g3=uint8(g3);
axes(handles.g2); cla; imshow(Di);%原始图像减钝化图像
guidata(hObject,handles);


% --- Executes on button press in l1.理想低通
function l1_Callback(hObject, eventdata, handles)
mysize=size(handles.img);
if numel(mysize)>2
    handles.img = rgb2gray(handles.img);
end
I=handles.img;
I=im2double(I);
M=2*size(I,1);
N=2*size(I,2);
u=-M/2:(M/2-1);
v=-N/2:(N/2-1);
[U,V]=meshgrid(u,v);
D=sqrt(U.^2+V.^2);
D0=80;
H=double(D<=D0);
J=fftshift(fft2(I,size(H,1),size(H,2)));
K=J.*H;
L=ifft2(ifftshift(K));
L=L(1:size(I,1),1:size(I,2));
handles.img=L;
axes(handles.g2); cla; imshow(handles.img);
guidata(hObject,handles);


% --- Executes on button press in l2.
function l2_Callback(hObject, eventdata, handles)
%巴特沃斯高通滤波器
mysize=size(handles.img);
if numel(mysize)>2
    handles.img = rgb2gray(handles.img);
end

I=handles.img;
I=im2double(I);
M=2*size(I,1);%滤波器行数
N=2*size(I,2);%滤波器列数
u=-M/2:(M/2-1);
v=-N/2:(N/2-1);
[U,V]=meshgrid(u,v);
D=sqrt(U.^2+V.^2);
D0=30;%截止频率
n=6;%巴特沃斯滤波器阶数
H=1./(1+(D0./D).^(2*n));
J=fftshift(fft2(I,size(H,1),size(H,2)));
K=J.*H;
L=ifft2(ifftshift(K));
L=L(1:size(I,1),1:size(I,2));
handles.img=L;

axes(handles.g2); 
cla; 
imshow(handles.img);
guidata(hObject,handles);


% --- Executes on button press in f3.
function f3_Callback(hObject, eventdata, handles)
%带阻滤波器
mysize=size(handles.img);
if numel(mysize)>2
    handles.img = rgb2gray(handles.img);
end

I=handles.img;
I=imnoise(I,'gaussian',0,0.01);
I=im2double(I);
M=2*size(I,1);%滤波器行数
N=2*size(I,2);%滤波器列数
u=-M/2:(M/2-1);
v=-N/2:(N/2-1);
[U,V]=meshgrid(u,v);
D=sqrt(U.^2+V.^2);
D0=50;%滤波器D0
W=30;%滤波器带宽
H=double(or(D<(D0-W/2),D>D0+W/2));
J=fftshift(fft2(I,size(H,1),size(H,2)));
K=J.*H;
L=ifft2(ifftshift(K));
L=L(1:size(I,1),1:size(I,2));
handles.img=L;

axes(handles.g2); 
cla; 
imshow(handles.img);
guidata(hObject,handles);


% --- Executes on button press in a1.
function a1_Callback(hObject, eventdata, handles)
% 直方均衡化
I=handles.img;
handles.img= histeq(I, 256);
axes(handles.g2); 
cla; 
imshow(handles.img);
guidata(hObject,handles);


% --- Executes on button press in change1.分段灰度
function change1_Callback(hObject, eventdata, handles)
I1=handles.img;
[h,w]=size(I1);
I2=zeros(h,w);
a=50;
b=160;
c=0.1;
d=0.9;
for i=1:h
    for j=1:w
        if I1(i,j)<=a
            I2(i,j)=(c/a)*I1(i,j);
        else if I1(i,j)<b
                I2(i,j)=(d-c)/(b-a)*(I1(i,j)-a)+c;
             else
                I2(i,j)=(255-1-d)/(255-1-b)*(I1(i,j)-b)+d;
             end
        end
    end
end
axes(handles.g2); 
cla; 
imshow(I2);
guidata(hObject,handles);

% --- Executes on button press in change2.伽马
function change2_Callback(hObject, eventdata, handles)
if ~isfield(handles, 'img') || isempty(handles.img)
    warndlg('Open an image first.');
    return
end

I = im2double(handles.img);
gamma = 3;
if size(I, 3) == 3
    % Adjust only value to preserve hue and saturation before quantization.
    hsv = rgb2hsv(I);
    hsv(:,:,3) = hsv(:,:,3).^gamma;
    J = hsv2rgb(hsv);
else
    J = I.^gamma;
end

handles.img = im2uint8(J);
imshow(handles.img, 'Parent', handles.g2);
guidata(hObject, handles);


% --- Executes on button press in change2.数字水印
function change3_Callback(hObject, eventdata, handles)
I=handles.img;

%读入原始图像和水印图像并显示
J=imread('68.png');% 80大 71稍大
%对水印图像进行arnold置乱预处理
H=double(J);
tempImg=H; %图像矩阵赋给tempImg
for n=1:5  %置乱次数
    for u=1:64
        for v=1:64
            temp=tempImg(u,v);
            ax=mod((u-1)+(v-1),64)+1;%新像素行位置
            ay=mod((u-1)+2*(v-1),64)+1;%新像素列位置
            outImg(ax,ay)=temp;
        end
    end
    tempImg=outImg;
end
G=uint8(outImg);%得到置乱后的水印图像 64 64
%嵌入水印
for p=1:64
    for q=1:64 %p、q都是1到64，是因为有64*64个8*8的块，每次循环处理一个块
        BLOCK1=I(((p-1)*8+1):p*8,((q-1)*8+1):q*8);%每个8*8的块
        BLOCK1=dct2(BLOCK1);%做2维的DCT变换
        BLOCK1(4,5)=BLOCK1(4,5)+0.2*G(p,q);%在每块DCT系数的4行5列处嵌入水印，系数可调
        W(((p-1)*8+1):p*8,((q-1)*8+1):q*8)=idct2(BLOCK1);%做DCT反变换
    end
end

%显示嵌入水印后的图像
imwrite(uint8(W), 'lena_mark.jpg ', 'jpg');
axes(handles.g2); 
cla; 
imshow('lena_mark.jpg');
guidata(hObject,handles);

% --- Executes on button press in change2.数字水印
function change4_Callback(hObject, eventdata, handles)
I=handles.img;

%读入原始图像和水印图像并显示
J=imread('68.png');% 80大 71稍大
%对水印图像进行arnold置乱预处理
H=double(J);
tempImg=H; %图像矩阵赋给tempImg
for n=1:5  %置乱次数
    for u=1:64
        for v=1:64
            temp=tempImg(u,v);
            ax=mod((u-1)+(v-1),64)+1;%新像素行位置
            ay=mod((u-1)+2*(v-1),64)+1;%新像素列位置
            outImg(ax,ay)=temp;
        end
    end
    tempImg=outImg;
end
G=uint8(outImg);%得到置乱后的水印图像 64 64
%嵌入水印
for p=1:64
    for q=1:64 %p、q都是1到64，是因为有64*64个8*8的块，每次循环处理一个块
        BLOCK1=I(((p-1)*8+1):p*8,((q-1)*8+1):q*8);%每个8*8的块
        BLOCK1=dct2(BLOCK1);%做2维的DCT变换
        BLOCK1(4,5)=BLOCK1(4,5)+0.2*G(p,q);%在每块DCT系数的4行5列处嵌入水印，系数可调
        W(((p-1)*8+1):p*8,((q-1)*8+1):q*8)=idct2(BLOCK1);%做DCT反变换
    end
end

for p=1:64
    for q=1:64
        BLOCK1=W(((p-1)*8+1):p*8,((q-1)*8+1):q*8);
        BLOCK2=I(((p-1)*8+1):p*8,((q-1)*8+1):q*8);
        BLOCK1=dct2(BLOCK1);
        BLOCK2=dct2(BLOCK2);
        Y(p,q)=(BLOCK1(4,5)-BLOCK2(4,5))/0.2;
    end
end
% 对水印进行arnold反置乱
for n=1:43 % 循环次数为48-5
    for u=1:64
        for v=1:64
            temp1=Y(u,v);
            bx=mod((u-1)+(v-1),64)+1;
            by=mod((u-1)+2*(v-1),64)+1;
            outImg1(bx,by)=temp1;
        end
    end
    Y=outImg1;
end
%显示提取出来的水印图像
imwrite(uint8(Y), 'watermark.jpg ', 'jpg');
axes(handles.g2); 
cla; 
imshow('watermark.jpg');
guidata(hObject,handles);
