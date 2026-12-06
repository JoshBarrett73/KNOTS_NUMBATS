clear; clc;
% A script to test functions
PD_unknot = [];
PD_trefoil = [1 5 2 4; 3 1 4 6; 5 3 6 2];
PD_figure_eight = [4 2 5 1; 8 6 1 5; 6 3 7 4; 2 7 3 8];
PD_pos_hopf_link = [1 4 2 3; 3 2 4 1];

fprintf('--- Testing countLoops (all-A states) ---\n');

state_unknot = []; 
loops_unknot = countLoops(PD_unknot, state_unknot);
fprintf('Unknot - closed loops in all-A state: %d (expected: 1)\n', loops_unknot);

state_trefoil = [0, 0, 0]; 
loops_trefoil = countLoops(PD_trefoil, state_trefoil);
fprintf('Trefoil - closed loops in all-A state: %d (expected: 2)\n', loops_trefoil);

state_fig8 = [0, 0, 0, 0];
loops_fig8 = countLoops(PD_figure_eight, state_fig8);
fprintf('Figure-eight - closed loops in all-A state: %d (expected: 3)\n', loops_fig8);

state_hopf = [0, 0];
loops_hopf = countLoops(PD_pos_hopf_link, state_hopf);
fprintf('Hopf link - closed loops in all-A state: %d (expected: 2)\n\n', loops_hopf);

fprintf('--- Testing analyseDiagram ---\n');

[w_unknot, link_unknot, comp_unknot] = analyseDiagram(PD_unknot);
fprintf('Unknot       -> writhe: %d (exp: 0), components: %d (exp: 1), linkMatrix: %s (exp: 0)\n', ...
    w_unknot, comp_unknot, mat2str(link_unknot));

[w_trefoil, link_trefoil, comp_trefoil] = analyseDiagram(PD_trefoil);
fprintf('Trefoil      -> writhe: %d (exp: 3), components: %d (exp: 1), linkMatrix: %s (exp: 0)\n', ...
    w_trefoil, comp_trefoil, mat2str(link_trefoil));

[w_fig8, link_fig8, comp_fig8] = analyseDiagram(PD_figure_eight);
fprintf('Figure-eight -> writhe: %d (exp: 0), components: %d (exp: 1), linkMatrix: %s (exp: 0)\n', ...
    w_fig8, comp_fig8, mat2str(link_fig8));

[w_hopf, link_hopf, comp_hopf] = analyseDiagram(PD_pos_hopf_link);
fprintf('Hopf link    -> writhe: %d (exp: 2), components: %d (exp: 2), linkMatrix: %s (exp: [0 1;1 0])\n\n', ...
    w_hopf, comp_hopf, mat2str(link_hopf));

fprintf('--- Testing kauffmanBracket ---\n');

kb_unknot = kauffmanBracket(PD_unknot);
fprintf('Unknot:       %s  (expected: 1)\n', char(kb_unknot));

kb_trefoil = kauffmanBracket(PD_trefoil);
fprintf('Trefoil:      %s  (expected: -A^5 - 1/A^3 + 1/A^7)\n', char(kb_trefoil));

kb_fig8 = kauffmanBracket(PD_figure_eight);
fprintf('Figure-eight: %s  (expected: A^8 - A^4 + 1 - 1/A^4 + 1/A^8)\n', char(kb_fig8));

kb_hopf = kauffmanBracket(PD_pos_hopf_link);
fprintf('Hopf link:    %s  (expected: -A^4 - 1/A^4)\n', char(kb_hopf));

fprintf('\n--- Testing jonesPolynomial ---\n');

V_unknot = jonesPolynomial(PD_unknot);
fprintf('Unknot:       %s  (expected: 1)\n', char(V_unknot));

V_trefoil = jonesPolynomial(PD_trefoil);
fprintf('Trefoil:      %s  (expected: t + t^3 - t^4)\n', char(V_trefoil));

V_fig8 = jonesPolynomial(PD_figure_eight);
fprintf('Figure-eight: %s  (expected: t^2 - t + 1 - 1/t + 1/t^2)\n', char(V_fig8));

V_hopf = jonesPolynomial(PD_pos_hopf_link);
fprintf('Hopf link:    %s  (expected: -t^(1/2) - t^(5/2))\n', char(V_hopf));

fprintf('\n--- Testing jonesPolynomial on 10 Known Knots ---\n');

