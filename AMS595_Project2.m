%5. Mandelbrot Fractal
function it = fractal(c)
% Initialize values for the maximum number of iterations (100) and the current
% iteration we are on
    
    currentIteration = 1;
    maxIterations = 100;

    %Initialize our starting point z
    z = 0;
    
    %While current iterations < maxIterations AND the maginitude of z is
    %less than 2 (Bounded)
    %Loop will end when we currentIterations > 100 or abs(z) > 2
    while((currentIteration < maxIterations) & (abs(z) < 2))
        %Current Z = Previous Z^2 + z0
        z = z^2 + c;
        
        %currentIteration+=1
        currentIteration = currentIteration + 1;
        
    end

    %Return number of iterations used till divergence/convergence
    it = currentIteration;
end

function Mandelbrot(n)

    %Set Real axis from -2 to 1 in increments of 1/n
    %Set Complex axis from -1 to 1 in increments of 1/n
    reAxis = -2:1/n:1;
    imAxis = -1:1/n:1;
    
    %Make an reAxis x imAxis matrix
    image = zeros(length(reAxis),length(imAxis));
    % Initialize j and k to index through image
    j = 1;
    %Loop through real and complex axis
    for x = reAxis
        k = 1;
        for y = imAxis
            %Make complex number
            c = x + y * 1i;
            %Check number of iterations it takes in fractal()
            it = fractal(c);
            if it < 100
                %If it < 300, plot the number of iterations on image
                image(j,k) = it;
            end
            k = k + 1;
        end
        j = j + 1;
    end
    %Generate image
    
    figure;
    hold on;
    imshow(image,[0,100]);
    hold off;
end

%6. Bisection Method
function fn = indicator_fn_at_x(x)
    %If fractal(x + yi) < 100) ,then our c did diverge, so fn should
    %return 1
    %Otherwise our c converged, so fn should return -1
    fn = @(y) (fractal(x + 1i * y) < 100) * 2 - 1;
end

function m = bisection(fn_f, s, e)
    approximation = 0.001;
    %While the distance between s and e is not small enough, keep looping
    while (s - e > approximation) | (s - e < -1 * approximation)
        midpoint = (s+e)/2;

        %If fn_f(midpoint) returns 1, the value is outside the set, so
        % we want to change e, our endpoint of the boundary
        %else chance s

        if fn_f(midpoint) == 1 
            e = midpoint; 
        else
            s = midpoint;
        end
    end
    %Return final value of midpoint
    m = midpoint;
end

function imAxis = Mandelbrot_Boundary(s,e,n)

    %Set Real axis from -2 to 1 in increments of n
    %Changed to -1.8 to 0.3 because when x < -1.8 and x > 0.3,
    %The boundary goes "flat"
    %reAxis = linspace(-2,1,n);
    reAxis = linspace(s,e,n);
    
    
    %Make an reAxis x imAxis matrix
    imAxis = zeros(1,n);
    % Initialize j to index through imaginary axis
    j = 1;
    %Loop through real and complex axis
    for x = reAxis
        imAxis(j) = bisection(indicator_fn_at_x(x),-1,1);
        j = j+1;
    end
    %Generate image
    scatter(reAxis,imAxis,'.');
    xlabel("Real Axis");
    ylabel("Complex Axis");
    title("Approximation of Mandelbrot Set Boundary");
    hold off;
end

%Find the fractal Boundary for x { [-2,1] for at least 10^3 = 1000 points
y = Mandelbrot_Boundary(-2,1,1000);
x = linspace(-2,1,1000);

%7. Polynomial Function Fitting
%Fit the data to a polynomial of order 15.
y = Mandelbrot_Boundary(-1.8,0.3,1000);
p = polyfit(x,y,15);
%Plot the scatter plot and ploynomial on same graph/
figure;
hold on;
scatter(x,y);
x = -2:1/100:1;
y = polyval(p,x);
plot(x,y);
title("Polynomial approximation");
hold off;

%8. Boundary Length
function l = poly_len(p,s,e)
    %Compute derivitive of polynomial.
    
    dfdx = polyder(p);
    
    %Compute (dfdx)^2
    %Find order of polynomial
    order = numel(dfdx);
    
    %Initialize our squared polynomial 
    squared = zeros(1,(2 * order));
    
    for i = 1:order
        for j = 1:order
            %FOIL; example: 2x^15 * 2x^15 = 4x^30, 2x^15 is in dfdx(1),
            %so squared(1 + 1) = 4
            squared(i + j) = squared(i + j) + (dfdx(i) * dfdx(j));
        end
    end
    
    %(dfdx)^2 + 1
    squared(numel(squared)) = squared(numel(squared)) + 1;
   
    %Turn array of coefficients into a function and sqaure root it
    final = @(x) sqrt(polyval(squared,x));
    
    %Return answer
    l = integral(final,s,e);
    
end

%Find the length of our approximated curve
fprintf("Length is %f",poly_len(p,-2,1));
