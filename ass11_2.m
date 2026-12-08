clc;
clear;

% STEP 1: Training Data

X = [1 2 3 4 5];       % Input (1 x 5)
T = [2 4 6 8 10];      % Target (1 x 5)

% STEP 2: Create Feedforward Neural Network

net = feedforwardnet(5);

% Disable training window
net.trainParam.showWindow = false;

% Configure Network
net = configure(net, X, T);

% STEP 3: Output Before Training

Y_before = net(X);

% STEP 4: Train the Network

net = train(net, X, T);

% STEP 5: Output After Training

Y_after = net(X);

% STEP 6: Display Results

disp("Feedforward Neural Network Output");

disp("Input    Target    Before_Training    After_Training");

for i = 1:length(X)

    fprintf("%d        %d        %.2f              %.2f\n", ...
        X(i), T(i), Y_before(i), Y_after(i));

end