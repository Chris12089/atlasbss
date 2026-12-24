-- Decompiled with Potassium's decompiler.

local u43 = {
    new = function() -- Line: 6, Name: new
        return { 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1 };
    end,

    Clone = function(p1) -- Line: 17, Name: Clone
        return {
            p1[1],
            p1[2],
            p1[3],
            p1[4],
            p1[5],
            p1[6],
            p1[7],
            p1[8],
            p1[9],
            p1[10],
            p1[11],
            p1[12],
            p1[13],
            p1[14],
            p1[15],
            p1[16]
        };
    end,

    SetPosition = function(p2, p3) -- Line: 22, Name: SetPosition
        p2[13] = p3.X;
        p2[14] = p3.Y;
        p2[15] = p3.Z;
    end,

    GetPosition = function(p4) -- Line: 28, Name: GetPosition
        return Vector3.new(p4[13], p4[14], p4[15]);
    end,

    Append = function(p5, p6) -- Line: 32, Name: Append
        local v7 = p5[1];
        local v8 = p5[5];
        local v9 = p5[9];
        local v10 = p5[13];
        local v11 = p5[2];
        local v12 = p5[6];
        local v13 = p5[10];
        local v14 = p5[14];
        local v15 = p5[3];
        local v16 = p5[7];
        local v17 = p5[11];
        local v18 = p5[15];
        local v19 = p5[4];
        local v20 = p5[8];
        local v21 = p5[12];
        local v22 = p5[16];
        local v23 = p6[1];
        local v24 = p6[5];
        local v25 = p6[9];
        local v26 = p6[13];
        local v27 = p6[2];
        local v28 = p6[6];
        local v29 = p6[10];
        local v30 = p6[14];
        local v31 = p6[3];
        local v32 = p6[7];
        local v33 = p6[11];
        local v34 = p6[15];
        local v35 = p6[4];
        local v36 = p6[8];
        local v37 = p6[12];
        local v38 = p6[16];
        p5[1] = v7 * v23 + v11 * v24 + v15 * v25 + v19 * v26;
        p5[2] = v7 * v27 + v11 * v28 + v15 * v29 + v19 * v30;
        p5[3] = v7 * v31 + v11 * v32 + v15 * v33 + v19 * v34;
        p5[4] = v7 * v35 + v11 * v36 + v15 * v37 + v19 * v38;
        p5[5] = v8 * v23 + v12 * v24 + v16 * v25 + v20 * v26;
        p5[6] = v8 * v27 + v12 * v28 + v16 * v29 + v20 * v30;
        p5[7] = v8 * v31 + v12 * v32 + v16 * v33 + v20 * v34;
        p5[8] = v8 * v35 + v12 * v36 + v16 * v37 + v20 * v38;
        p5[9] = v9 * v23 + v13 * v24 + v17 * v25 + v21 * v26;
        p5[10] = v9 * v27 + v13 * v28 + v17 * v29 + v21 * v30;
        p5[11] = v9 * v31 + v13 * v32 + v17 * v33 + v21 * v34;
        p5[12] = v9 * v35 + v13 * v36 + v17 * v37 + v21 * v38;
        p5[13] = v10 * v23 + v14 * v24 + v18 * v25 + v22 * v26;
        p5[14] = v10 * v27 + v14 * v28 + v18 * v29 + v22 * v30;
        p5[15] = v10 * v31 + v14 * v32 + v18 * v33 + v22 * v34;
        p5[16] = v10 * v35 + v14 * v36 + v18 * v37 + v22 * v38;
    end,

    Identity = function(p39) -- Line: 67, Name: Identity
        p39[1] = 1;
        p39[2] = 0;
        p39[3] = 0;
        p39[4] = 0;
        p39[5] = 0;
        p39[6] = 1;
        p39[7] = 0;
        p39[8] = 0;
        p39[9] = 0;
        p39[10] = 0;
        p39[11] = 1;
        p39[12] = 0;
        p39[13] = 0;
        p39[14] = 0;
        p39[15] = 0;
        p39[16] = 1;
    end,

    GetDeterminant = function(p40) -- Line: 88, Name: GetDeterminant
        return -1 * ((p40[1] * p40[6] - p40[5] * p40[2]) * (p40[11] * p40[16] - p40[15] * p40[12]) - (p40[1] * p40[10] - p40[9] * p40[2]) * (p40[7] * p40[16] - p40[15] * p40[8]) + (p40[1] * p40[14] - p40[13] * p40[2]) * (p40[7] * p40[12] - p40[11] * p40[8]) + (p40[5] * p40[10] - p40[9] * p40[6]) * (p40[3] * p40[16] - p40[15] * p40[4]) - (p40[5] * p40[14] - p40[13] * p40[6]) * (p40[3] * p40[12] - p40[11] * p40[4]) + (p40[9] * p40[14] - p40[13] * p40[10]) * (p40[3] * p40[8] - p40[7] * p40[4]));
    end,

    TransformVector = function(p41, p42) -- Line: 98, Name: TransformVector
        local x = p42.x;
        local y = p42.y;
        local z = p42.z;

        return Vector3.new(x * p41[1] + y * p41[5] + z * p41[9] + p41[13], x * p41[2] + y * p41[6] + z * p41[10] + p41[14], x * p41[3] + y * p41[7] + z * p41[11] + p41[15]);
    end
};

