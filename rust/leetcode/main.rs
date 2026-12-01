use std::cmp::Ordering;
use std::collections::HashMap;
use std::collections::HashSet;

pub struct Solution {}

#[allow(clippy::cast_sign_loss)]
#[allow(clippy::must_use_candidate)]
#[allow(clippy::needless_pass_by_value)]
#[allow(clippy::cast_possible_truncation)]
impl Solution {
    /// 1: <https://leetcode.com/problems/two-sum/description/>
    pub fn two_sum(nums: Vec<i32>, target: i32) -> Vec<i32> {
        let mut ns = HashMap::<usize, &i32>::from_iter(nums.iter().enumerate());
        for n in nums {
            if ns.contains_key(k)
        }
        vec![0, 1]
    }

    /// 49: <https://leetcode.com/problems/group-anagrams/description/>
    pub fn group_anagrams(strs: Vec<String>) -> Vec<Vec<String>> {
        let mut h: HashMap<_, Vec<String>> = HashMap::with_capacity(strs.len());
        for s in strs {
            let mut key = [0u8; 26];
            for &b in s.as_bytes() {
                key[(b - b'a') as usize] += 1;
            }
            h.entry(key).or_default().push(s.clone());
        }
        h.into_values().collect()
    }

    /// 125: <https://leetcode.com/problems/valid-palindrome/description/>
    pub fn is_palindrome(s: String) -> bool {
        let sl = s
            .to_lowercase()
            .chars()
            .filter(|x| x.is_alphabetic() || x.is_ascii_digit())
            .collect::<String>();
        sl == sl.chars().rev().collect::<String>()
    }
    /// 153: <https://leetcode.com/problems/find-minimum-in-rotated-sorted-array/description/>
    pub fn find_min(nums: Vec<i32>) -> i32 {
        let mut a = 0;
        let mut b = nums.len() - 1;
        let mut m = usize::midpoint(a, b);
        while a <= b {
            m = usize::midpoint(a, b);
            if nums[b] <= nums[m] {
                a = m + 1;
            } else if nums[m] < nums[b] {
                b = m;
            }
        }
        nums[m]
    }

    /// 217: <https://leetcode.com/problems/contains-duplicate/description/>
    pub fn contains_duplicate(nums: Vec<i32>) -> bool {
        nums.len() != HashSet::<i32>::from_iter(nums).len()
    }

    /// 242: <https://leetcode.com/problems/valid-anagram/description/>
    pub fn is_anagram(s: String, t: String) -> bool {
        let mut s = s.chars().collect::<Vec<char>>();
        let mut t = t.chars().collect::<Vec<char>>();
        s.sort_unstable();
        t.sort_unstable();
        s == t
    }

    /// 283: <https://leetcode.com/problems/move-zeroes/description/>
    pub fn move_zeroes(nums: &mut Vec<i32>) {
        let mut c = 0;
        for i in 0..nums.len() {
            if nums[i - c] == 0 {
                nums.remove(i - c);
                c += 1;
                nums.push(0);
            }
        }
    }

    /// 392: <https://leetcode.com/problems/is-subsequence/description/>
    pub fn is_subsequence(s: String, t: String) -> bool {
        let (mut i, mut j) = (0, 0);
        let s_chars: Vec<char> = s.chars().collect();
        let t_chars: Vec<char> = t.chars().collect();

        while i < s.len() && j < t.len() {
            if s_chars[i] == t_chars[j] {
                i += 1;
            }
            j += 1;
        }
        i == s.len()
    }

    /// 771: <https://leetcode.com/problems/jewels-and-stones/description/>
    pub fn num_jewels_in_stones(jewels: String, stones: String) -> i32 {
        let j = jewels.chars().collect::<HashSet<_>>();
        stones
            .chars()
            .filter(|x| j.contains(x))
            .count()
            .cast_signed() as i32
    }

    /// 1021: <https://leetcode.com/problems/remove-outermost-parentheses/description/?envType=daily-question&envId=2026-10-08>
    pub fn remove_outer_parentheses(s: String) -> String {
        let mut n = 0;
        s.chars()
            .filter(|x| {
                if *x == '(' {
                    n += 1;
                    n > 1
                } else {
                    n -= 1;
                    n > 0
                }
            })
            .collect()
    }

    /// 1614: <https://leetcode.com/problems/maximum-nesting-depth-of-the-parentheses/description/>
    pub fn max_depth(s: String) -> i32 {
        let mut i = 0;
        let mut m = 0;
        for c in s.as_bytes() {
            if *c == b'(' {
                i += 1;
                m = if i > m { i } else { m };
            } else if *c == b')' {
                i -= 1;
            }
        }
        m
    }

