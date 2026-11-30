function V = jonesPolynomial(PD)
syms A t
[writhe, ~, ~] = analyseDiagram(PD);
bracket = kauffmanBracket(PD);
V = expand(subs((-A^3)^(-writhe) * bracket, A, t^(-sym(1)/4)));
end