.pragma library

function boolean(value, fallback) {
    if (value === true || value === "true")
        return true;

    if (value === false || value === "false")
        return false;

    return fallback;
}

function integer(value, fallback, min, max) {
    if (value === undefined || value === null ||
        String(value).trim() === "")
        return fallback;

    var result = Number(value);

    if (!isFinite(result))
        return fallback;

    if (Math.floor(result) !== result)
        return fallback;

    if (result < min || result > max)
        return fallback;

    return result;
}

function string(value, fallback) {
    if (typeof value !== "string")
        return fallback;

    if (value.trim().length === 0)
        return fallback;

    return value;
}

function color(value, fallback) {
    if (typeof value !== "string")
        return fallback;

    if (!/^#[0-9a-fA-F]{6}$/.test(value))
        return fallback;

    return value;
}

function enumeration(value, fallback, allowed) {
    if (allowed.indexOf(value) === -1)
        return fallback;

    return value;
}