function u43.AppendRotation(p44, p45, p46, p47) -- Line: 112
    -- upvalues: u43 (copy)
    local AxisRotation = u43.GetAxisRotation(p46.X, p46.Y, p46.Z, p45);

    if p47 then
        u43.AppendTranslation(AxisRotation, p47.X, p47.Y, p47.Z);
    end;

    u43.Append(p44, AxisRotation);
end;

function u43.AppendScale(p48, p49, p50) -- Line: 128
    -- upvalues: u43 (copy)
    u43.Append(p48, {
        p48,
        0,
        0,
        0,
        0,
        p49,
        0,
        0,
        0,
        0,
        p50,
        0,
        0,
        0,
        0,
        1
    });
end;

function u43.AppendTranslation(p51, p52, p53, p54) -- Line: 135
    p51[13] = p51[13] + p52;
    p51[14] = p51[14] + p53;
    p51[15] = p51[15] + p54;
end;

function u43.Invert(p55) -- Line: 144
    -- upvalues: u43 (copy)
    local Determinant = u43.GetDeterminant(p55);
    local v56 = math.abs(Determinant) > 1e-11;

    if v56 then
        local v57 = -1 / Determinant;
        local v58 = p55[1];
        local v59 = p55[5];
        local v60 = p55[9];
        local v61 = p55[13];
        local v62 = p55[2];
        local v63 = p55[6];
        local v64 = p55[10];
        local v65 = p55[14];
        local v66 = p55[3];
        local v67 = p55[7];
        local v68 = p55[11];
        local v69 = p55[15];
        local v70 = p55[4];
        local v71 = p55[8];
        local v72 = p55[12];
        local v73 = p55[16];
        p55[1] = v57 * (v63 * (v68 * v73 - v69 * v72) - v64 * (v67 * v73 - v69 * v71) + v65 * (v67 * v72 - v68 * v71));
        p55[2] = -v57 * (v62 * (v68 * v73 - v69 * v72) - v64 * (v66 * v73 - v69 * v70) + v65 * (v66 * v72 - v68 * v70));
        p55[3] = v57 * (v62 * (v67 * v73 - v69 * v71) - v63 * (v66 * v73 - v69 * v70) + v65 * (v66 * v71 - v67 * v70));
        p55[4] = -v57 * (v62 * (v67 * v72 - v68 * v71) - v63 * (v66 * v72 - v68 * v70) + v64 * (v66 * v71 - v67 * v70));
        p55[5] = -v57 * (v59 * (v68 * v73 - v69 * v72) - v60 * (v67 * v73 - v69 * v71) + v61 * (v67 * v72 - v68 * v71));
        p55[6] = v57 * (v58 * (v68 * v73 - v69 * v72) - v60 * (v66 * v73 - v69 * v70) + v61 * (v66 * v72 - v68 * v70));
        p55[7] = -v57 * (v58 * (v67 * v73 - v69 * v71) - v59 * (v66 * v73 - v69 * v70) + v61 * (v66 * v71 - v67 * v70));
        p55[8] = v57 * (v58 * (v67 * v72 - v68 * v71) - v59 * (v66 * v72 - v68 * v70) + v60 * (v66 * v71 - v67 * v70));
        p55[9] = v57 * (v59 * (v64 * v73 - v65 * v72) - v60 * (v63 * v73 - v65 * v71) + v61 * (v63 * v72 - v64 * v71));
        p55[10] = -v57 * (v58 * (v64 * v73 - v65 * v72) - v60 * (v62 * v73 - v65 * v70) + v61 * (v62 * v72 - v64 * v70));
        p55[11] = v57 * (v58 * (v63 * v73 - v65 * v71) - v59 * (v62 * v73 - v65 * v70) + v61 * (v62 * v71 - v63 * v70));
        p55[12] = -v57 * (v58 * (v63 * v72 - v64 * v71) - v59 * (v62 * v72 - v64 * v70) + v60 * (v62 * v71 - v63 * v70));
        p55[13] = -v57 * (v59 * (v64 * v69 - v65 * v68) - v60 * (v63 * v69 - v65 * v67) + v61 * (v63 * v68 - v64 * v67));
        p55[14] = v57 * (v58 * (v64 * v69 - v65 * v68) - v60 * (v62 * v69 - v65 * v66) + v61 * (v62 * v68 - v64 * v66));
        p55[15] = -v57 * (v58 * (v63 * v69 - v65 * v67) - v59 * (v62 * v69 - v65 * v66) + v61 * (v62 * v67 - v63 * v66));
        p55[16] = v57 * (v58 * (v63 * v68 - v64 * v67) - v59 * (v62 * v68 - v64 * v66) + v60 * (v62 * v67 - v63 * v66));
    end;

    return v56;
