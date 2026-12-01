/*
 * NOTES:
 * When I actually run a solution in the Firefox development console, it includes this scaffolding code. I simply elided the scaffolding in each solution for brevity and cleanliness.
 * Make sure there's no trailing `#part2` to mess our url concat up
 */
let raw = await fetch(window.location.href + "/input").then((r) => r.text());
let lines = raw.trim().split("\n");

function part1() {}
function part2() {}

let ans = part1();
console.log("Answer: ", ans);
copy(ans);
