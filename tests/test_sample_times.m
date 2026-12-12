function tests = test_sample_times
    tests = functiontests(localfunctions);
end

function testInteriorMissingSample(testCase)
    t = seconds((0:6)');
    Acceleration = [1; 1; NaN; 1; 1; 1; 1];
    RR = compute_rr_from_tt(timetable(t, Acceleration));
    verifyEqual(testCase, RR.Properties.RowTimes, t([1 2 4 5 6 7]));
end

function testCompleteInput(testCase)
    t = seconds((0:6)');
    Acceleration = ones(size(t));
    RR = compute_rr_from_tt(timetable(t, Acceleration));
    verifyEqual(testCase, RR.Properties.RowTimes, t);
    verifyEqual(testCase, RR.Velocity, (1:7)', 'AbsTol', 1e-12);
end