testKnots = {
    % 1. Left-handed trefoil (3_1*, mirror image of 3_1, N = 3)
    'Left trefoil (3_1*)', ...
    [1 4 2 5; 5 2 6 3; 3 6 4 1], ...
    '1/t + 1/t^3 - 1/t^4';

    % 2. Cinquefoil / (2,5)-torus knot (5_1, N = 5)
    'Cinquefoil (5_1)', ...
    [1 7 2 6; 7 3 8 2; 3 9 4 8; 9 5 10 4; 5 1 6 10], ...
    't^2 + t^4 - t^5 + t^6 - t^7';

    % 3. Left-handed cinquefoil (5_1*, N = 5)
    'Left cinquefoil (5_1*)', ...
    [1 6 2 7; 7 2 8 3; 3 8 4 9; 9 4 10 5; 5 10 6 1], ...
    '1/t^2 + 1/t^4 - 1/t^5 + 1/t^6 - 1/t^7';

    % 4. Three-twist knot (5_2, N = 5)
    'Three-twist (5_2)', ...
    [1 4 2 5; 3 8 4 9; 5 10 6 1; 7 2 8 3; 9 6 10 7], ...
    '1/t - 1/t^2 + 2/t^3 - 1/t^4 + 1/t^5 - 1/t^6';

    % 5. Square knot (3_1 # 3_1*, connected sum of opposite trefoils, N = 6)
    'Square knot (3_1#3_1*)', ...
    [1 5 2 4; 3 1 4 7; 5 3 6 2; 6 10 8 11; 11 8 12 9; 9 12 10 7], ...
    '-t^3 + t^2 - t + 3 - 1/t + 1/t^2 - 1/t^3';

    % 6. Granny knot (3_1 # 3_1, connected sum of two right trefoils, N = 6)
    'Granny knot (3_1#3_1)', ...
    [1 5 2 4; 3 1 4 7; 5 3 6 2; 6 11 8 10; 9 7 10 12; 11 9 12 8], ...
    't^2 + 2*t^4 - 2*t^5 + t^6 - 2*t^7 + t^8';

    % 7. Prime 6-crossing knot (6_2, N = 6)
    'Knot 6_2', ...
    [1 7 2 6; 7 3 8 2; 3 9 4 8; 11 4 12 5; 9 1 10 12; 5 10 6 11], ...
    '1/t - 1 + 2*t - 2*t^2 + 2*t^3 - 2*t^4 + t^5';

    % 8. Septafoil / (2,7)-torus knot (7_1, N = 7)
    'Septafoil (7_1)', ...
    [1 9 2 8; 9 3 10 2; 3 11 4 10; 11 5 12 4; 5 13 6 12; 13 7 14 6; 7 1 8 14], ...
    't^3 + t^5 - t^6 + t^7 - t^8 + t^9 - t^10';

    % 9. Left-handed septafoil (7_1*, N = 7)
    'Left septafoil (7_1*)', ...
    [1 8 2 9; 9 2 10 3; 3 10 4 11; 11 4 12 5; 5 12 6 13; 13 6 14 7; 7 14 8 1], ...
    '1/t^3 + 1/t^5 - 1/t^6 + 1/t^7 - 1/t^8 + 1/t^9 - 1/t^10';

    % 10. (3,4)-torus knot (8_19, first non-alternating prime knot, N = 8)
    '(3,4)-torus knot (8_19)', ...
    [1 13 2 12; 2 8 3 7; 13 9 14 8; 14 4 15 3; 9 5 10 4; 10 16 11 15; 5 1 6 16; 6 12 7 11], ...
    't^3 + t^5 - t^8'
    };

for idx = 1:size(testKnots, 1)
    name     = testKnots{idx, 1};
    PD       = testKnots{idx, 2};
    expected = testKnots{idx, 3};

    V = jonesPolynomial(PD);
    fprintf('%-24s -> %s\n%-24s    (expected: %s)\n\n', name, char(V), '', expected);
end

fprintf('--- Testing braidToPD (Torus & Weaving Knots/Links) ---\n');

% Format: {Name, braidWord, numStrands, expWrithe, expComps, expJones}
testBraids = {
    'Empty braid (0_1)',           [],                       1,  0, 1, '1';
    'Hopf link T(2,2)',            [1, 1],                   2,  2, 2, '-t^(1/2) - t^(5/2)';
    'Trefoil T(2,3)',              [1, 1, 1],                2,  3, 1, 't + t^3 - t^4';
    'Cinquefoil T(2,5)',           repmat(1, 1, 5),          2,  5, 1, 't^2 + t^4 - t^5 + t^6 - t^7';
    'Torus knot T(3,4) (8_19)',    repmat([1, 2], 1, 4),     3,  8, 1, 't^3 + t^5 - t^8';
    'Torus knot T(3,5) (10_124)',  repmat([1, 2], 1, 5),     3, 10, 1, 't^4 + t^6 - t^10';
    'Weaving W(3,1) (0_1)',        [1, -2],                  3,  0, 1, '1';
    'Weaving W(3,2) (4_1)',        [1, -2, 1, -2],           3,  0, 1, 't^2 - t + 1 - 1/t + 1/t^2';
    'Weaving W(3,3) (Borromean)',  repmat([1, -2], 1, 3),    3,  0, 3, '-t^3 + 3*t^2 - 2*t + 4 - 2/t + 3/t^2 - 1/t^3';
    'Weaving W(3,4) (8_18)',       repmat([1, -2], 1, 4),    3,  0, 1, 't^4 - 4*t^3 + 6*t^2 - 7*t + 9 - 7/t + 6/t^2 - 4/t^3 + 1/t^4'
};

for idx = 1:size(testBraids, 1)
    name  = testBraids{idx, 1};
    bWord = testBraids{idx, 2};
    m     = testBraids{idx, 3};
    expW  = testBraids{idx, 4};
    expC  = testBraids{idx, 5};
    expV  = testBraids{idx, 6};

    PD_b = braidToPD(bWord, m);
    [w_b, ~, comp_b] = analyseDiagram(PD_b);
    V_b = jonesPolynomial(PD_b);

    fprintf('%-26s -> w: %d (exp: %d), comps: %d (exp: %d)\n', ...
        name, w_b, expW, comp_b, expC);
    fprintf('%-26s    V(t): %s\n%-26s    (exp: %s)\n\n', ...
        '', char(V_b), '', expV);
end