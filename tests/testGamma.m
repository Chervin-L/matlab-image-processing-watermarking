function tests = testGamma
tests = functiontests(localfunctions);
end

function setupOnce(testCase)
root = fileparts(fileparts(mfilename('fullpath')));
testCase.applyFixture(matlab.unittest.fixtures.PathFixture(fullfile(root, 'GUI code')));
end

function testColor(testCase)
% Include pure green and blue: a red-only lookup would lose both.
rgb = uint8(cat(3, [0 0 255; 218 40 128], [0 255 255; 213 180 128], ...
                   [255 0 255; 35 90 128]));
% V^3 scales each original channel by V^2 without changing their ratios.
I = im2double(rgb);
expected = im2uint8(I .* max(I, [], 3).^2);
checkCallback(testCase, rgb, expected);
end

function testGrayscale(testCase)
gray = reshape(uint8(0:255), 16, 16);
checkCallback(testCase, gray, uint8(double(gray).^3 / 255^2));
end

function checkCallback(testCase, original, expected)
fig = figure('Visible', 'off');
testCase.addTeardown(@delete, fig);
handles.g2 = axes('Parent', fig);
handles.i = original;
handles.img = original;
test2('change2_Callback', fig, [], handles);
updated = guidata(fig);
testCase.verifyEqual(updated.img, expected);
testCase.verifyEqual(getimage(handles.g2), expected);
testCase.verifyEqual(updated.i, original);
end
