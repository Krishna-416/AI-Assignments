clc;
clear;
 
%input and target data
 
  X=[1 2 3 4 5];
 T=[2 4 6 8 10];
  % create a feedforward neural network
 net = feedforwardnet(5);

 %disable trainig window
 net.trainParam.showWindow= false;

 % configure network(Key fix)
 net = configure(net , X , T);

 %output Before Training
 Y_before = net(X);
 
 % train the network
 net = train(net , X ,T);

 % Output After training
 Y_after = net(X);

 %display results
 disp("Feedforword Nerual Network Output")

 disp("Input   Target   Before_Traninig    After_Training")
 
 for i = 1 : length(X)
     fprintf("%d          %d           %.2f            %.2f\n",...
         X(i),T(i),Y_before(i), Y_after(i));
 end
