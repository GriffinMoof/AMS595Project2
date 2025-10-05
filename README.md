# AMS595Project2
Creating and exploring properties of the Mandelbrot Set.

Mandelbrot fractal: The function fractal(c) takes any complex number c and returns the number of iterations until 
f(f(...f(0)...)) diverges where f(z) = z^2 + c. If the function returns 100, the value c converges, if the function 
returns anything less than 100, the value c diverges.

Bisection Method: The function bisection(fn_f, s , e)  takes a function fn_f and approximates the boundary between 
values s and e. We must assume that s is in the boundary and e is outside of the boundary for the function to work 
correctly. The function then finds the midpoint between s and e and, depending on whether or not fn_f(midpoint) is 
in the boundary or not, replaces s or e. I then made a function Mandelbrot_Boundary(s,e,n) which creates an array of 
n points along a boundary [s,e].

Polynomial Function Fitting: First I got rid of all values that make the boundary flat. Looking at the image above, 
I got rid of all x values greater than 0.3 and less than -1.8. I then used polyfit to approximate a polynomial of 
order 15 around the values created by Mandelbrot_Boundary(-1.8,0.3,1000).

Boundary Length: The Function poly_len(p,s,e) takes an array p created by polyfit and calculates the length of the 
curve from s to e. First we take the derivative of the polynomial using polyder. Then square the derivative using 
two for loops, using a standard FOIL procedure to calculate the square of the polynomial. Then we add 1 to the last 
element in the polynomial array, essentially adding 1 to the polynomial. Lastly we do polyval to turn the array into 
a regular function and square root the function. Then we can use the integral function to find our length of the 
curve. 
