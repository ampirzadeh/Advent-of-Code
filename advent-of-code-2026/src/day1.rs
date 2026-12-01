use std::collections::HashMap;

use advent_of_code_2026::Solution;
use itertools::Itertools;

pub struct Day1 {
    pub input: String,
}

impl Day1 {}

impl Solution for Day1 {
    fn part1(&self) -> String {
        let mut d: HashMap<&str, u32> = HashMap::new();

        for line in self.input.lines() {
            if line.is_empty() {
                break;
            }
            *d.entry(line).or_insert(0) += 1;
        }

        d.iter()
            .k_largest_by_key(3, |a| a.1)
            .map(|a| a.0.parse::<u32>().unwrap())
            .product::<u32>()
            .to_string()
    }

    fn part2(&self) -> String {
        let mut d: HashMap<&str, u32> = HashMap::new();

        for line in self.input.lines() {
            if line.is_empty() {
                break;
            }
            *d.entry(line).or_insert(0) += 1;
        }

        d.iter()
            .k_smallest_by_key(3, |a| a.1)
            .map(|a| a.0.parse::<u32>().unwrap())
            .product::<u32>()
            .to_string()
    }
}