    /// 1512: <https://leetcode.com/problems/number-of-good-pairs/description/>
    pub fn num_identical_pairs(nums: Vec<i32>) -> i32 {
        let mut h: HashMap<_, i32> = HashMap::with_capacity(nums.len());
        let mut s = i32::default();
        for n in nums {
            let v = h.entry(n).or_insert(0);
            s += *v;
            *v += 1;
        }
        s
    }

    /// 1689: <https://leetcode.com/problems/partitioning-into-minimum-number-of-deci-binary-numbers/description/>
    pub fn min_partitions(n: String) -> i32 {
        n.chars()
            .map(|x| x.to_digit(10).unwrap_or(0))
            .max()
            .unwrap_or(0)
            .cast_signed()
    }

    /// 1807: <https://leetcode.com/problems/evaluate-the-bracket-pairs-of-a-string/description/>
    pub fn evaluate(s: String, knowledge: Vec<Vec<String>>) -> String {
        let dict = knowledge
            .iter()
            .map(|x| (x[0].chars().collect::<Vec<char>>(), x[1].clone()))
            .collect::<HashMap<Vec<char>, String>>();
        let mut ss = Vec::<char>::new();
        let mut key = Vec::<char>::new();
        let mut b = false;

        for c in s.chars() {
            match (c, b) {
                ('(', false) => {
                    // start = i;
                    b = true;
                }
                (')', true) => {
                    match dict.get(&key) {
                        Some(v) => ss.extend_from_slice(&v.chars().collect::<Vec<char>>()),
                        _ => ss.push('?'),
                    }
                    key = Vec::<char>::new();
                    b = false;
                }
                (_, false) => ss.push(c),
                (_, true) => key.push(c),
            }
        }
        ss.iter().collect()
    }

    /// 1920: <https://leetcode.com/problems/build-array-from-permutation/description/>
    pub fn build_array(nums: Vec<i32>) -> Vec<i32> {
        nums.clone()
            .into_iter()
            .map(|x| nums[x.cast_unsigned() as usize])
            .collect()
    }

    /// 1929: <https://leetcode.com/problems/concatenation-of-array/description/>
    pub fn get_concatenation(nums: Vec<i32>) -> Vec<i32> {
        nums.repeat(2)
    }

    /// 2011: <https://leetcode.com/problems/final-value-of-variable-after-performing-operations/description/>
    pub fn final_value_after_operations(operations: Vec<String>) -> i32 {
        operations
            .iter()
            .map(|x| if x.as_bytes()[1] == b'+' { 1 } else { -1 })
            .sum()
    }

    /// 2089: <https://leetcode.com/problems/find-target-indices-after-sorting-array/description/>
    pub fn target_indices(nums: Vec<i32>, target: i32) -> Vec<i32> {
        let mut pre = 0;
        let mut eq = 0;
        for n in nums {
            if n == target {
                eq += 1;
            } else if n < target {
                pre += 1;
            }
        }
        (pre..(pre + eq)).collect()
    }

    /// 2161: <https://leetcode.com/problems/partition-array-according-to-given-pivot/description/>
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

    /// 2778: <https://leetcode.com/problems/sum-of-squares-of-special-elements/description/>
    pub fn sum_of_squares(nums: Vec<i32>) -> i32 {
        let n = nums.len();
        nums.iter()
            .enumerate()
            .filter_map(|(i, num)| {
                if n.is_multiple_of(i + 1) {
                    Some(num * num)
                } else {
                    None
                }
            })
            .sum()
    }

    /// 2894: <https://leetcode.com/problems/divisible-and-non-divisible-sums-difference/description/>
    pub fn difference_of_sums(n: i32, m: i32) -> i32 {
        (1..=n).map(|x| if x % m == 0 { -x } else { x }).sum()
    }

    /// 2913: <https://leetcode.com/problems/subarrays-distinct-element-sum-of-squares-i/description/>
    pub fn sum_counts(nums: Vec<i32>) -> i32 {
        let n = nums.len();
        let mut s = 0;
        for i in 0..n {
            let mut ss = HashSet::<&i32>::new();
            for uh in nums.iter().take(n).skip(i) {
                ss.replace(uh);
                s += ss.len().pow(2);
            }
        }
        s.cast_signed() as i32
    }

    /// 3110: <https://leetcode.com/problems/score-of-a-string/description/>
    pub fn score_of_string(s: String) -> i32 {
        s.chars()
            .zip(s.chars().skip(1))
            .map(|x| (x.0 as i32 - x.1 as i32).abs())
            .sum()
    }

    /// 3190: <https://leetcode.com/problems/find-minimum-operations-to-make-all-elements-divisible-by-three/description/>
    pub fn minimum_operations(nums: Vec<i32>) -> i32 {
        nums.iter().map(|x| i32::from(x % 3 != 0)).sum()
    }

