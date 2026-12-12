use std::collections::HashMap;

fn main() {
    let input = include_str!("../../inputs/input.txt");
    let result = solution(input);
    dbg!(result);
}

fn solution(input: &str) -> u32 {
    let mut counts = input
        .lines()
        .map(|line| line.parse::<u32>().unwrap())
        .fold(HashMap::<u32, usize>::default(), |mut acc, id| {
            acc.entry(id)
                .and_modify(|count| {
                    *count += 1;
                })
                .or_insert(1);
            acc
        })
        .into_iter()
        .collect::<Vec<_>>();

    counts.sort_by_key(|(_, val)| *val);

    let result = &&counts[(counts.len() - 3)..counts.len()]
        .iter()
        .map(|(key, _)| *key)
        .product::<u32>();

    **result
}

#[cfg(test)]
mod tests {
    use crate::solution;

    #[test]
    fn example() {
        let input = include_str!("../../inputs/example.txt");
        let result = solution(input);

        assert_eq!(result, 186276);
    }
}
