use std::cmp::Ordering;
use std::collections::HashMap;
use std::collections::HashSet;

pub struct Solution {}

impl Solution {
    /// 49: https://leetcode.com/problems/group-anagrams/description/
    pub fn group_anagrams(strs: Vec<String>) -> Vec<Vec<String>> {
        let mut h: HashMap<_, Vec<String>> = HashMap::with_capacity(strs.len());
        for s in strs {
            let mut key = [0u8; 26];
            for &b in s.as_bytes() {
                key[(b - b'a') as usize] += 1;
            }
            h.entry(key).or_default().push(s.to_string());
        }
        h.into_values().collect()
    }

    /// 125: https://leetcode.com/problems/valid-palindrome/description/
    pub fn is_palindrome(s: String) -> bool {
        let sl = s
            .to_lowercase()
            .chars()
            .filter(|x| x.is_alphabetic() || x.is_ascii_digit())
            .collect::<String>();
        sl == sl.chars().rev().collect::<String>()
    }

    /// 217: https://leetcode.com/problems/contains-duplicate/description/
    pub fn contains_duplicate(nums: Vec<i32>) -> bool {
        nums.len() != HashSet::<i32>::from_iter(nums).len()
    }

    /// 242: https://leetcode.com/problems/valid-anagram/description/
    pub fn is_anagram(s: String, t: String) -> bool {
        let mut s = s.chars().collect::<Vec<char>>();
        let mut t = t.chars().collect::<Vec<char>>();
        s.sort();
        t.sort();
        s == t
    }

    /// 1689: https://leetcode.com/problems/partitioning-into-minimum-number-of-deci-binary-numbers/description/
    pub fn min_partitions(n: String) -> i32 {
        n.chars().map(|x| x.to_digit(10).unwrap()).max().unwrap() as i32
    }

    /// 1920: https://leetcode.com/problems/build-array-from-permutation/description/
    pub fn build_array(nums: Vec<i32>) -> Vec<i32> {
        nums.clone().into_iter().map(|x| nums[x as usize]).collect()
    }

    /// 1929: https://leetcode.com/problems/concatenation-of-array/description/
    pub fn get_concatenation(nums: Vec<i32>) -> Vec<i32> {
        nums.repeat(2)
    }

    /// 2011: https://leetcode.com/problems/final-value-of-variable-after-performing-operations/description/
    pub fn final_value_after_operations(operations: Vec<String>) -> i32 {
        operations
            .iter()
            .map(|x| {
                if x.chars().nth(1).unwrap() == '+' {
                    1
                } else {
                    -1
                }
            })
            .sum()
    }

    /// 2161: https://leetcode.com/problems/partition-array-according-to-given-pivot/description/
    pub fn pivot_array(nums: Vec<i32>, pivot: i32) -> Vec<i32> {
        let mut l = Vec::new();
        let mut c = Vec::new();
        let mut r = Vec::new();
        for n in nums {
            match n.cmp(&pivot) {
                Ordering::Less => l.push(n),
                Ordering::Equal => c.push(n),
                Ordering::Greater => r.push(n),
            }
        }

        l.append(&mut c);
        l.append(&mut r);
        l
    }

    /// 2894: https://leetcode.com/problems/divisible-and-non-divisible-sums-difference/description/
    pub fn difference_of_sums(n: i32, m: i32) -> i32 {
        (1..=n).map(|x| if x % m == 0 { -x } else { x }).sum()
    }

    /// 3110: https://leetcode.com/problems/score-of-a-string/description/
    pub fn score_of_string(s: String) -> i32 {
        s.chars()
            .zip(s.chars().skip(1))
            .map(|x| (x.0 as i32 - x.1 as i32).abs())
            .sum()
    }

    /// 3190: https://leetcode.com/problems/find-minimum-operations-to-make-all-elements-divisible-by-three/description/
    pub fn minimum_operations(nums: Vec<i32>) -> i32 {
        nums.iter().map(|x| if x % 3 == 0 { 0 } else { 1 }).sum()
    }

    /// 3498: https://leetcode.com/problems/reverse-degree-of-a-string/description/
    pub fn reverse_degree(s: String) -> i32 {
        s.chars()
            .zip(1..)
            .map(|x| -(x.0 as i32 - 123) * x.1)
            .sum::<i32>()
    }

    /// 3512: https://leetcode.com/problems/minimum-operations-to-make-array-sum-divisible-by-k/description/
    pub fn min_operations(nums: Vec<i32>, k: i32) -> i32 {
        nums.iter().sum::<i32>() % k
    }

    /// 3668: https://leetcode.com/problems/restore-finishing-order/description/
    pub fn recover_order(order: Vec<i32>, friends: Vec<i32>) -> Vec<i32> {
        let f: HashSet<i32> = HashSet::from_iter(friends);
        order.into_iter().filter(|x| f.contains(x)).collect()
    }

    /// 3838: https://leetcode.com/problems/weighted-word-mapping/description/
    pub fn map_word_weights(words: Vec<String>, weights: Vec<i32>) -> String {
        words
            .iter()
            .map(|word| {
                122 - (word
                    .chars()
                    .map(|ch| weights[ch as usize - 97])
                    .sum::<i32>()
                    % 26) as u8
            } as char)
            .collect()
    }

    /// 3898: https://leetcode.com/problems/find-the-degree-of-each-vertex/description/
    pub fn find_degrees(matrix: Vec<Vec<i32>>) -> Vec<i32> {
        matrix.iter().map(|x| x.iter().sum()).collect()
    }

    /// 3925: https://leetcode.com/problems/concatenate-array-with-reverse/description/
    pub fn concat_with_reverse(nums: Vec<i32>) -> Vec<i32> {
        let n = nums.len();
        (0..2 * n)
            .map(|x| nums[if x < n { x } else { 2 * n - x - 1 }])
            .collect()
    }

    /// 3945: https://leetcode.com/problems/digit-frequency-score/description/
    pub fn digit_frequency_score(n: i32) -> i32 {
        n.to_string()
            .chars()
            .map(|x| x.to_digit(10).unwrap() as i32)
            .sum()
    }
}

fn main() {}

#[cfg(test)]
mod tests {
    use crate::Solution as s;

    #[test]
    fn misc() {
        assert_eq!(s::reverse_degree("abc".to_string()), 148);
        assert_eq!(s::get_concatenation(vec![1, 2, 3]), vec![1, 2, 3, 1, 2, 3]);
    }
}