end;

function u43.Prepend(p74, p75) -- Line: 183
    local v76 = p75[1];
    local v77 = p75[5];
    local v78 = p75[9];
    local v79 = p75[13];
    local v80 = p75[2];
    local v81 = p75[6];
    local v82 = p75[10];
    local v83 = p75[14];
    local v84 = p75[3];
    local v85 = p75[7];
    local v86 = p75[11];
    local v87 = p75[15];
    local v88 = p75[4];
    local v89 = p75[8];
    local v90 = p75[12];
    local v91 = p75[16];
    local v92 = p74[1];
    local v93 = p74[5];
    local v94 = p74[9];
    local v95 = p74[13];
    local v96 = p74[2];
    local v97 = p74[6];
    local v98 = p74[10];
    local v99 = p74[14];
    local v100 = p74[3];
    local v101 = p74[7];
    local v102 = p74[11];
    local v103 = p74[15];
    local v104 = p74[4];
    local v105 = p74[8];
    local v106 = p74[12];
    local v107 = p74[16];
    p74[1] = v76 * v92 + v80 * v93 + v84 * v94 + v88 * v95;
    p74[2] = v76 * v96 + v80 * v97 + v84 * v98 + v88 * v99;
    p74[3] = v76 * v100 + v80 * v101 + v84 * v102 + v88 * v103;
    p74[4] = v76 * v104 + v80 * v105 + v84 * v106 + v88 * v107;
    p74[5] = v77 * v92 + v81 * v93 + v85 * v94 + v89 * v95;
    p74[6] = v77 * v96 + v81 * v97 + v85 * v98 + v89 * v99;
    p74[7] = v77 * v100 + v81 * v101 + v85 * v102 + v89 * v103;
    p74[8] = v77 * v104 + v81 * v105 + v85 * v106 + v89 * v107;
    p74[9] = v78 * v92 + v82 * v93 + v86 * v94 + v90 * v95;
    p74[10] = v78 * v96 + v82 * v97 + v86 * v98 + v90 * v99;
    p74[11] = v78 * v100 + v82 * v101 + v86 * v102 + v90 * v103;
    p74[12] = v78 * v104 + v82 * v105 + v86 * v106 + v90 * v107;
    p74[13] = v79 * v92 + v83 * v93 + v87 * v94 + v91 * v95;
    p74[14] = v79 * v96 + v83 * v97 + v87 * v98 + v91 * v99;
    p74[15] = v79 * v100 + v83 * v101 + v87 * v102 + v91 * v103;
    p74[16] = v79 * v104 + v83 * v105 + v87 * v106 + v91 * v107;
