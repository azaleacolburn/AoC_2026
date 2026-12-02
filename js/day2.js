let map = {
    r: 0,
    o: 1,
    y: 2,
    g: 3,
    b: 4,
    v: 5,
};

function distance(current_char, next_char) {
    let current = map[current_char];
    let next = map[next_char];

    if (next > current) {
        return next - current;
    } else {
        return 6 - current + next;
    }
}

function part1() {
    let current = "r";
    let total = 0;
    let program = lines[0];

    for (const next of program) {
        total += distance(current, next);
        current = next;
    }

    return total;
}

function part2() {
    let count = {
        r: 0,
        v: 0,
        b: 0,
        g: 0,
        y: 0,
        o: 0,
    };
    let total_distance = 0;
    let program = lines[0];

    for (const c of program) {
        count[c]++;
    }

    let last = "r";
    for (let [c, n] of Object.entries(count)) {
        for (let idx = 0; idx < n; idx++) {
            total_distance += distance(last, c);
        }
    }

    return total_distance;
}
