use std::collections::HashSet;

use advent_of_code_2026::Solution;

type Coord = (i32, i32);

pub struct Day3 {
    pub input: String,
}

impl Day3 {
    fn get_grid_info(&self) -> (HashSet<Coord>, i32, i32) {
        let mut tree_coords = HashSet::new();
        let mut max_row = 0;
        let mut max_col = 0;

        for (y, line) in self.input.lines().enumerate() {
            if line.is_empty() {
                break;
            }
            for (x, c) in line.bytes().enumerate() {
                max_row = y as i32 + 1;
                max_col= max_col.max(line.len() as i32);

                if c == b'#' {
                    tree_coords.insert((x as i32, y as i32));
                }
            }
        }

        (tree_coords, max_row, max_col)
    }
}

impl Solution for Day3 {
    fn part1(&self) -> String {
        let mut squares = 0;
        let (tree_coords, rows, cols) = self.get_grid_info();

        for &(x, y) in tree_coords.iter() {
            for diff in 1..(rows - y).min(cols - x) {
                if tree_coords.contains(&(x + diff, y))
                    && tree_coords.contains(&(x, y + diff))
                    && tree_coords.contains(&(x + diff, y + diff))
                {
                    squares += 1;
                }
            }
        }

        squares.to_string()
    }

    fn part2(&self) -> String {
        let mut squares = 0;
        let (tree_coords, _, _) = self.get_grid_info();

        for a in tree_coords.iter() {
            for b in tree_coords.iter() {
                if a >= b {
                    continue;
                }

                let (dx, dy) = (a.0 - b.0, a.1 - b.1);
                let p1 = (a.0 - dy, a.1 + dx);
                let p2 = (b.0 - dy, b.1 + dx);

                if tree_coords.contains(&p1) && tree_coords.contains(&p2) {
                    squares += 1;
                }
            }
        }

        // For every pair of coords, we double count the squares
        (squares / 2).to_string()
    }
}