end;

function u43.PrependRotation(p108, p109, p110, p111) -- Line: 215
    -- upvalues: u43 (copy)
    local AxisRotation = u43.getAxisRotation(p110.X, p110.Y, p110.Z, p109);

    if p111 then
        u43.AppendTranslation(AxisRotation, p111.X, p111.Y, p111.Z);
    end;

    u43.Prepend(p108, AxisRotation);
end;

function u43.PrependScale(p112, p113, p114, p115) -- Line: 231
    -- upvalues: u43 (copy)
    u43.Prepend(p112, {
        p113,
        0,
        0,
        0,
        0,
        p114,
        0,
        0,
        0,
        0,
        p115,
        0,
        0,
        0,
        0,
        1
    });
end;

function u43.PrependTranslation(p116, p117, p118, p119) -- Line: 238
    -- upvalues: u43 (copy)
    local v120 = u43.new();
    u43.SetPosition(v120, (Vector3.new(p117, p118, p119)));
    u43.Prepend(p116, v120);
end;

function u43.FromCFrame(p121) -- Line: 248
    local Components, v122, v123, v124, v125, v126, v127, v128, v129, v130, v131, v132 = p121:GetComponents();

    return {
        v124,
        v125,
        v126,
        1,
        v127,
        v128,
        v129,
        1,
        v130,
        v131,
        v132,
        1,
        Components,
        v122,
        v123,
        1
    };
end;

function u43.ToCFrame(p133) -- Line: 280
    return CFrame.new(p133[13], p133[14], p133[15], p133[1], p133[2], p133[3], p133[5], p133[6], p133[7], p133[9], p133[10], p133[11]);
end;

function u43.GetAxisRotation(p134, p135, p136, p137) -- Line: 293
    -- upvalues: u43 (copy)
    local v138 = u43.new();
    local v139 = {
        x = p134,
        y = p135,
        z = p136
    };
    local v140 = -p137 * 0.017453292519943295;
    local math_cos_ret = math.cos(v140);
    local math_sin_ret = math.sin(v140);
    local v141 = 1 - math_cos_ret;
    v138[1] = math_cos_ret + v139.x * v139.x * v141;
    v138[6] = math_cos_ret + v139.y * v139.y * v141;
    v138[11] = math_cos_ret + v139.z * v139.z * v141;
    local v142 = v139.x * v139.y * v141;
    local v143 = v139.z * math_sin_ret;
    v138[5] = v142 + v143;
    v138[2] = v142 - v143;
    local v144 = v139.x * v139.z * v141;
    local v145 = v139.y * math_sin_ret;
    v138[9] = v144 - v145;
    v138[3] = v144 + v145;
    local v146 = v139.y * v139.z * v141;
    local v147 = v139.x * math_sin_ret;
    v138[10] = v146 + v147;
    v138[7] = v146 - v147;

    return v138;
end;

return u43;