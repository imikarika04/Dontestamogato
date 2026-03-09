function k = CR(A)
    RIvec = [0 0 0.58 0.90 1.12 1.24 1.32 1.41 1.45 1.49];
    n = size(A, 1);
    if n ~= size(A, 2)
        error('Nem négyzetes a mátrix!');
    end

    lmax = max(eig(A));
    CI = (lmax-n) / (n-1);

    RI = RIvec(n);

    if RI == 0
        CR = 0;
    else
        CR = CI / RI;
    end
    k = CR;
end