    /// 3289: <https://leetcode.com/problems/the-two-sneaky-numbers-of-digitville/description/>
    pub fn get_sneaky_numbers(nums: Vec<i32>) -> Vec<i32> {
        let mut r = Vec::<i32>::new();
        let mut h = nums.iter().collect::<HashSet<_>>();
        for n in &nums {
            if h.contains(&n) {
                h.remove(&n);
            } else {
                r.push(*n);
                if r.len() == 2 {
                    return r;
                }
            }
        }
        r
    }

    /// 3300: <https://leetcode.com/problems/minimum-element-after-replacement-with-digit-sum/description/>
    pub fn min_element(nums: Vec<i32>) -> i32 {
        nums.iter()
            .map(|x| x % 10 + x / 10 % 10 + x / 100 % 10 + x / 1000 % 10 + x / 10000 % 10)
            .min()
            .unwrap_or(0)
    }

    /// 3467: <https://leetcode.com/problems/transform-array-by-parity/description/>
    pub fn transform_array(nums: Vec<i32>) -> Vec<i32> {
        let mut o = nums.iter().map(|x| x & 1).collect::<Vec<_>>();
        o.sort_unstable();
        o
    }

    /// 3498: <https://leetcode.com/problems/reverse-degree-of-a-string/description/>
    pub fn reverse_degree(s: String) -> i32 {
        s.chars()
            .zip(1..)
            .map(|x| -(x.0 as i32 - 123) * x.1)
            .sum::<i32>()
    }

    /// 3512: <https://leetcode.com/problems/minimum-operations-to-make-array-sum-divisible-by-k/description/>
    pub fn min_operations(nums: Vec<i32>, k: i32) -> i32 {
        nums.iter().sum::<i32>() % k
    }

    /// 3550: <https://leetcode.com/problems/smallest-index-with-digit-sum-equal-to-index/description/>
    pub fn smallest_index(nums: Vec<i32>) -> i32 {
        for (i, n) in nums.iter().enumerate() {
            let mut sum = usize::default();
            let mut n = *n;
            while n > 0 {
                sum += (n % 10).cast_unsigned() as usize;
                n /= 10;
            }
            if i == sum {
                return i.cast_signed() as i32;
            }
        }
        -1
    }

    /// 3668: <https://leetcode.com/problems/restore-finishing-order/description/>
    pub fn recover_order(order: Vec<i32>, friends: Vec<i32>) -> Vec<i32> {
        let f: HashSet<i32> = HashSet::from_iter(friends);
        order.into_iter().filter(|x| f.contains(x)).collect()
    }

    /// 3701: <https://leetcode.com/problems/compute-alternating-sum/description/>
    pub fn alternating_sum(nums: Vec<i32>) -> i32 {
        nums.chunks(2).map(|x| x[0] - x.get(1).unwrap_or(&0)).sum()
    }

    /// 3838: <https://leetcode.com/problems/weighted-word-mapping/description/>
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

    /// 3898: <https://leetcode.com/problems/find-the-degree-of-each-vertex/description/>
    pub fn find_degrees(matrix: Vec<Vec<i32>>) -> Vec<i32> {
        matrix.iter().map(|x| x.iter().sum()).collect()
    }

    /// 3925: <https://leetcode.com/problems/concatenate-array-with-reverse/description/>
    pub fn concat_with_reverse(nums: Vec<i32>) -> Vec<i32> {
        let n = nums.len();
        (0..2 * n)
            .map(|x| nums[if x < n { x } else { 2 * n - x - 1 }])
            .collect()
    }

    /// 3945: <https://leetcode.com/problems/digit-frequency-score/description/>
    pub fn digit_frequency_score(n: i32) -> i32 {
        n.to_string()
            .chars()
            .map(|x| x.to_digit(10).unwrap_or(0).cast_signed())
            .sum()
    }
}

fn main() {}

#[cfg(test)]
mod tests {
    use crate::Solution as s;

    #[test]
    fn alternating_sum() {
        assert_eq!(s::alternating_sum(vec![1, 3, 5, 7]), -4);
        assert_eq!(s::alternating_sum(vec![100]), 100);

        assert_eq!(
            s::alternating_sum(vec![
                100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1,
                100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1,
                100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1,
                100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1,
                100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100, 1, 100
            ]),
            4951
        );
    }
    #[test]
    fn misc() {
        assert_eq!(s::reverse_degree("abc".to_string()), 148);
        assert_eq!(s::get_concatenation(vec![1, 2, 3]), vec![1, 2, 3, 1, 2, 3]);
        assert!(s::is_subsequence("abc".to_string(), "ahbgdc".to_string()));
    }
}
