use std::collections::HashSet;

use itertools::Itertools;

fn main() {
    let input = include_str!("../../inputs/input.txt");
    let result = solution(input);
    dbg!(result);
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
struct Cell {
    row: isize,
    col: isize,
}

fn solution(input: &str) -> usize {
    let input = input.trim();

    let output = input
        .lines()
        .enumerate()
        .flat_map(move |(row, line)| {
            line.trim()
                .chars()
                .enumerate()
                .filter_map(move |(col, cell)| match cell {
                    '#' => Some(Cell {
                        row: row as isize,
                        col: col as isize,
                    }),
                    '.' => None,
                    _ => unreachable!(),
                })
        })
        .collect::<Vec<_>>();

    let points = output.iter().collect::<HashSet<_>>();

    let mut count = 0;

    for (row, chunk) in &output.iter().chunk_by(|cell| cell.row) {
        for [a, b] in chunk.array_combinations() {
            let size = (b.col - a.col).abs();

            let a_exists = points.contains(&Cell {
                col: a.col,
                row: row + size,
            });

            let b_exists = points.contains(&Cell {
                col: b.col,
                row: row + size,
            });

            if a_exists && b_exists {
                count += 1;
            }
        }
    }

    count
}
