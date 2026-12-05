use std::fs::read_to_string;

#[derive(Hash, PartialEq, Eq)]
struct Point {
    row: usize,
    col: usize,
}

#[derive(PartialEq, Debug)]
enum Cell {
    Empty,
    Tree,
}

impl From<char> for Cell {
    fn from(c: char) -> Self {
        if c == '.' { Self::Empty } else { Self::Tree }
    }
}

fn grid_from_input(input: &str) -> Vec<Vec<Cell>> {
    let mut grid = Vec::new();

    input.lines().for_each(|line| {
        let mut line_vec = Vec::new();
        line.chars().for_each(|c| {
            line_vec.push(c.into());
        });
        grid.push(line_vec);
    });

    grid
}

fn check_square_of_size(grid: &[Vec<Cell>], top_left_corner: &Point, side_len: usize) -> bool {
    let size = grid.len();

    if top_left_corner.row + side_len > size || top_left_corner.col + side_len > size {
        return false;
    }

    grid[top_left_corner.row][top_left_corner.col] == Cell::Tree
        && grid[top_left_corner.row + side_len][top_left_corner.col] == Cell::Tree
        && grid[top_left_corner.row][top_left_corner.col + side_len] == Cell::Tree
        && grid[top_left_corner.row + side_len][top_left_corner.col + side_len] == Cell::Tree
}

fn part1(input: String) -> i32 {
    let grid = grid_from_input(&input);

    let len = grid.len();

    let mut square_count = 0;

    for (row_idx, row) in grid.iter().enumerate() {
        for (col_idx, status) in row.iter().enumerate() {
            if *status == Cell::Empty {
                continue;
            }

            let p = Point {
                row: row_idx,
                col: col_idx,
            };

            let max_side_len = usize::min(len - row_idx, len - col_idx);
            println!("max_side_len: {}", max_side_len);
            for side_len in 1..max_side_len {
                if check_square_of_size(&grid, &p, side_len) {
                    square_count += 1;
                }
            }
        }
    }

    square_count
}

fn part2(input: String) -> () {}

fn main() {
    let input = read_to_string("./inputs/day3.txt").unwrap();
    let answer = part1(input);
    println!("{}", answer);
}
