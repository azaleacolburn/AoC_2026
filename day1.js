function solveWithOrder(sortBy) {
    let map = new Map();
    lines.forEach((id) => map.set(id, (map.get(id) ?? 0) + 1));

    let sorted = [...map.entries()].sort(sortBy).map((item) => +item[0]);

    return sorted[0] * sorted[1] * sorted[2];
}

function part1() {
    return solveWithOrder((a, b) => b[1] - a[1]);
}

function part2() {
    return solveWithOrder((a, b) => a[1] - b[1]);
}
