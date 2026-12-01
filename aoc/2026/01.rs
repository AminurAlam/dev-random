use std::collections::HashMap;

fn main() {
    let data: Vec<usize> = std::fs::read_to_string("01.txt")
        .unwrap()
        .split('\n')
        .filter_map(|x| x.parse::<usize>().ok())
        .collect();

    let mut counter = HashMap::<usize, usize>::new();
    for n in data {
        counter.entry(n).and_modify(|x| *x += 1).or_insert(1);
    }

    let mut v: Vec<(&usize, &usize)> = counter.iter().collect();

    v.sort_unstable_by_key(|x| x.1);
    println!(
        "part 1: {:?}",
        v.get(v.len() - 3..)
            .unwrap()
            .iter()
            .fold(1, |init, x| init * x.0)
    );
    println!(
        "part 2: {:?}",
        v.get(0..3).unwrap().iter().fold(1, |init, x| init * x.0)
    );
}
