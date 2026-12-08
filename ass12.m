clc;
clear;

% STEP 1: Input and Target Data
X = [0 0
    0 1;
    1 0;
    1 1];  % Two inputs

T = [0; 1; 1; 0]; % Target output

% STEP 2: Network Parameters
input_neurons = 2;
hidden_neurons = 2;
output_neurons = 1;

learning_rate = 0.5;
epochs = 5000;

% STEP 3: Initialize weights

W1 = rand(hidden_neurons, input_neurons);
b1 = rand(hidden_neurons, 1);

W2 = rand(output_neurons, hidden_neurons);
b2 = rand(output_neurons, 1);

% STEP 4: Activation functions 

sigmoid = @(x) 1./(1+exp(-x));
sigmoid_derivative = @(y) y.*(1-y);

% STEP 5: Training using backpropagation

for epoch = 1:epochs
    for i = 1:4

        % Forward Pass
        z1 = W1 * X(i,:)' + b1;
        a1 = sigmoid(z1);

        z2 = W2 * a1 + b2;
        y = sigmoid(z2);

        % Error
        error = T(i) - y;

        % Backward pass
        delta_output = error .* sigmoid_derivative(y);
        delta_hidden = (W2' * delta_output) .* sigmoid_derivative(a1);

        % update weights
        W2 = W2 + learning_rate * delta_output * a1';
        b2 = b2 + learning_rate * delta_output;

        W1 = W1 + learning_rate * delta_hidden * X(i,:);
        b1 = b1 + learning_rate * delta_hidden;
    end
end

% STEP 6: Test network
disp("Backpropagation Neural Network Output")
disp("Input1 Input2 Output")
for i = 1:4
    z1 = W1 * X(i,:)' + b1;
    a1 = sigmoid(z1);

    z2 = W2 * a1 + b2;
    y = sigmoid(z2);

    fprintf(" %d     %d     %.3f\n", X(i,1), X(i,2), y);

end