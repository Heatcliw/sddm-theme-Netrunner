.pragma library

var Codes = [
    "1C",
    "55",
    "7A",
    "BD",
    "E9",
    "FF"
];

function randomInt(min, max) {
    return Math.floor(
        Math.random() * (max - min + 1)
    ) + min;
}

function randomCode() {
    return Codes[randomInt(0, Codes.length - 1)];
}

function generateMatrix(rows, columns) {
    var matrix = [];

    for (var row = 0; row < rows; row++) {
        var line = [];

        for (var column = 0; column < columns; column++) {
            line.push(randomCode());
        }

        matrix.push(line);
    }

    return matrix;
}
