-- V2_050: LeetCode Hot 100 种子数据。
-- 100 篇题解（27 篇完整 + 72 篇占位 + 1 篇已存在的 LeetCode 20 归并）+ 1 篇置顶索引。
-- 文章统一归入「力扣」专题（slug=leetcode），索引置顶，题目按博客序号 2..101 排序。
-- 幂等：slug 唯一键 + INSERT IGNORE，重复执行不会产生重复文章。

-- 先把旧的 LeetCode 11（早期版本，slug=133785879948）从力扣专题移出，
-- 由本批次的 leetcode-11 作为第 5 题正式版本。
DELETE FROM sr_blog_topic_post
WHERE topic_id = (SELECT id FROM sr_blog_topic WHERE slug = 'leetcode')
  AND post_id = (SELECT id FROM sr_blog_post WHERE slug = '133785879948');

-- 插入全部新文章（slug 唯一，重复执行自动跳过）
INSERT IGNORE INTO sr_blog_post
    (slug, title, summary, body_markdown, status, published_at, pinned, created_by_account_id, updated_by_account_id)
VALUES
    ('leetcode-hot-100', 'LeetCode 热题 100｜题解索引（附全部 100 题跳转）', '力扣热题 100 完整题解索引：按哈希、双指针、滑动窗口、子串、普通数组、矩阵、链表、二叉树、图论、回溯、二分查找、栈、堆、贪心、动态规划等专题收录全部 100 题，点击直达本站对应题解。', '本索引收录力扣（LeetCode）热题 100 的全部题目，按官方专题分组。
每题给出两个入口：**力扣原题**（LeetCode 官方题目页）与**本站题解**（算法解析博客）。
已完成题解为完整文章，尚未完成的题目为占位模板，后续批次会逐步补充完整。

## 哈希

1. 两数之和（LeetCode 1，简单） — [力扣原题](https://leetcode.cn/problems/two-sum/) · [本站题解](/blog/posts/leetcode-1) ✅
2. 字母异位词分组（LeetCode 49，中等） — [力扣原题](https://leetcode.cn/problems/group-anagrams/) · [本站题解](/blog/posts/leetcode-49) ✅
3. 最长连续序列（LeetCode 128，中等） — [力扣原题](https://leetcode.cn/problems/longest-consecutive-sequence/) · [本站题解](/blog/posts/leetcode-128) ✅

## 双指针

4. 移动零（LeetCode 283，简单） — [力扣原题](https://leetcode.cn/problems/move-zeroes/) · [本站题解](/blog/posts/leetcode-283) ✅
5. 盛最多水的容器（LeetCode 11，中等） — [力扣原题](https://leetcode.cn/problems/container-with-most-water/) · [本站题解](/blog/posts/leetcode-11) ✅
6. 三数之和（LeetCode 15，中等） — [力扣原题](https://leetcode.cn/problems/3sum/) · [本站题解](/blog/posts/leetcode-15) ✅
7. 接雨水（LeetCode 42，困难） — [力扣原题](https://leetcode.cn/problems/trapping-rain-water/) · [本站题解](/blog/posts/leetcode-42) ✅

## 滑动窗口

8. 无重复字符的最长子串（LeetCode 3，中等） — [力扣原题](https://leetcode.cn/problems/longest-substring-without-repeating-characters/) · [本站题解](/blog/posts/leetcode-3) ✅
9. 找到字符串中所有字母异位词（LeetCode 438，中等） — [力扣原题](https://leetcode.cn/problems/find-all-anagrams-in-a-string/) · [本站题解](/blog/posts/leetcode-438) ✅

## 子串

10. 和为 K 的子数组（LeetCode 560，中等） — [力扣原题](https://leetcode.cn/problems/subarray-sum-equals-k/) · [本站题解](/blog/posts/leetcode-560) ✅
11. 滑动窗口最大值（LeetCode 239，困难） — [力扣原题](https://leetcode.cn/problems/sliding-window-maximum/) · [本站题解](/blog/posts/leetcode-239) ✅
12. 最小覆盖子串（LeetCode 76，困难） — [力扣原题](https://leetcode.cn/problems/minimum-window-substring/) · [本站题解](/blog/posts/leetcode-76) ✅

## 普通数组

13. 最大子数组和（LeetCode 53，中等） — [力扣原题](https://leetcode.cn/problems/maximum-subarray/) · [本站题解](/blog/posts/leetcode-53) ✅
14. 合并区间（LeetCode 56，中等） — [力扣原题](https://leetcode.cn/problems/merge-intervals/) · [本站题解](/blog/posts/leetcode-56) ✅
15. 轮转数组（LeetCode 189，中等） — [力扣原题](https://leetcode.cn/problems/rotate-array/) · [本站题解](/blog/posts/leetcode-189) ✅
16. 除自身以外数组的乘积（LeetCode 238，中等） — [力扣原题](https://leetcode.cn/problems/product-of-array-except-self/) · [本站题解](/blog/posts/leetcode-238) ✅
17. 缺失的第一个正数（LeetCode 41，困难） — [力扣原题](https://leetcode.cn/problems/first-missing-positive/) · [本站题解](/blog/posts/leetcode-41) ✅

## 矩阵

18. 矩阵置零（LeetCode 73，中等） — [力扣原题](https://leetcode.cn/problems/set-matrix-zeroes/) · [本站题解](/blog/posts/leetcode-73) ✅
19. 螺旋矩阵（LeetCode 54，中等） — [力扣原题](https://leetcode.cn/problems/spiral-matrix/) · [本站题解](/blog/posts/leetcode-54) ✅
20. 旋转图像（LeetCode 48，中等） — [力扣原题](https://leetcode.cn/problems/rotate-image/) · [本站题解](/blog/posts/leetcode-48) ✅
21. 搜索二维矩阵 II（LeetCode 240，中等） — [力扣原题](https://leetcode.cn/problems/search-a-2d-matrix-ii/) · [本站题解](/blog/posts/leetcode-240) ✅

## 链表

22. 相交链表（LeetCode 160，简单） — [力扣原题](https://leetcode.cn/problems/intersection-of-two-linked-lists/) · [本站题解](/blog/posts/leetcode-160) ✅
23. 反转链表（LeetCode 206，简单） — [力扣原题](https://leetcode.cn/problems/reverse-linked-list/) · [本站题解](/blog/posts/leetcode-206) ✅
24. 回文链表（LeetCode 234，简单） — [力扣原题](https://leetcode.cn/problems/palindrome-linked-list/) · [本站题解](/blog/posts/leetcode-234) ✅
25. 环形链表（LeetCode 141，简单） — [力扣原题](https://leetcode.cn/problems/linked-list-cycle/) · [本站题解](/blog/posts/leetcode-141) 🕐
26. 环形链表 II（LeetCode 142，中等） — [力扣原题](https://leetcode.cn/problems/linked-list-cycle-ii/) · [本站题解](/blog/posts/leetcode-142) 🕐
27. 合并两个有序链表（LeetCode 21，简单） — [力扣原题](https://leetcode.cn/problems/merge-two-sorted-lists/) · [本站题解](/blog/posts/leetcode-21) 🕐
28. 两数相加（LeetCode 2，中等） — [力扣原题](https://leetcode.cn/problems/add-two-numbers/) · [本站题解](/blog/posts/leetcode-2) ✅
29. 删除链表的倒数第 N 个结点（LeetCode 19，中等） — [力扣原题](https://leetcode.cn/problems/remove-nth-node-from-end-of-list/) · [本站题解](/blog/posts/leetcode-19) ✅
30. 两两交换链表中的节点（LeetCode 24，中等） — [力扣原题](https://leetcode.cn/problems/swap-nodes-in-pairs/) · [本站题解](/blog/posts/leetcode-24) ✅
31. K 个一组翻转链表（LeetCode 25，困难） — [力扣原题](https://leetcode.cn/problems/reverse-nodes-in-k-group/) · [本站题解](/blog/posts/leetcode-25) 🕐
32. 随机链表的复制（LeetCode 138，中等） — [力扣原题](https://leetcode.cn/problems/copy-list-with-random-pointer/) · [本站题解](/blog/posts/leetcode-138) 🕐
33. 排序链表（LeetCode 148，中等） — [力扣原题](https://leetcode.cn/problems/sort-list/) · [本站题解](/blog/posts/leetcode-148) 🕐
34. 合并 K 个升序链表（LeetCode 23，困难） — [力扣原题](https://leetcode.cn/problems/merge-k-sorted-lists/) · [本站题解](/blog/posts/leetcode-23) 🕐
35. LRU 缓存（LeetCode 146，中等） — [力扣原题](https://leetcode.cn/problems/lru-cache/) · [本站题解](/blog/posts/leetcode-146) 🕐

## 二叉树

36. 二叉树的中序遍历（LeetCode 94，简单） — [力扣原题](https://leetcode.cn/problems/binary-tree-inorder-traversal/) · [本站题解](/blog/posts/leetcode-94) 🕐
37. 二叉树的最大深度（LeetCode 104，简单） — [力扣原题](https://leetcode.cn/problems/maximum-depth-of-binary-tree/) · [本站题解](/blog/posts/leetcode-104) 🕐
38. 翻转二叉树（LeetCode 226，简单） — [力扣原题](https://leetcode.cn/problems/invert-binary-tree/) · [本站题解](/blog/posts/leetcode-226) 🕐
39. 对称二叉树（LeetCode 101，简单） — [力扣原题](https://leetcode.cn/problems/symmetric-tree/) · [本站题解](/blog/posts/leetcode-101) 🕐
40. 二叉树的直径（LeetCode 543，简单） — [力扣原题](https://leetcode.cn/problems/diameter-of-binary-tree/) · [本站题解](/blog/posts/leetcode-543) 🕐
41. 二叉树的层序遍历（LeetCode 102，中等） — [力扣原题](https://leetcode.cn/problems/binary-tree-level-order-traversal/) · [本站题解](/blog/posts/leetcode-102) 🕐
42. 将有序数组转换为二叉搜索树（LeetCode 108，简单） — [力扣原题](https://leetcode.cn/problems/convert-sorted-array-to-binary-search-tree/) · [本站题解](/blog/posts/leetcode-108) 🕐
43. 验证二叉搜索树（LeetCode 98，中等） — [力扣原题](https://leetcode.cn/problems/validate-binary-search-tree/) · [本站题解](/blog/posts/leetcode-98) 🕐
44. 二叉搜索树中第 K 小的元素（LeetCode 230，中等） — [力扣原题](https://leetcode.cn/problems/kth-smallest-element-in-a-bst/) · [本站题解](/blog/posts/leetcode-230) 🕐
45. 二叉树的右视图（LeetCode 199，中等） — [力扣原题](https://leetcode.cn/problems/binary-tree-right-side-view/) · [本站题解](/blog/posts/leetcode-199) 🕐
46. 二叉树展开为链表（LeetCode 114，中等） — [力扣原题](https://leetcode.cn/problems/flatten-binary-tree-to-linked-list/) · [本站题解](/blog/posts/leetcode-114) 🕐
47. 从前序与中序遍历序列构造二叉树（LeetCode 105，中等） — [力扣原题](https://leetcode.cn/problems/construct-binary-tree-from-preorder-and-inorder-traversal/) · [本站题解](/blog/posts/leetcode-105) 🕐
48. 路径总和 III（LeetCode 437，中等） — [力扣原题](https://leetcode.cn/problems/path-sum-iii/) · [本站题解](/blog/posts/leetcode-437) 🕐
49. 二叉树的最近公共祖先（LeetCode 236，中等） — [力扣原题](https://leetcode.cn/problems/lowest-common-ancestor-of-a-binary-tree/) · [本站题解](/blog/posts/leetcode-236) 🕐
50. 二叉树中的最大路径和（LeetCode 124，困难） — [力扣原题](https://leetcode.cn/problems/binary-tree-maximum-path-sum/) · [本站题解](/blog/posts/leetcode-124) 🕐

## 图论

51. 岛屿数量（LeetCode 200，中等） — [力扣原题](https://leetcode.cn/problems/number-of-islands/) · [本站题解](/blog/posts/leetcode-200) 🕐
52. 腐烂的橘子（LeetCode 994，中等） — [力扣原题](https://leetcode.cn/problems/rotting-oranges/) · [本站题解](/blog/posts/leetcode-994) 🕐
53. 课程表（LeetCode 207，中等） — [力扣原题](https://leetcode.cn/problems/course-schedule/) · [本站题解](/blog/posts/leetcode-207) 🕐
54. 实现 Trie (前缀树)（LeetCode 208，中等） — [力扣原题](https://leetcode.cn/problems/implement-trie-prefix-tree/) · [本站题解](/blog/posts/leetcode-208) 🕐

## 回溯

55. 全排列（LeetCode 46，中等） — [力扣原题](https://leetcode.cn/problems/permutations/) · [本站题解](/blog/posts/leetcode-46) 🕐
56. 子集（LeetCode 78，中等） — [力扣原题](https://leetcode.cn/problems/subsets/) · [本站题解](/blog/posts/leetcode-78) 🕐
57. 电话号码的字母组合（LeetCode 17，中等） — [力扣原题](https://leetcode.cn/problems/letter-combinations-of-a-phone-number/) · [本站题解](/blog/posts/leetcode-17) 🕐
58. 组合总和（LeetCode 39，中等） — [力扣原题](https://leetcode.cn/problems/combination-sum/) · [本站题解](/blog/posts/leetcode-39) 🕐
59. 括号生成（LeetCode 22，中等） — [力扣原题](https://leetcode.cn/problems/generate-parentheses/) · [本站题解](/blog/posts/leetcode-22) 🕐
60. 单词搜索（LeetCode 79，中等） — [力扣原题](https://leetcode.cn/problems/word-search/) · [本站题解](/blog/posts/leetcode-79) 🕐
61. 分割回文串（LeetCode 131，中等） — [力扣原题](https://leetcode.cn/problems/palindrome-partitioning/) · [本站题解](/blog/posts/leetcode-131) 🕐
62. N 皇后（LeetCode 51，困难） — [力扣原题](https://leetcode.cn/problems/n-queens/) · [本站题解](/blog/posts/leetcode-51) 🕐

## 二分查找

63. 搜索插入位置（LeetCode 35，简单） — [力扣原题](https://leetcode.cn/problems/search-insert-position/) · [本站题解](/blog/posts/leetcode-35) 🕐
64. 搜索二维矩阵（LeetCode 74，中等） — [力扣原题](https://leetcode.cn/problems/search-a-2d-matrix/) · [本站题解](/blog/posts/leetcode-74) 🕐
65. 在排序数组中查找元素的第一个和最后一个位置（LeetCode 34，中等） — [力扣原题](https://leetcode.cn/problems/find-first-and-last-position-of-element-in-sorted-array/) · [本站题解](/blog/posts/leetcode-34) 🕐
66. 搜索旋转排序数组（LeetCode 33，中等） — [力扣原题](https://leetcode.cn/problems/search-in-rotated-sorted-array/) · [本站题解](/blog/posts/leetcode-33) 🕐
67. 寻找旋转排序数组中的最小值（LeetCode 153，中等） — [力扣原题](https://leetcode.cn/problems/find-minimum-in-rotated-sorted-array/) · [本站题解](/blog/posts/leetcode-153) 🕐
68. 寻找两个正序数组的中位数（LeetCode 4，困难） — [力扣原题](https://leetcode.cn/problems/median-of-two-sorted-arrays/) · [本站题解](/blog/posts/leetcode-4) 🕐

## 栈

69. 有效的括号（LeetCode 20，简单） — [力扣原题](https://leetcode.cn/problems/valid-parentheses/) · [本站题解](/blog/posts/leetcode-20) ✅
70. 最小栈（LeetCode 155，中等） — [力扣原题](https://leetcode.cn/problems/min-stack/) · [本站题解](/blog/posts/leetcode-155) 🕐
71. 字符串解码（LeetCode 394，中等） — [力扣原题](https://leetcode.cn/problems/decode-string/) · [本站题解](/blog/posts/leetcode-394) 🕐
72. 每日温度（LeetCode 739，中等） — [力扣原题](https://leetcode.cn/problems/daily-temperatures/) · [本站题解](/blog/posts/leetcode-739) 🕐
73. 柱状图中最大的矩形（LeetCode 84，困难） — [力扣原题](https://leetcode.cn/problems/largest-rectangle-in-histogram/) · [本站题解](/blog/posts/leetcode-84) 🕐

## 堆

74. 数组中的第 K 个最大元素（LeetCode 215，中等） — [力扣原题](https://leetcode.cn/problems/kth-largest-element-in-an-array/) · [本站题解](/blog/posts/leetcode-215) 🕐
75. 前 K 个高频元素（LeetCode 347，中等） — [力扣原题](https://leetcode.cn/problems/top-k-frequent-elements/) · [本站题解](/blog/posts/leetcode-347) 🕐
76. 数据流的中位数（LeetCode 295，困难） — [力扣原题](https://leetcode.cn/problems/find-median-from-data-stream/) · [本站题解](/blog/posts/leetcode-295) 🕐

## 贪心算法

77. 买卖股票的最佳时机（LeetCode 121，简单） — [力扣原题](https://leetcode.cn/problems/best-time-to-buy-and-sell-stock/) · [本站题解](/blog/posts/leetcode-121) 🕐
78. 跳跃游戏（LeetCode 55，中等） — [力扣原题](https://leetcode.cn/problems/jump-game/) · [本站题解](/blog/posts/leetcode-55) 🕐
79. 跳跃游戏 II（LeetCode 45，中等） — [力扣原题](https://leetcode.cn/problems/jump-game-ii/) · [本站题解](/blog/posts/leetcode-45) 🕐
80. 划分字母区间（LeetCode 763，中等） — [力扣原题](https://leetcode.cn/problems/partition-labels/) · [本站题解](/blog/posts/leetcode-763) 🕐

## 动态规划

81. 爬楼梯（LeetCode 70，简单） — [力扣原题](https://leetcode.cn/problems/climbing-stairs/) · [本站题解](/blog/posts/leetcode-70) 🕐
82. 杨辉三角（LeetCode 118，简单） — [力扣原题](https://leetcode.cn/problems/pascals-triangle/) · [本站题解](/blog/posts/leetcode-118) 🕐
83. 打家劫舍（LeetCode 198，中等） — [力扣原题](https://leetcode.cn/problems/house-robber/) · [本站题解](/blog/posts/leetcode-198) 🕐
84. 完全平方数（LeetCode 279，中等） — [力扣原题](https://leetcode.cn/problems/perfect-squares/) · [本站题解](/blog/posts/leetcode-279) 🕐
85. 零钱兑换（LeetCode 322，中等） — [力扣原题](https://leetcode.cn/problems/coin-change/) · [本站题解](/blog/posts/leetcode-322) 🕐
86. 单词拆分（LeetCode 139，中等） — [力扣原题](https://leetcode.cn/problems/word-break/) · [本站题解](/blog/posts/leetcode-139) 🕐
87. 最长递增子序列（LeetCode 300，中等） — [力扣原题](https://leetcode.cn/problems/longest-increasing-subsequence/) · [本站题解](/blog/posts/leetcode-300) 🕐
88. 乘积最大子数组（LeetCode 152，中等） — [力扣原题](https://leetcode.cn/problems/maximum-product-subarray/) · [本站题解](/blog/posts/leetcode-152) 🕐
89. 分割等和子集（LeetCode 416，中等） — [力扣原题](https://leetcode.cn/problems/partition-equal-subset-sum/) · [本站题解](/blog/posts/leetcode-416) 🕐
90. 最长有效括号（LeetCode 32，困难） — [力扣原题](https://leetcode.cn/problems/longest-valid-parentheses/) · [本站题解](/blog/posts/leetcode-32) 🕐

## 多维动态规划

91. 不同路径（LeetCode 62，中等） — [力扣原题](https://leetcode.cn/problems/unique-paths/) · [本站题解](/blog/posts/leetcode-62) 🕐
92. 最小路径和（LeetCode 64，中等） — [力扣原题](https://leetcode.cn/problems/minimum-path-sum/) · [本站题解](/blog/posts/leetcode-64) 🕐
93. 最长回文子串（LeetCode 5，中等） — [力扣原题](https://leetcode.cn/problems/longest-palindromic-substring/) · [本站题解](/blog/posts/leetcode-5) 🕐
94. 最长公共子序列（LeetCode 1143，中等） — [力扣原题](https://leetcode.cn/problems/longest-common-subsequence/) · [本站题解](/blog/posts/leetcode-1143) 🕐
95. 编辑距离（LeetCode 72，中等） — [力扣原题](https://leetcode.cn/problems/edit-distance/) · [本站题解](/blog/posts/leetcode-72) 🕐

## 技巧

96. 只出现一次的数字（LeetCode 136，简单） — [力扣原题](https://leetcode.cn/problems/single-number/) · [本站题解](/blog/posts/leetcode-136) 🕐
97. 多数元素（LeetCode 169，简单） — [力扣原题](https://leetcode.cn/problems/majority-element/) · [本站题解](/blog/posts/leetcode-169) 🕐
98. 颜色分类（LeetCode 75，中等） — [力扣原题](https://leetcode.cn/problems/sort-colors/) · [本站题解](/blog/posts/leetcode-75) 🕐
99. 下一个排列（LeetCode 31，中等） — [力扣原题](https://leetcode.cn/problems/next-permutation/) · [本站题解](/blog/posts/leetcode-31) 🕐
100. 寻找重复数（LeetCode 287，中等） — [力扣原题](https://leetcode.cn/problems/find-the-duplicate-number/) · [本站题解](/blog/posts/leetcode-287) 🕐
', 'PUBLISHED', '2026-11-04 08:00:00', 1, 1, 1),
    ('leetcode-1', 'LeetCode 1｜两数之和：从暴力枚举到哈希表优化', '围绕“返回两个不同下标且元素之和等于目标值”的约束，先建立双重枚举基线，再从重复查找中推导哈希表补数查询。通过重复元素、负数、下标唯一性等黑盒与白盒测试，比较 O(n²) 与期望 O(n) 解法，并给出 C、C++、Java、Python、JavaScript 实现。', '## 一、题目描述

**题目：** 两数之和（Two Sum）

**题目来源：** [LeetCode 1. 两数之和](https://leetcode.cn/problems/two-sum/description/)  
**题目难度：** 简单  
**所属专题：** 哈希

给定一个整数数组 `nums` 和目标值 `target`，需要找到两个不同位置的元素，使它们的和恰好等于 `target`，最终返回这两个元素的**数组下标**。题目保证恰好存在一个有效答案，并且同一个数组位置不能使用两次。

**输入：**

- `nums`：整数数组，长度满足 `2 <= nums.length <= 10^4`。
- `target`：目标整数。
- `nums[i]` 和 `target` 的取值范围均为 `[-10^9, 10^9]`。

**输出：** 两个整数构成的下标数组，例如 `[i, j]`，满足 `i != j` 且 `nums[i] + nums[j] == target`。返回顺序不作要求。

**示例：**

```text
输入：nums = [2, 7, 11, 15], target = 9
输出：[0, 1]
解释：nums[0] + nums[1] = 2 + 7 = 9。
```

```text
输入：nums = [3, 2, 4], target = 6
输出：[1, 2]
解释：nums[1] + nums[2] = 2 + 4 = 6。
```

```text
输入：nums = [3, 3], target = 6
输出：[0, 1]
解释：两个数值相同，但它们位于不同下标，仍然是两个不同元素。
```

**容易误解的地方：**

1. 题目要求返回下标，而不是返回两个数值。
2. 数组没有声明有序，不能直接套用有序数组的对撞双指针。
3. 两个元素可以数值相同，但不能是同一个下标。
4. 负数和重复值都是合法输入，不能假设数组元素互不相同。

## 二、测试用例

### 2.1 黑盒测试

黑盒测试先确定输入输出关系，再检查实现，不依赖具体代码结构。

| 编号 | 输入 | 期望输出 | 测试目的 |
|---|---|---|---|
| B01 | `nums=[2,7,11,15], target=9` | `[0,1]` | 官方典型样例 |
| B02 | `nums=[3,2,4], target=6` | `[1,2]` | 答案元素不相邻 |
| B03 | `nums=[3,3], target=6` | `[0,1]` | 相同数值必须使用不同下标 |
| B04 | `nums=[-3,4,3,90], target=0` | `[0,2]` | 负数与正数配对 |
| B05 | `nums=[0,4,3,0], target=0` | `[0,3]` | 零值重复出现 |

由于返回顺序不作要求，测试时应比较两个下标组成的集合，而不是强制要求输出顺序完全一致。

### 2.2 白盒测试

白盒测试关注实现中的关键分支。

| 关键分支 | 触发输入 | 应观察的行为 |
|---|---|---|
| 暴力法找到匹配数对 | `[2,7,11,15]`, `target=9` | 内层循环命中后立即返回 |
| 哈希表未找到补数 | 遍历第一个元素 `2` | 查询失败，随后保存 `2 -> 0` |
| 哈希表找到补数 | 遍历到 `7` | 查询到 `9-7=2`，返回 `[0,1]` |
| 相同数值使用不同下标 | `[3,3]`, `target=6` | 第一个 `3` 先入表，第二个 `3` 命中第一个下标 |
| 答案位于数组后部 | `[0,4,3,0]`, `target=0` | 遍历到最后一个 `0` 时命中之前保存的 `0` |

### 2.3 边界与数值检查

- 数组最小长度为 2，两个位置必须分别参与计算。
- `target - nums[i]` 在当前题目约束下位于 `[-2×10^9, 2×10^9]`，仍处于 Java `int` 的表示范围内。
- 如果把该算法迁移到更宽的整数范围，应使用更宽的整数类型计算补数，避免减法溢出。

## 三、解法一：双重枚举（暴力基线）

### 3.1 核心思想

最直接的思路是把所有可能的两个元素都检查一遍。

如果数组长度为 `n`，我们先固定第一个下标 `i`，再从 `i+1` 开始枚举第二个下标 `j`。只要发现：

\\[
nums[i] + nums[j] = target
\\]

就返回这两个下标。

这里使用 `j = i + 1` 而不是从 `0` 开始，有两个目的：

- 保证两个下标不同，不会把同一个元素使用两次。
- 每一对下标只检查一次，避免重复检查 `(i,j)` 和 `(j,i)`。

### 3.2 执行步骤

1. 从数组第一个位置开始，使用 `i` 固定第一个元素。
2. 令 `j = i + 1`，从当前元素后面寻找第二个元素。
3. 计算 `nums[i] + nums[j]`。
4. 如果结果等于 `target`，立即返回 `[i, j]`。
5. 如果不相等，继续增加 `j`。
6. 当前 `i` 没有找到答案时，增加 `i`，继续检查下一组候选。
7. 题目保证存在答案，因此最终一定会找到一组下标。

### 3.3 正确性依据

任意一组合法答案都可以写成两个下标 `p` 和 `q`。由于两个下标不同，总可以令较小者为 `p`，较大者为 `q`，即 `p < q`。

外层循环会枚举到 `i = p`，内层循环会枚举到 `j = q`。因此所有合法数对都不会被遗漏。算法只有在两个元素之和等于目标值时才返回，所以返回结果一定合法。

### 3.4 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

int* twoSum(int* nums, int numsSize, int target, int* returnSize) {
    *returnSize = 0;

    // i 固定第一个元素，j 只从 i 后面开始，保证下标不同
    for (int i = 0; i < numsSize; i++) {
        for (int j = i + 1; j < numsSize; j++) {
            // 逐一检查所有尚未检查过的数对
            if (nums[i] + nums[j] == target) {
                int* answer = (int*)malloc(2 * sizeof(int));
                answer[0] = i;
                answer[1] = j;
                *returnSize = 2;
                return answer;
            }
        }
    }

    return NULL; // 题目保证有解，正常情况下不会执行到这里
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    vector<int> twoSum(vector<int>& nums, int target) {
        // 枚举所有 i < j 的组合，避免重复使用同一个位置
        for (int i = 0; i < (int)nums.size(); i++) {
            for (int j = i + 1; j < (int)nums.size(); j++) {
                // 找到满足目标和的第一组下标即可返回
                if (nums[i] + nums[j] == target) {
                    return {i, j};
                }
            }
        }
        return {};
    }
};
```

```java
class Solution {
    public int[] twoSum(int[] nums, int target) {
        // 外层固定第一个下标，内层只搜索它右侧的元素
        for (int i = 0; i < nums.length; i++) {
            for (int j = i + 1; j < nums.length; j++) {
                // 只有两个不同位置的元素才会参与比较
                if (nums[i] + nums[j] == target) {
                    return new int[]{i, j};
                }
            }
        }
        return new int[0];
    }
}
```

```python
from typing import List

class Solution:
    def twoSum(self, nums: List[int], target: int) -> List[int]:
        # 枚举每一个可能的第一个下标
        for i in range(len(nums)):
            for j in range(i + 1, len(nums)):
                # j 从 i + 1 开始，天然排除同一个元素
                if nums[i] + nums[j] == target:
                    return [i, j]
        return []
```

```javascript
var twoSum = function(nums, target) {
    // 枚举所有满足 i < j 的下标组合
    for (let i = 0; i < nums.length; i++) {
        for (let j = i + 1; j < nums.length; j++) {
            // 找到目标和后立即返回，不再检查其他组合
            if (nums[i] + nums[j] === target) {
                return [i, j];
            }
        }
    }
    return [];
};
```

:::

### 3.5 复杂度分析

- **时间复杂度：** `O(n²)`。最坏情况下需要检查所有 `i < j` 的数对，组合数量为 `n(n-1)/2`。
- **额外空间复杂度：** `O(1)`。只使用循环变量和固定长度的结果数组；结果数组本身占用常数空间。

这种方法的优势是实现简单、逻辑直接，适合作为正确性基线；问题在于数组变大后，需要检查的数对数量按平方增长。

## 四、解法二：哈希表补数查询（推荐解法）

### 4.1 核心思想

暴力法的主要浪费在于：固定一个数 `x` 后，我们需要遍历后面的元素，寻找 `target - x`。

真正需要解决的不是“如何把所有数对都试一遍”，而是：

> 遍历到当前数字时，能不能快速知道它需要的补数之前是否出现过？

哈希表（Hash Map）可以保存“数字 → 该数字第一次出现的下标”。当遍历到 `nums[i]` 时，先计算：

\\[
need = target - nums[i]
\\]

再查询哈希表中是否已经存在 `need`：

- 存在：说明之前已经遇到过一个数，直接返回它的下标和当前下标。
- 不存在：把当前数字及其下标保存起来，供后面的元素查询。

**关键顺序：先查询，再保存。** 这样哈希表中只包含当前元素之前的数字，不会把当前元素与自己配对。

### 4.2 执行步骤

1. 创建一个空哈希表 `seen`，键保存数字，值保存该数字的下标。
2. 从左到右遍历数组，当前下标为 `i`，当前值为 `x`。
3. 计算补数 `need = target - x`。
4. 查询 `seen` 是否包含 `need`。
5. 如果存在，取出之前保存的下标 `j`，返回 `[j, i]`。
6. 如果不存在，将 `x -> i` 放入哈希表。
7. 继续处理下一个元素，直到找到答案。

### 4.3 手工推演

以 `nums = [2, 7, 11, 15]`、`target = 9` 为例：

| 当前下标 `i` | 当前值 `x` | 补数 `9-x` | 查询结果 | 哈希表变化 |
|---:|---:|---:|---|---|
| 0 | 2 | 7 | 不存在 | 保存 `2 -> 0` |
| 1 | 7 | 2 | 找到下标 0 | 返回 `[0,1]` |

再看重复元素：`nums = [3,3]`、`target = 6`。

- 第一个 `3`：需要另一个 `3`，哈希表为空，因此先保存 `3 -> 0`。
- 第二个 `3`：需要的补数仍为 `3`，哈希表已经存在该值，因此返回 `[0,1]`。

如果先保存当前值再查询，可能错误地让同一个位置与自己配对。查询在前、插入在后，是本题最重要的实现细节。

### 4.4 正确性证明

遍历到下标 `i` 时，哈希表只保存已经处理过的下标，因此其中任意下标 `j` 都满足 `j < i`。

如果查询到 `need = target - nums[i]`，就有：

\\[
nums[j] = target - nums[i]
\\]

因此：

\\[
nums[j] + nums[i] = target
\\]

且 `j < i`，所以两个位置必然不同，返回结果合法。

反过来，设题目唯一答案为 `(p,q)`，其中 `p < q`。遍历到 `q` 之前，算法已经处理过 `p`，并将 `nums[p]` 保存到哈希表。当遍历到 `q` 时，查询的补数正好是 `target - nums[q] = nums[p]`，因此一定能够命中。算法不会漏掉答案。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdint.h>
#include <stdlib.h>

static uint32_t hashInt(int value) {
    // 将整数位模式混合，减少相邻整数落入同一桶的概率
    uint32_t x = (uint32_t)value;
    x ^= x >> 16;
    x *= 0x7feb352dU;
    x ^= x >> 15;
    x *= 0x846ca68bU;
    x ^= x >> 16;
    return x;
}

int* twoSum(int* nums, int numsSize, int target, int* returnSize) {
    *returnSize = 0;

    // 容量取 2 的幂且至少为元素数量的两倍，控制开放寻址的装载因子
    int capacity = 1;
    while (capacity < numsSize * 2) capacity <<= 1;

    int* keys = (int*)malloc(capacity * sizeof(int));
    int* indices = (int*)malloc(capacity * sizeof(int));
    unsigned char* used = (unsigned char*)calloc(capacity, sizeof(unsigned char));

    for (int i = 0; i < numsSize; i++) {
        int need = target - nums[i];
        uint32_t slot = hashInt(need) & (uint32_t)(capacity - 1);

        // 线性探测，直到找到补数或遇到空槽
        while (used[slot] && keys[slot] != need) {
            slot = (slot + 1) & (uint32_t)(capacity - 1);
        }

        if (used[slot]) {
            int* answer = (int*)malloc(2 * sizeof(int));
            answer[0] = indices[slot];
            answer[1] = i;
            *returnSize = 2;
            free(keys);
            free(indices);
            free(used);
            return answer;
        }

        // 只有查询失败后才插入当前数字，防止当前元素与自身配对
        slot = hashInt(nums[i]) & (uint32_t)(capacity - 1);
        while (used[slot] && keys[slot] != nums[i]) {
            slot = (slot + 1) & (uint32_t)(capacity - 1);
        }
        if (!used[slot]) {
            used[slot] = 1;
            keys[slot] = nums[i];
            indices[slot] = i;
        }
    }

    free(keys);
    free(indices);
    free(used);
    return NULL;
}
```

```cpp
#include <unordered_map>
#include <vector>
using namespace std;

class Solution {
public:
    vector<int> twoSum(vector<int>& nums, int target) {
        unordered_map<int, int> seen;
        seen.reserve(nums.size());

        for (int i = 0; i < (int)nums.size(); i++) {
            int need = target - nums[i];

            // 先查找之前出现过的补数，命中后两个下标一定不同
            auto it = seen.find(need);
            if (it != seen.end()) {
                return {it->second, i};
            }

            // 保留数字第一次出现的位置，供后续元素查询
            seen.emplace(nums[i], i);
        }
        return {};
    }
};
```

```java
import java.util.HashMap;
import java.util.Map;

class Solution {
    public int[] twoSum(int[] nums, int target) {
        Map<Integer, Integer> seen = new HashMap<>();

        for (int i = 0; i < nums.length; i++) {
            int need = target - nums[i];

            // 查询必须发生在插入当前元素之前
            Integer previousIndex = seen.get(need);
            if (previousIndex != null) {
                return new int[]{previousIndex, i};
            }

            // 保留第一次出现的下标，避免覆盖更早的可用位置
            seen.putIfAbsent(nums[i], i);
        }
        return new int[0];
    }
}
```

```python
from typing import List

class Solution:
    def twoSum(self, nums: List[int], target: int) -> List[int]:
        seen = {}

        for i, value in enumerate(nums):
            need = target - value

            # 字典中只保存当前下标之前出现过的元素
            if need in seen:
                return [seen[need], i]

            # setdefault 保留该数第一次出现的位置
            seen.setdefault(value, i)

        return []
```

```javascript
var twoSum = function(nums, target) {
    const seen = new Map();

    for (let i = 0; i < nums.length; i++) {
        const need = target - nums[i];

        // Map.has 可以正确区分“不存在”和下标为 0 的情况
        if (seen.has(need)) {
            return [seen.get(need), i];
        }

        // 先查询再写入，避免把当前元素与自身配对
        if (!seen.has(nums[i])) {
            seen.set(nums[i], i);
        }
    }
    return [];
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** 期望 `O(n)`。每个元素只遍历一次，哈希表查询和插入的平均时间复杂度为 `O(1)`。C 版本采用开放寻址哈希表，平均查询时间同样为 `O(1)`；极端哈希冲突下不保证严格 `O(1)`。
- **额外空间复杂度：** `O(n)`。最坏情况下需要保存数组中的大部分元素。
- **数值安全：** 当前题目中 `target` 和 `nums[i]` 的范围保证 `target - nums[i]` 不会超过 32 位有符号整数范围。若迁移到更大范围，应使用 `long`、`long long` 或对应的宽整数类型。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 双重枚举 | 检查所有 `i < j` | `O(n²)` | `O(1)` | 最容易理解，可作为正确性基线 | 数据量增大后检查次数增长很快 |
| 哈希表 | 保存已访问数字及下标，查询补数 | 期望 `O(n)` | `O(n)` | 一次遍历，适合无序数组 | 需要额外空间，依赖哈希表平均性能 |

**推荐选择：** 面试中先用一句话说出暴力枚举的 `O(n²)`，再指出重复工作是“为每个元素重新扫描数组寻找补数”，最后引出哈希表将查找压缩为平均 `O(1)`。

**题型识别信号：**

> 遍历数组时，需要快速判断某个目标值、补数或之前出现过的元素是否存在，并且还要保存其位置——优先考虑 `HashMap`。

这道题的核心不是背下 `put` 和 `get`，而是理解：**把“反复搜索”变成“边遍历、边记录、边查询”。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-49', 'LeetCode 49｜字母异位词分组：从排序键到字符频次哈希', '通过“规范化键”把字母异位词判断转化为哈希分组。文章从字符排序推导出 26 位频次编码，覆盖空字符串、重复字符串、键编码歧义及字符集约束，并比较两种方法的复杂度、适用条件，提供五种语言实现。', '## 一、题目描述

**题目：** 字母异位词分组（Group Anagrams）

**题目来源：** [LeetCode 49. 字母异位词分组](https://leetcode.cn/problems/group-anagrams/description/)  
**题目难度：** 中等  
**所属专题：** 哈希

给定一个字符串数组，需要把能够通过重新排列字符而互相转换的字符串放到同一个分组中。每个字符串都必须出现在结果中，分组内部和不同分组之间的顺序均不作要求。

**输入：**

- `strs`：字符串数组，满足 `1 <= strs.length <= 10^4`。
- 每个字符串长度满足 `0 <= strs[i].length <= 100`。
- 字符串只包含小写英文字母 `a` 到 `z`。

**输出：** 一个二维字符串列表。每个子列表是一组字母异位词。

两个字符串互为字母异位词，当且仅当它们包含的字符种类和每种字符的出现次数完全相同。例如，`"eat"`、`"tea"` 和 `"ate"` 属于同一组；`"tan"` 和 `"nat"` 属于另一组。

**示例：**

```text
输入：strs = ["eat", "tea", "tan", "ate", "nat", "bat"]
输出：可以是 [["bat"], ["nat", "tan"], ["ate", "eat", "tea"]]
解释：同组字符串的字符及其出现次数完全相同。
```

```text
输入：strs = [""]
输出：[[""]]
解释：空字符串仍然是一个合法元素，它会单独形成一个分组。
```

```text
输入：strs = ["a"]
输出：[["a"]]
解释：只有一个字符串，因此结果只有一个分组。
```

**容易误解的地方：**

1. 判断异位词不能只比较字符集合，还必须比较每个字符出现的次数。`"aab"` 和 `"abb"` 不是异位词。
2. 题目不要求分组顺序固定，不能把某一种输出顺序当成唯一正确答案。
3. 空字符串是合法输入，不能在生成键时将其过滤掉。
4. 当前题目限定小写英文字母，因此可以使用长度为 26 的频次数组；这个技巧不能直接套用到任意 Unicode 字符串。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 | 期望输出（分组顺序任意） | 测试目的 |
|---|---|---|---|
| B01 | `["eat","tea","tan","ate","nat","bat"]` | `[["eat","tea","ate"],["tan","nat"],["bat"]]` | 官方典型样例 |
| B02 | `[""]` | `[[""]]` | 空字符串 |
| B03 | `["a"]` | `[["a"]]` | 单元素数组 |
| B04 | `["abc","bca","abc"]` | `[["abc","bca","abc"]]` | 完全重复的字符串 |
| B05 | `["ab","ba","abc","cab",""]` | `[["ab","ba"],["abc","cab"],[""]]` | 多个等价类及空字符串 |

测试时应先对每个组内部排序，再对所有组排序，比较规范化后的结果。否则，合法的不同输出顺序可能被误判为错误。

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 第一次遇到某个键 | 首次处理 `"eat"` | 创建一个新分组 |
| 再次遇到相同键 | 随后处理 `"tea"` | 找到已有分组并追加 |
| 排序键相同 | `"eat"` 与 `"ate"` | 两者排序后都得到 `"aet"` |
| 频次键相同 | `"abb"` 与 `"bab"` | 两者的 26 个字符计数完全一致 |
| 空字符串 | `[""]` | 排序键为空串；频次键为 26 个零 |
| 字符数量不同 | `"aab"` 与 `"abb"` | 频次键不同，不能错误合并 |

### 2.3 复杂输入检查

- 字符串数量达到 `10^4` 时，避免对每个字符串都扫描所有已有分组。
- 单个字符串长度达到 100 时，排序法的单次字符排序成本仍然有限。
- 频次键必须使用明确分隔符，不能简单拼接数字，否则可能产生不同计数对应同一字符串键的歧义。

## 三、解法一：排序后作为哈希键

### 3.1 核心思想

两个字符串互为字母异位词，说明它们拥有完全相同的字符，只是排列顺序不同。

因此，可以先把每个字符串内部的字符排序：

- `"eat"` 排序后得到 `"aet"`。
- `"tea"` 排序后得到 `"aet"`。
- `"ate"` 排序后得到 `"aet"`。
- `"tan"` 排序后得到 `"ant"`。

排序结果相同的字符串必然属于同一组。于是可以使用哈希表：

- 键：排序后的字符串。
- 值：拥有该排序键的原始字符串列表。

这一步把“判断两个字符串是否互为异位词”转化为“判断两个规范化键是否相等”。

### 3.2 执行步骤

1. 创建哈希表 `groups`，用于保存排序键到字符串列表的映射。
2. 遍历输入数组中的每个字符串 `s`。
3. 复制 `s`，对副本中的字符进行升序排序，得到 `key`。
4. 查询哈希表是否已经存在 `key`。
5. 如果不存在，创建一个新的列表。
6. 将原始字符串 `s` 追加到 `groups[key]`。
7. 遍历结束后，取出哈希表中的所有列表作为答案。

注意：排序的是用于构造键的副本，分组中保存的是原始字符串。

### 3.3 正确性依据

字符排序不会改变字符串包含的字符及其出现次数，只会改变字符的排列顺序。因此，两个字符串互为字母异位词，当且仅当它们排序后的字符串完全相同。

哈希表按照这个等价键进行分组：

- 相同键的字符串进入同一个列表。
- 不同键的字符串不会进入同一个列表。
- 每个输入字符串在遍历时恰好追加一次。

所以最终分组既不会遗漏字符串，也不会把不属于同一组的字符串合并。

### 3.4 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    char** items;
    int size;
    int capacity;
} Group;

static uint32_t hashString(const char* s) {
    // 使用 FNV-1a 风格的字符串哈希计算初始槽位
    uint32_t hash = 2166136261u;
    while (*s != ''\\0'') {
        hash ^= (unsigned char)*s++;
        hash *= 16777619u;
    }
    return hash;
}

static int compareChar(const void* a, const void* b) {
    return (int)*(const unsigned char*)a - (int)*(const unsigned char*)b;
}

static void appendWord(Group* group, char* word) {
    // 分组容量不足时按倍数扩容，避免每次追加都重新分配
    if (group->size == group->capacity) {
        int newCapacity = group->capacity == 0 ? 2 : group->capacity * 2;
        group->items = (char**)realloc(group->items, newCapacity * sizeof(char*));
        group->capacity = newCapacity;
    }
    group->items[group->size++] = word;
}

char*** groupAnagrams(char** strs, int strsSize, int* returnSize, int** returnColumnSizes) {
    int tableCapacity = 1;
    while (tableCapacity < strsSize * 2) tableCapacity <<= 1;

    char** keys = (char**)calloc(tableCapacity, sizeof(char*));
    int* groupIds = (int*)malloc(tableCapacity * sizeof(int));
    unsigned char* used = (unsigned char*)calloc(tableCapacity, sizeof(unsigned char));
    Group* groups = (Group*)calloc(strsSize, sizeof(Group));
    int groupCount = 0;

    for (int i = 0; i < strsSize; i++) {
        size_t length = strlen(strs[i]);
        char* key = (char*)malloc(length + 1);
        memcpy(key, strs[i], length + 1);

        // 只排序键的副本，输出分组仍保存原始字符串
        qsort(key, length, sizeof(char), compareChar);

        uint32_t slot = hashString(key) & (uint32_t)(tableCapacity - 1);
        while (used[slot] && strcmp(keys[slot], key) != 0) {
            slot = (slot + 1) & (uint32_t)(tableCapacity - 1);
        }

        int groupId;
        if (!used[slot]) {
            used[slot] = 1;
            keys[slot] = key;
            groupIds[slot] = groupCount;
            groupId = groupCount++;
        } else {
            free(key);
            groupId = groupIds[slot];
        }

        appendWord(&groups[groupId], strs[i]);
    }

    char*** answer = (char***)malloc(groupCount * sizeof(char**));
    int* columnSizes = (int*)malloc(groupCount * sizeof(int));

    // 将分组内部动态数组转交给 LeetCode 返回值
    for (int i = 0; i < groupCount; i++) {
        answer[i] = groups[i].items;
        columnSizes[i] = groups[i].size;
    }

    for (int i = 0; i < tableCapacity; i++) {
        if (used[i]) free(keys[i]);
    }
    free(keys);
    free(groupIds);
    free(used);
    free(groups);

    *returnSize = groupCount;
    *returnColumnSizes = columnSizes;
    return answer;
}
```

```cpp
#include <algorithm>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;

class Solution {
public:
    vector<vector<string>> groupAnagrams(vector<string>& strs) {
        unordered_map<string, vector<string>> groups;

        for (const string& s : strs) {
            string key = s;

            // 排序副本得到规范键，原字符串保持不变
            sort(key.begin(), key.end());
            groups[key].push_back(s);
        }

        vector<vector<string>> answer;
        answer.reserve(groups.size());

        // 每个哈希表值就是一个完整的异位词分组
        for (auto& entry : groups) {
            answer.push_back(move(entry.second));
        }
        return answer;
    }
};
```

```java
import java.util.*;

class Solution {
    public List<List<String>> groupAnagrams(String[] strs) {
        Map<String, List<String>> groups = new HashMap<>();

        for (String s : strs) {
            char[] chars = s.toCharArray();

            // 对字符数组排序，得到该字符串唯一的规范键
            Arrays.sort(chars);
            String key = new String(chars);

            // 相同键复用已有列表，不同键创建新列表
            groups.computeIfAbsent(key, k -> new ArrayList<>()).add(s);
        }

        return new ArrayList<>(groups.values());
    }
}
```

```python
from typing import List

class Solution:
    def groupAnagrams(self, strs: List[str]) -> List[List[str]]:
        groups = {}

        for word in strs:
            # 排序后的字符串作为异位词的规范化键
            key = ''''.join(sorted(word))

            # 同一键对应的字符串统一追加到一个列表
            groups.setdefault(key, []).append(word)

        return list(groups.values())
```

```javascript
var groupAnagrams = function(strs) {
    const groups = new Map();

    for (const word of strs) {
        // 排序副本生成键，不改变原始字符串
        const key = word.split('''').sort().join('''');

        // 首次出现时创建分组，后续出现时直接追加
        if (!groups.has(key)) {
            groups.set(key, []);
        }
        groups.get(key).push(word);
    }

    return Array.from(groups.values());
};
```

:::

### 3.5 复杂度分析

设：

- `N`：字符串数量。
- `K`：输入中最长字符串的长度。

- **时间复杂度：** `O(N × K log(K+1))`。每个字符串都需要排序，单个字符串排序成本为 `O(K log K)`；构造和哈希键还需要线性扫描。
- **额外空间复杂度：** `O(NK)` 量级。需要保存分组结果和规范化键；此外排序副本也会占用与字符串长度相关的空间。
- C 版本额外实现了开放寻址哈希表，这是为了补足 C 标准库没有通用哈希映射容器的差异，并不是题目本身要求手写哈希表。

## 四、解法二：字符频次作为哈希键

### 4.1 核心思想

排序法通过“字符排序结果相同”判断两个字符串是否属于同一组。

但排序并不是唯一办法。

真正决定两个字符串是否互为异位词的是：**每一种字符出现的次数是否完全相同。**

题目限定只有 26 个小写英文字母，因此可以建立长度为 26 的计数数组：

\\[
count[c] = \\text{字符 } c \\text{ 在字符串中的出现次数}
\\]

例如：

- `"abb"` 对应 `[1,2,0,0,...,0]`。
- `"bab"` 对应 `[1,2,0,0,...,0]`。
- `"abc"` 对应 `[1,1,1,0,...,0]`。

把 26 个计数值转换成不可歧义的键，就能直接分组。与排序法相比，这种方式不需要对字符进行比较排序。

### 4.2 执行步骤

1. 创建哈希表 `groups`。
2. 遍历每个字符串 `s`，初始化长度为 26 的计数数组。
3. 扫描字符串中的字符，遇到 `c` 就增加 `count[c-''a'']`。
4. 将 26 个计数按固定顺序编码成键，编码时使用分隔符。
5. 查询哈希表中是否已有该键，没有则创建列表。
6. 将原始字符串追加到对应列表。
7. 遍历完成后，返回哈希表中的所有分组。

分隔符不能省略。例如，直接把数字拼接起来，可能使不同的计数序列产生相同文本；使用 `#` 分隔后，键的边界就明确了。

### 4.3 正确性依据

两个字符串互为字母异位词，当且仅当每个字母出现的次数都相等。

计数数组依次记录 `a` 到 `z` 的出现次数，因此：

- 两个字符串互为异位词时，它们的 26 个计数值必然相同，编码键相同。
- 两个字符串只要有某个字母数量不同，计数数组就不同，编码键也不同。

所以频次键与题目要求的异位词关系一一对应，可以正确完成分组。

### 4.4 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    char** items;
    int size;
    int capacity;
} Group;

static uint32_t hashString(const char* s) {
    // 将完整频次键转换为哈希表初始槽位
    uint32_t hash = 2166136261u;
    while (*s != ''\\0'') {
        hash ^= (unsigned char)*s++;
        hash *= 16777619u;
    }
    return hash;
}

static char* copyString(const char* s) {
    size_t length = strlen(s);
    char* copy = (char*)malloc(length + 1);
    memcpy(copy, s, length + 1);
    return copy;
}

static void appendWord(Group* group, char* word) {
    // 分组列表按需扩容，保存输入字符串的原始指针
    if (group->size == group->capacity) {
        int newCapacity = group->capacity == 0 ? 2 : group->capacity * 2;
        group->items = (char**)realloc(group->items, newCapacity * sizeof(char*));
        group->capacity = newCapacity;
    }
    group->items[group->size++] = word;
}

char*** groupAnagrams(char** strs, int strsSize, int* returnSize, int** returnColumnSizes) {
    int tableCapacity = 1;
    while (tableCapacity < strsSize * 2) tableCapacity <<= 1;

    char** keys = (char**)calloc(tableCapacity, sizeof(char*));
    int* groupIds = (int*)malloc(tableCapacity * sizeof(int));
    unsigned char* used = (unsigned char*)calloc(tableCapacity, sizeof(unsigned char));
    Group* groups = (Group*)calloc(strsSize, sizeof(Group));
    int groupCount = 0;

    for (int i = 0; i < strsSize; i++) {
        int count[26] = {0};
        for (const char* p = strs[i]; *p != ''\\0''; p++) {
            count[*p - ''a'']++;
        }

        char key[26 * 4 + 1];
        int position = 0;

        // 每个计数后追加分隔符，避免不同数字序列编码冲突
        for (int c = 0; c < 26; c++) {
            position += sprintf(key + position, "%d#", count[c]);
        }

        uint32_t slot = hashString(key) & (uint32_t)(tableCapacity - 1);
        while (used[slot] && strcmp(keys[slot], key) != 0) {
            slot = (slot + 1) & (uint32_t)(tableCapacity - 1);
        }

        int groupId;
        if (!used[slot]) {
            used[slot] = 1;
            keys[slot] = copyString(key);
            groupIds[slot] = groupCount;
            groupId = groupCount++;
        } else {
            groupId = groupIds[slot];
        }

        appendWord(&groups[groupId], strs[i]);
    }

    char*** answer = (char***)malloc(groupCount * sizeof(char**));
    int* columnSizes = (int*)malloc(groupCount * sizeof(int));

    // 将每组的动态数组作为结果返回，组内元素仍指向输入字符串
    for (int i = 0; i < groupCount; i++) {
        answer[i] = groups[i].items;
        columnSizes[i] = groups[i].size;
    }

    for (int i = 0; i < tableCapacity; i++) {
        if (used[i]) free(keys[i]);
    }
    free(keys);
    free(groupIds);
    free(used);
    free(groups);

    *returnSize = groupCount;
    *returnColumnSizes = columnSizes;
    return answer;
}
```

```cpp
#include <array>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;

class Solution {
public:
    vector<vector<string>> groupAnagrams(vector<string>& strs) {
        unordered_map<string, vector<string>> groups;

        for (const string& s : strs) {
            array<int, 26> count{};

            // 统计每个小写字母的出现次数
            for (char c : s) {
                count[c - ''a'']++;
            }

            string key;
            for (int value : count) {
                key += to_string(value);
                key.push_back(''#''); // 分隔计数，保证键编码无歧义
            }

            groups[key].push_back(s);
        }

        vector<vector<string>> answer;
        answer.reserve(groups.size());
        for (auto& entry : groups) {
            answer.push_back(move(entry.second));
        }
        return answer;
    }
};
```

```java
import java.util.*;

class Solution {
    public List<List<String>> groupAnagrams(String[] strs) {
        Map<String, List<String>> groups = new HashMap<>();

        for (String s : strs) {
            int[] count = new int[26];

            // 小写字母映射到 0 到 25 的固定下标
            for (int i = 0; i < s.length(); i++) {
                count[s.charAt(i) - ''a'']++;
            }

            StringBuilder keyBuilder = new StringBuilder();
            for (int value : count) {
                keyBuilder.append(value).append(''#''); // 分隔数字，避免键冲突
            }

            String key = keyBuilder.toString();
            groups.computeIfAbsent(key, k -> new ArrayList<>()).add(s);
        }

        return new ArrayList<>(groups.values());
    }
}
```

```python
from typing import List

class Solution:
    def groupAnagrams(self, strs: List[str]) -> List[List[str]]:
        groups = {}

        for word in strs:
            count = [0] * 26

            # 统计每个小写字母的出现次数
            for ch in word:
                count[ord(ch) - ord(''a'')] += 1

            # 元组不可变且可哈希，直接作为无歧义的字典键
            key = tuple(count)
            groups.setdefault(key, []).append(word)

        return list(groups.values())
```

```javascript
var groupAnagrams = function(strs) {
    const groups = new Map();

    for (const word of strs) {
        const count = new Array(26).fill(0);

        // 将每个小写字母映射到固定的计数槽位
        for (const ch of word) {
            count[ch.charCodeAt(0) - 97]++;
        }

        // 使用分隔符编码完整计数向量，避免字符串拼接歧义
        const key = count.join(''#'');

        if (!groups.has(key)) {
            groups.set(key, []);
        }
        groups.get(key).push(word);
    }

    return Array.from(groups.values());
};
```

:::

### 4.5 复杂度分析

- **时间复杂度：** `O(N × (K + 26))`，其中 `N` 为字符串数量，`K` 为最长字符串长度。每个字符只参与一次计数，随后编码固定的 26 个计数值。由于字母表大小固定为 26，通常简写为 `O(NK)`。
- **额外空间复杂度：** `O(NK + 26N)` 量级。结果列表需要保存所有输入字符串引用，哈希键需要保存每个分组的计数表示；每个字符串的临时计数数组只占 `O(26)`。
- 如果字符集不是固定的 26 个小写字母，计数数组的建模方式需要重新设计。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 排序键 | 字符排序后相同的字符串归为一组 | `O(N × K log(K+1))` | `O(NK)` 量级 | 思路直观，容易推广到更大的字符集 | 每个字符串都需要排序 |
| 频次键 | 统计 26 个字母的数量并编码 | `O(N × (K+26))` | `O(NK+26N)` 量级 | 不需要排序，固定小写字母集时更直接 | 依赖字符集范围，键构造需要固定编码规则 |

**推荐选择：**

- 刚学习哈希分组时，先掌握排序键：它最容易建立“规范化表示”的直觉。
- 题目明确字符集固定时，可以使用频次键，避免字符排序。
- 如果题目扩展到 Unicode、大小写敏感或其他字符规则，必须重新定义规范化过程，不能直接使用 26 个计数槽位。

**题型识别信号：**

> 需要把多个对象按照“本质特征相同”分组，而原始表示可能不同——先寻找一个稳定、无歧义的规范化键，再考虑使用哈希表。

这道题真正训练的是：**将复杂的相似性判断，转换成简单的键相等判断。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-128', 'LeetCode 128｜最长连续序列：从排序扫描到哈希集合起点扩展', '针对无序数组中的最长连续整数序列，先用排序建立清晰的 O(n log n) 基线，再利用哈希集合和“只从序列起点扩展”推导期望 O(n) 解法。文章分析重复值、负数、空数组、正确性依据与复杂度边界，并提供五种语言实现。', '## 一、题目描述

**题目：** 最长连续序列（Longest Consecutive Sequence）

**题目来源：** [LeetCode 128. 最长连续序列](https://leetcode.cn/problems/longest-consecutive-sequence/description/)  
**题目难度：** 中等  
**所属专题：** 哈希

给定一个未排序的整数数组，要求找出其中由连续整数构成的最长序列，并返回这个序列的长度。序列中的数字不要求在原数组中相邻出现。

题目要求设计平均意义上满足 `O(n)` 时间复杂度的算法。这里的“连续”指数值连续，例如 `1,2,3,4`，而不是它们在原数组中的位置连续。

**输入：**

- `nums`：整数数组，长度满足 `0 <= nums.length <= 10^5`。
- `nums[i]` 的取值范围为 `[-10^9, 10^9]`。

**输出：** 最长连续整数序列的长度。空数组返回 `0`。

**示例：**

```text
输入：nums = [100, 4, 200, 1, 3, 2]
输出：4
解释：最长连续序列为 [1, 2, 3, 4]。
```

```text
输入：nums = [0, 3, 7, 2, 5, 8, 4, 6, 0, 1]
输出：9
解释：最长连续序列为 [0,1,2,3,4,5,6,7,8]。
```

```text
输入：nums = [1, 0, 1, 2]
输出：3
解释：重复的 1 只影响是否存在，不会增加序列长度。
```

**容易误解的地方：**

1. 连续的是数值，不是数组下标。
2. 数组可能无序，不能直接用相邻元素判断连续。
3. 重复数字只能算一个数值，不能重复增加序列长度。
4. 题目要求 `O(n)`，单纯排序虽然正确，但时间复杂度为 `O(n log n)`，不满足进阶要求。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 | 期望输出 | 测试目的 |
|---|---|---:|---|
| B01 | `[100,4,200,1,3,2]` | `4` | 官方典型样例 |
| B02 | `[0,3,7,2,5,8,4,6,0,1]` | `9` | 较长连续序列及重复值 |
| B03 | `[1,0,1,2]` | `3` | 重复数字不能重复计数 |
| B04 | `[]` | `0` | 空数组 |
| B05 | `[7]` | `1` | 单元素数组 |
| B06 | `[-2,-1,0,2]` | `3` | 负数与零组成连续序列 |
| B07 | `[-1000000000,-999999999,1000000000]` | `2` | 约束边界附近的数值 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 空数组提前返回 | `[]` | 返回 0，不创建无意义的搜索过程 |
| 重复元素去重 | `[1,0,1,2]` | 集合只保留一个 `1` |
| 当前数字不是序列起点 | `[1,2,3,4]` 中的 `2、3、4` | 因为存在前驱，跳过重复扩展 |
| 当前数字是序列起点 | `[1,2,3,4]` 中的 `1` | 从 1 开始向右扩展 |
| 扩展遇到断点 | `[1,2,3,7,8]` | 1 的序列在 3 结束，7 开始另一段 |
| 负数序列 | `[-2,-1,0,2]` | `-2` 被识别为起点并扩展到 0 |

### 2.3 数值与复杂度检查

当前约束为 `[-10^9, 10^9]`，因此 `x-1` 和 `x+1` 不会发生 32 位整数溢出。若将算法迁移到完整的整数边界，应在计算前驱和后继时使用更宽整数类型。

## 三、解法一：排序后统计连续段

### 3.1 核心思想

数组没有顺序，直接判断连续关系比较困难。

一个自然的办法是先排序：

```text
原数组：[100, 4, 200, 1, 3, 2]
排序后：[1, 2, 3, 4, 100, 200]
```

排序之后，连续数字会相邻出现。我们只需要从左到右扫描：

- 当前值与前一个值相同：这是重复元素，跳过。
- 当前值比前一个值大 1：当前连续段长度加 1。
- 否则：上一段结束，当前元素开启新段。

这是一种容易理解、容易实现的基线方案，但排序本身需要 `O(n log n)` 时间。

### 3.2 执行步骤

1. 如果数组为空，直接返回 `0`。
2. 复制输入数组，避免排序过程修改调用方数据。
3. 对副本升序排序。
4. 初始化当前连续段长度 `current = 1`，最大长度 `best = 1`。
5. 从第二个元素开始遍历排序数组。
6. 如果当前值与前一个值相同，跳过，避免重复计数。
7. 如果当前值恰好比前一个值大 1，增加当前连续段长度。
8. 否则，将当前连续段长度重置为 1。
9. 每轮更新最大长度，最后返回 `best`。

### 3.3 手工推演

输入 `[100,4,200,1,3,2]`，排序后为 `[1,2,3,4,100,200]`：

| 当前元素 | 与前一个元素的关系 | 当前连续长度 | 最大长度 |
|---:|---|---:|---:|
| 1 | 首元素，开启新段 | 1 | 1 |
| 2 | `2 = 1 + 1` | 2 | 2 |
| 3 | `3 = 2 + 1` | 3 | 3 |
| 4 | `4 = 3 + 1` | 4 | 4 |
| 100 | 与 4 不连续，重新开始 | 1 | 4 |
| 200 | 与 100 不连续，重新开始 | 1 | 4 |

最终答案为 4。

### 3.4 正确性依据

排序后，相同数值相邻，且任意两个不同数值按升序排列。对于每个位置：

- 如果当前值等于前一个值，跳过不会遗漏新的连续数值。
- 如果当前值等于前一个值加 1，它恰好延长当前连续段。
- 如果当前值与前一个值不连续，那么任何跨越该断点的连续序列都不可能存在。

因此扫描过程中维护的 `current` 始终是以当前元素结尾的连续段长度，`best` 则是已经扫描部分的最长连续段长度。遍历结束后，`best` 就是全局答案。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>
#include <string.h>

static int compareInt(const void* a, const void* b) {
    int x = *(const int*)a;
    int y = *(const int*)b;
    // 不使用 x - y 比较，避免比较器本身发生整数溢出
    return (x > y) - (x < y);
}

int longestConsecutive(int* nums, int numsSize) {
    if (numsSize == 0) return 0;

    int* sorted = (int*)malloc(numsSize * sizeof(int));
    memcpy(sorted, nums, numsSize * sizeof(int));

    // 排序副本，保留调用方传入数组的原始顺序
    qsort(sorted, numsSize, sizeof(int), compareInt);

    int current = 1;
    int best = 1;

    for (int i = 1; i < numsSize; i++) {
        if (sorted[i] == sorted[i - 1]) {
            continue; // 重复值不增加连续序列长度
        }

        if ((long long)sorted[i - 1] + 1 == sorted[i]) {
            current++;
        } else {
            current = 1; // 遇到断点，当前元素开启新序列
        }

        if (current > best) best = current;
    }

    free(sorted);
    return best;
}
```

```cpp
#include <algorithm>
#include <vector>
using namespace std;

class Solution {
public:
    int longestConsecutive(vector<int>& nums) {
        if (nums.empty()) return 0;

        vector<int> sorted = nums;

        // 排序副本，避免修改原数组
        sort(sorted.begin(), sorted.end());

        int current = 1;
        int best = 1;

        for (int i = 1; i < (int)sorted.size(); i++) {
            if (sorted[i] == sorted[i - 1]) {
                continue; // 相同数字只计算一次
            }

            if ((long long)sorted[i - 1] + 1 == sorted[i]) {
                current++;
            } else {
                current = 1; // 不连续时从当前数字重新计数
            }

            best = max(best, current);
        }
        return best;
    }
};
```

```java
import java.util.Arrays;

class Solution {
    public int longestConsecutive(int[] nums) {
        if (nums.length == 0) return 0;

        int[] sorted = nums.clone();

        // 对副本排序，避免改变输入数组
        Arrays.sort(sorted);

        int current = 1;
        int best = 1;

        for (int i = 1; i < sorted.length; i++) {
            if (sorted[i] == sorted[i - 1]) {
                continue; // 跳过重复值
            }

            if ((long) sorted[i - 1] + 1 == sorted[i]) {
                current++;
            } else {
                current = 1; // 当前值成为新连续段的起点
            }

            best = Math.max(best, current);
        }
        return best;
    }
}
```

```python
from typing import List

class Solution:
    def longestConsecutive(self, nums: List[int]) -> int:
        if not nums:
            return 0

        # 排序副本，不改变调用方的原数组
        ordered = sorted(nums)

        current = 1
        best = 1

        for i in range(1, len(ordered)):
            if ordered[i] == ordered[i - 1]:
                continue  # 重复值不能重复增加长度

            if ordered[i] == ordered[i - 1] + 1:
                current += 1
            else:
                current = 1  # 遇到断点，开启新连续段

            # best 始终记录已经扫描部分的最大连续段长度
            best = max(best, current)

        return best
```

```javascript
var longestConsecutive = function(nums) {
    if (nums.length === 0) return 0;

    // 创建排序副本，避免修改原数组
    const ordered = [...nums].sort((a, b) => a - b);

    let current = 1;
    let best = 1;

    for (let i = 1; i < ordered.length; i++) {
        if (ordered[i] === ordered[i - 1]) {
            continue; // 相同数值只计入一次
        }

        if (ordered[i] === ordered[i - 1] + 1) {
            current++;
        } else {
            current = 1; // 不连续时重新开始统计
        }

        best = Math.max(best, current);
    }

    return best;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(n log n)`。排序占主导，排序后的单次扫描为 `O(n)`。
- **额外空间复杂度：** `O(n)`。实现为了不修改输入，复制了一份数组；排序算法自身还可能使用额外工作空间。
- 如果业务允许原地修改输入，可以直接排序原数组，减少显式复制，但会改变调用方的数据。

## 四、解法二：哈希集合 + 只从序列起点扩展（推荐解法）

### 4.1 核心思想

排序法解决了“如何让连续数字相邻”的问题，但排序仍然需要 `O(n log n)`。

现在换一个角度：题目只关心某个数字是否存在，不关心它在数组中的位置，也不关心原数组顺序。

这正是 `HashSet` 擅长的事情。

先把数组中的数字放入集合，重复元素会自然合并。然后，对集合中的每个数字 `x`：

- 如果 `x-1` 存在，说明 `x` 不是某段连续序列的起点，跳过。
- 如果 `x-1` 不存在，说明 `x` 是某段连续序列的最小值，从 `x` 开始不断检查 `x+1、x+2……` 是否存在。

**关键优化：只从连续段的起点开始扩展。**

例如集合中有 `{1,2,3,4,100,200}`：

- `1` 的前驱 `0` 不存在，因此从 1 开始扩展。
- `2、3、4` 的前驱都存在，不需要再次扩展。
- `100` 和 `200` 分别是独立序列的起点。

### 4.2 执行步骤

1. 创建空哈希集合 `set`。
2. 遍历原数组，把所有数字放入集合，自动去除重复值。
3. 初始化最大长度 `best = 0`。
4. 遍历集合中的每个数字 `x`。
5. 查询 `x-1` 是否存在；如果存在，说明 `x` 不是序列起点，直接跳过。
6. 如果 `x-1` 不存在，令 `current = x`、`length = 1`。
7. 反复查询 `current+1` 是否存在；存在就将 `current` 加 1，并增加长度。
8. 当前连续段结束后，更新 `best`。
9. 遍历结束，返回 `best`。

### 4.3 手工推演

输入 `[100,4,200,1,3,2]`，去重后得到集合 `{100,4,200,1,3,2}`。

| 当前数字 | `x-1` 是否存在 | 是否作为起点扩展 | 找到的连续段 |
|---:|---|---|---|
| 100 | 否 | 是 | `[100]`，长度 1 |
| 4 | 是，3 存在 | 否 | 跳过 |
| 200 | 否 | 是 | `[200]`，长度 1 |
| 1 | 否 | 是 | `[1,2,3,4]`，长度 4 |
| 3 | 是，2 存在 | 否 | 跳过 |
| 2 | 是，1 存在 | 否 | 跳过 |

最终最大长度为 4。

### 4.4 正确性证明

考虑任意一段最大连续序列：

\\[
[a, a+1, a+2, \\ldots, b]
\\]

由于它是最大连续序列，`a-1` 一定不在集合中，而 `a+1` 到 `b` 都在集合中。

因此，算法遍历到 `a` 时会识别出它是起点，并向右扩展，准确统计出长度 `b-a+1`。

对于序列内部的任意数字 `x > a`，其前驱 `x-1` 已经存在，所以算法不会再次从它开始扩展。这样既不会漏掉任何连续段，也避免了对同一段重复扫描。

每一段连续序列都恰好从它的最小值开始被完整统计，取所有段长度的最大值就是题目答案。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdint.h>
#include <stdlib.h>

static uint32_t hashInt(int value) {
    // 对整数位模式做混合，降低简单取模带来的聚集
    uint32_t x = (uint32_t)value;
    x ^= x >> 16;
    x *= 0x7feb352dU;
    x ^= x >> 15;
    x *= 0x846ca68bU;
    x ^= x >> 16;
    return x;
}

static int containsValue(const int* keys, const unsigned char* used,
                         int capacity, int value) {
    uint32_t slot = hashInt(value) & (uint32_t)(capacity - 1);

    // 遇到空槽说明该值从未插入；冲突时继续线性探测
    while (used[slot]) {
        if (keys[slot] == value) return 1;
        slot = (slot + 1) & (uint32_t)(capacity - 1);
    }
    return 0;
}

static void insertValue(int* keys, unsigned char* used,
                        int capacity, int value) {
    uint32_t slot = hashInt(value) & (uint32_t)(capacity - 1);

    // 已存在的值不重复插入，集合语义由此实现
    while (used[slot] && keys[slot] != value) {
        slot = (slot + 1) & (uint32_t)(capacity - 1);
    }
    if (!used[slot]) {
        used[slot] = 1;
        keys[slot] = value;
    }
}

int longestConsecutive(int* nums, int numsSize) {
    if (numsSize == 0) return 0;

    int capacity = 1;
    while (capacity < numsSize * 2) capacity <<= 1;

    int* keys = (int*)malloc(capacity * sizeof(int));
    unsigned char* used = (unsigned char*)calloc(capacity, sizeof(unsigned char));

    // 先建立去重集合，后续只需要判断某个整数是否存在
    for (int i = 0; i < numsSize; i++) {
        insertValue(keys, used, capacity, nums[i]);
    }

    int best = 0;

    for (int i = 0; i < capacity; i++) {
        if (!used[i]) continue;

        int start = keys[i];

        // 存在前驱时，当前数字不是序列起点，不重复扩展
        if (containsValue(keys, used, capacity, start - 1)) {
            continue;
        }

        int current = start;
        int length = 1;

        // 只有从起点出发，才向右连续查找后继
        while (containsValue(keys, used, capacity, current + 1)) {
            current++;
            length++;
        }

        if (length > best) best = length;
    }

    free(keys);
    free(used);
    return best;
}
```

```cpp
#include <algorithm>
#include <unordered_set>
#include <vector>
using namespace std;

class Solution {
public:
    int longestConsecutive(vector<int>& nums) {
        unordered_set<int> values;
        values.reserve(nums.size() * 2);

        // 集合去重，并提供平均 O(1) 的存在性查询
        for (int x : nums) {
            values.insert(x);
        }

        int best = 0;

        for (int x : values) {
            // 前驱存在时，x 位于某个连续段内部
            if (values.find(x - 1) != values.end()) {
                continue;
            }

            int current = x;
            int length = 1;

            // 从唯一的序列起点开始，逐个检查后继
            while (values.find(current + 1) != values.end()) {
                current++;
                length++;
            }

            best = max(best, length);
        }

        return best;
    }
};
```

```java
import java.util.HashSet;
import java.util.Set;

class Solution {
    public int longestConsecutive(int[] nums) {
        Set<Integer> values = new HashSet<>();

        // HashSet 自动去重，后续只关心数字是否存在
        for (int x : nums) {
            values.add(x);
        }

        int best = 0;

        for (int x : values) {
            // 如果 x - 1 存在，说明当前数字不是连续段起点
            if (values.contains(x - 1)) {
                continue;
            }

            int current = x;
            int length = 1;

            // 从起点向右扩展，每找到一个后继就增加长度
            while (values.contains(current + 1)) {
                current++;
                length++;
            }

            best = Math.max(best, length);
        }

        return best;
    }
}
```

```python
from typing import List

class Solution:
    def longestConsecutive(self, nums: List[int]) -> int:
        values = set(nums)
        best = 0

        for x in values:
            # 有前驱的数字属于已有连续段内部，不从这里重复搜索
            if x - 1 in values:
                continue

            current = x
            length = 1

            # 只从连续段最小值开始向右扩展
            while current + 1 in values:
                current += 1
                length += 1

            best = max(best, length)

        return best
```

```javascript
var longestConsecutive = function(nums) {
    const values = new Set(nums);
    let best = 0;

    for (const x of values) {
        // 前驱存在意味着当前数字不是连续段的起点
        if (values.has(x - 1)) {
            continue;
        }

        let current = x;
        let length = 1;

        // 从起点连续查询后继，直到遇到第一个缺失值
        while (values.has(current + 1)) {
            current++;
            length++;
        }

        best = Math.max(best, length);
    }

    return best;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** 期望 `O(n)`。建立集合需要期望 `O(n)`；随后遍历集合。虽然存在内层 `while`，但每一段只从起点扩展，序列内部元素不会再次作为起点，因此所有扩展过程合计只会访问线性数量的元素。哈希集合操作的平均时间复杂度为 `O(1)`。
- **额外空间复杂度：** `O(n)`。集合最多保存 `n` 个不同数字。
- **复杂度边界：** 这里的 `O(n)` 是基于哈希集合平均查询成本的期望复杂度，不应表述为任何哈希实现下都严格保证的最坏情况 `O(n)`。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 排序扫描 | 排序后统计相邻连续数字 | `O(n log n)` | `O(n)`（复制输入） | 过程直观，容易验证 | 不满足题目要求的 `O(n)` |
| 哈希集合 | 只从不存在前驱的数字开始扩展 | 期望 `O(n)` | `O(n)` | 不需要排序，满足进阶要求 | 依赖哈希集合的平均查询性能 |

**推荐选择：** 如果题目只要求正确结果，排序法是清晰的基线；但本题明确要求 `O(n)`，因此应使用哈希集合，并且必须加入“只从序列起点扩展”的判断。仅仅把数组放入集合、然后对每个元素都向右查找，仍然可能重复扫描同一段序列，最坏会退化。

**题型识别信号：**

> 数据无序，但核心操作只是判断某个值是否存在；并且可以通过前驱/后继关系识别一段结构的起点——考虑 `HashSet` 与起点扩展。

这道题最值得记住的不是 `while (set.contains(x + 1))`，而是：**先找到每段连续结构唯一的起点，再处理整段，避免重复工作。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-283', 'LeetCode 283｜移动零：快慢指针、稳定压缩与原地交换', '从原地修改和非零元素相对顺序不变这两个约束出发，推导快慢指针稳定压缩，再比较尾部补零与原地交换两种实现。文章通过区间不变量、写操作分析、边界测试解释为什么算法能够在 O(n) 时间和 O(1) 额外空间内完成移动。', '## 一、题目描述

**题目：** 移动零（Move Zeroes）

**题目来源：** [LeetCode 283. 移动零](https://leetcode.cn/problems/move-zeroes/description/)  
**题目难度：** 简单  
**所属专题：** 双指针

给定一个整数数组 `nums`，要求将数组中所有的 `0` 移动到数组末尾，同时保持所有非零元素的相对顺序不变。

必须在**原数组上进行操作**，不能通过创建另一个数组来完成最终结果。

**输入：**

- `nums`：整数数组，长度满足 `1 <= nums.length <= 10^4`。
- `nums[i]` 的范围为 `[-2^31, 2^31 - 1]`。

**输出：** 不需要返回新数组，直接修改输入数组，使所有非零元素保持原有相对顺序并集中在前面，所有零位于末尾。

**示例：**

```text
输入：nums = [0,1,0,3,12]
输出：[1,3,12,0,0]
解释：非零元素 1、3、12 的相对顺序保持不变。
```

```text
输入：nums = [0]
输出：[0]
解释：数组只有一个元素，不需要移动。
```

**容易误解的地方：**

1. 题目要求原地修改，不能把新数组作为最终结果返回。
2. 非零元素的相对顺序必须保持，这意味着不能随意交换任意两个非零元素。
3. 这里判断的是数值是否等于 `0`，负数、正数都属于非零元素。
4. 原地操作不等于绝对不能使用变量；使用几个指针或计数变量仍然是 `O(1)` 额外空间。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 | 期望输出 | 测试目的 |
|---|---|---|---|
| B01 | `[0,1,0,3,12]` | `[1,3,12,0,0]` | 官方典型样例 |
| B02 | `[0]` | `[0]` | 单元素零 |
| B03 | `[1,2,3]` | `[1,2,3]` | 没有零，不应改变 |
| B04 | `[0,0,0]` | `[0,0,0]` | 全部为零 |
| B05 | `[1,0,2,0,3]` | `[1,2,3,0,0]` | 多个零分散出现 |
| B06 | `[-1,0,2,0,-3]` | `[-1,2,-3,0,0]` | 负数也是非零元素 |
| B07 | `[0,1,2,3]` | `[1,2,3,0]` | 零位于数组开头 |

本题是原地修改题，测试时不能只检查返回值；应检查函数执行后原数组的内容是否等于期望数组。

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 快指针遇到零 | `[0,1,0,3]` | 不移动非零写入位置 |
| 快指针遇到非零 | `[0,1,0,3]` | 将非零元素写入当前有效前缀 |
| 快慢指针重合 | `[1,2,3]` | 不进行没有意义的自交换 |
| 快慢指针分离 | `[0,1,2]` | 将后面的非零元素向前移动 |
| 尾部补零 | `[0,1,0,3]` | 非零元素压缩后，剩余位置全部变成零 |
| 全零数组 | `[0,0,0]` | 有效非零前缀长度为 0，整个数组保持为零 |

### 2.3 不变量检查

使用快慢指针时，可以维护如下不变量：

- `fast` 左侧的元素已经全部检查过。
- `slow` 表示下一个非零元素应该写入的位置。
- 在处理当前 `fast` 之前，区间 `[0, slow)` 保存着已经扫描到的所有非零元素，且相对顺序不变。

这个不变量是理解原地稳定压缩的关键。

## 三、解法一：快慢指针覆盖写入 + 尾部补零

### 3.1 核心思想

题目真正要求的是：把所有非零元素按照原来的顺序放到数组前面。

因此，可以把数组看作两个区域：

```text
[ 已经整理好的非零元素 | 尚未处理的元素 ]
```

使用两个指针：

- `fast`：负责从左到右扫描每个元素。
- `slow`：指向下一个非零元素应该写入的位置。

当 `fast` 遇到非零元素时，就把它写到 `slow` 位置，然后 `slow` 向右移动。扫描结束后，`slow` 左侧已经保存了所有非零元素，剩余位置统一补零。

这本质上是**稳定过滤（Stable Compaction）**：保留符合条件的元素及其相对顺序，再把空出来的位置填成零。

### 3.2 执行步骤

1. 初始化 `slow = 0`，表示非零元素的下一个写入位置。
2. 使用 `fast` 从数组下标 0 遍历到末尾。
3. 如果 `nums[fast] == 0`，跳过，不改变 `slow`。
4. 如果 `nums[fast] != 0`，说明发现一个需要保留的元素。
5. 将该元素写入 `nums[slow]`，然后 `slow++`。
6. 遍历结束后，区间 `[0, slow)` 已经是原顺序的全部非零元素。
7. 从 `slow` 开始遍历到数组末尾，将剩余位置设置为 0。

实现中可以在写入前判断 `slow != fast`，避免元素本来就在正确位置时进行一次无意义的写操作。

### 3.3 手工推演

输入：`[0,1,0,3,12]`

| fast | 当前元素 | 操作 | 数组状态 | slow |
|---:|---:|---|---|---:|
| 0 | 0 | 跳过 | `[0,1,0,3,12]` | 0 |
| 1 | 1 | 写入下标 0 | `[1,1,0,3,12]` | 1 |
| 2 | 0 | 跳过 | `[1,1,0,3,12]` | 1 |
| 3 | 3 | 写入下标 1 | `[1,3,0,3,12]` | 2 |
| 4 | 12 | 写入下标 2 | `[1,3,12,3,12]` | 3 |

扫描结束后，`[0,3)` 已经是正确的非零前缀。再把下标 3 和 4 补零，得到：

```text
[1, 3, 12, 0, 0]
```

注意：扫描时数组中可能暂时存在重复值，这是因为前面的元素被覆盖了，而后面的旧值尚未清理。只要 `fast` 始终向右扫描，尚未读取的元素不会被提前覆盖。

### 3.4 正确性依据

处理到下标 `fast` 时，假设 `[0, slow)` 已经按照原顺序保存了此前扫描到的全部非零元素。

- 如果当前元素为零，它不应该进入非零前缀，`slow` 不变，不变量继续成立。
- 如果当前元素非零，将它写到 `slow` 位置，恰好追加到此前所有非零元素之后，因此非零元素的相对顺序不会改变。
- `fast` 从左到右扫描，不会跳过任何输入元素。

所以扫描结束时，`[0, slow)` 恰好包含原数组所有非零元素，且顺序与原数组一致。将 `[slow, n)` 全部置零后，数组满足题目全部要求。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
void moveZeroes(int* nums, int numsSize) {
    int slow = 0;

    // fast 扫描原数组，slow 维护非零元素的连续写入位置
    for (int fast = 0; fast < numsSize; fast++) {
        if (nums[fast] != 0) {
            // 只有位置不同时才写入，避免无意义的自覆盖
            if (slow != fast) {
                nums[slow] = nums[fast];
            }
            slow++;
        }
    }

    // 非零元素已经稳定压缩到前缀，剩余位置统一补零
    for (int i = slow; i < numsSize; i++) {
        nums[i] = 0;
    }
}
```

```cpp
#include <utility>
#include <vector>
using namespace std;

class Solution {
public:
    void moveZeroes(vector<int>& nums) {
        int slow = 0;

        // fast 负责扫描，slow 负责写入下一个非零元素
        for (int fast = 0; fast < (int)nums.size(); fast++) {
            if (nums[fast] != 0) {
                // 已经位于正确位置时不执行赋值
                if (slow != fast) {
                    nums[slow] = nums[fast];
                }
                slow++;
            }
        }

        // 将非零前缀之后的所有位置清零
        for (int i = slow; i < (int)nums.size(); i++) {
            nums[i] = 0;
        }
    }
};
```

```java
class Solution {
    public void moveZeroes(int[] nums) {
        int slow = 0;

        // fast 遍历所有元素，slow 记录非零元素的写入位置
        for (int fast = 0; fast < nums.length; fast++) {
            if (nums[fast] != 0) {
                // 指针重合时元素已经就位，无需重复写入
                if (slow != fast) {
                    nums[slow] = nums[fast];
                }
                slow++;
            }
        }

        // 将压缩后留下的区间全部设置为零
        for (int i = slow; i < nums.length; i++) {
            nums[i] = 0;
        }
    }
}
```

```python
from typing import List

class Solution:
    def moveZeroes(self, nums: List[int]) -> None:
        slow = 0

        # fast 扫描数组，slow 指向下一个非零元素的写入位置
        for fast in range(len(nums)):
            if nums[fast] != 0:
                # 位置不同才覆盖，减少不必要的写操作
                if slow != fast:
                    nums[slow] = nums[fast]
                slow += 1

        # 非零元素已经稳定压缩，剩余位置全部补零
        for i in range(slow, len(nums)):
            nums[i] = 0
```

```javascript
var moveZeroes = function(nums) {
    let slow = 0;

    // fast 扫描原数组，slow 维护非零元素的写入位置
    for (let fast = 0; fast < nums.length; fast++) {
        if (nums[fast] !== 0) {
            // 指针不重合时才执行覆盖写入
            if (slow !== fast) {
                nums[slow] = nums[fast];
            }
            slow++;
        }
    }

    // 将非零前缀后面的区域全部填充为零
    for (let i = slow; i < nums.length; i++) {
        nums[i] = 0;
    }
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(n)`。第一次扫描每个元素一次，第二次最多补零 `n` 次。
- **额外空间复杂度：** `O(1)`。只使用 `slow`、`fast` 和循环变量，没有创建额外数组。
- **稳定性：** 稳定。非零元素按照原数组的扫描顺序写入前缀。
- **写操作：** 非零元素只在需要前移时写入，尾部再补零。若尾部本来就是零，仍可进一步增加判断以避免重复写入。

## 四、解法二：快慢指针交换（原地交换法）

### 4.1 核心思想

另一种思路是不先覆盖压缩，再单独填充零，而是直接把遇到的非零元素交换到前面。

仍然使用两个指针：

- `fast`：扫描数组。
- `slow`：指向当前第一个尚未被非零元素占据的位置。

当 `fast` 遇到非零元素时：

- 如果 `slow == fast`，说明该非零元素已经在正确位置，不需要交换。
- 如果 `slow != fast`，交换 `nums[slow]` 和 `nums[fast]`。
- 然后 `slow++`。

为什么交换不会打乱非零元素顺序？

因为 `slow` 左侧已经全部是此前遇到的非零元素；而 `fast` 按从左到右的顺序扫描。当前非零元素被放到已整理前缀的末尾，因此它仍然排在此前所有非零元素之后。被交换到 `fast` 位置的则是零，因为 `slow` 指向的正是当前第一个未填充位置。

### 4.2 执行步骤

1. 初始化 `slow = 0`。
2. 使用 `fast` 从左到右遍历数组。
3. 如果 `nums[fast] == 0`，跳过。
4. 如果 `nums[fast] != 0`：
   - 当 `slow != fast` 时，交换两个位置的值。
   - 将 `slow` 向右移动一位。
5. 遍历结束，所有非零元素已经位于前缀，零自然位于末尾。

### 4.3 手工推演

输入：`[0,1,0,3,12]`

| fast | 当前元素 | 操作 | 数组状态 | slow |
|---:|---:|---|---|---:|
| 0 | 0 | 跳过 | `[0,1,0,3,12]` | 0 |
| 1 | 1 | 交换下标 0、1 | `[1,0,0,3,12]` | 1 |
| 2 | 0 | 跳过 | `[1,0,0,3,12]` | 1 |
| 3 | 3 | 交换下标 1、3 | `[1,3,0,0,12]` | 2 |
| 4 | 12 | 交换下标 2、4 | `[1,3,12,0,0]` | 3 |

最终得到 `[1,3,12,0,0]`。

### 4.4 正确性依据

循环开始时，维持以下性质：

1. `[0, slow)` 全部为非零元素，并且顺序与原数组中已经扫描到的非零元素一致。
2. `[slow, fast)` 全部为零。
3. `[fast, n)` 尚未处理。

当 `fast` 遇到零时，第二条性质自然延伸到下一个位置。

当 `fast` 遇到非零值时，`nums[slow]` 必然是零（若 `slow == fast` 则无需交换）。交换后，非零值被追加到前缀末尾，零被放到当前扫描位置。随后 `slow` 增加，三条性质继续成立。

遍历结束时，所有非零元素位于前缀，剩余位置全部为零；由于非零元素按扫描顺序追加，稳定性也得到保证。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
void moveZeroes(int* nums, int numsSize) {
    int slow = 0;

    // fast 依次寻找非零元素，slow 指向第一个待填充位置
    for (int fast = 0; fast < numsSize; fast++) {
        if (nums[fast] != 0) {
            if (slow != fast) {
                // 将当前非零元素与前面的零交换
                int temp = nums[slow];
                nums[slow] = nums[fast];
                nums[fast] = temp;
            }
            slow++;
        }
    }
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    void moveZeroes(vector<int>& nums) {
        int slow = 0;

        // fast 寻找非零元素，slow 指向当前第一个零的位置
        for (int fast = 0; fast < (int)nums.size(); fast++) {
            if (nums[fast] != 0) {
                if (slow != fast) {
                    // 交换后非零元素进入前缀，零留在后方
                    swap(nums[slow], nums[fast]);
                }
                slow++;
            }
        }
    }
};
```

```java
class Solution {
    public void moveZeroes(int[] nums) {
        int slow = 0;

        // fast 按原顺序扫描，slow 指向下一个非零元素的位置
        for (int fast = 0; fast < nums.length; fast++) {
            if (nums[fast] != 0) {
                if (slow != fast) {
                    // 交换当前非零元素与前方的零
                    int temp = nums[slow];
                    nums[slow] = nums[fast];
                    nums[fast] = temp;
                }
                slow++;
            }
        }
    }
}
```

```python
from typing import List

class Solution:
    def moveZeroes(self, nums: List[int]) -> None:
        slow = 0

        # fast 按原顺序寻找非零元素
        for fast in range(len(nums)):
            if nums[fast] != 0:
                if slow != fast:
                    # 将非零元素交换到已整理前缀的末尾
                    nums[slow], nums[fast] = nums[fast], nums[slow]
                slow += 1
```

```javascript
var moveZeroes = function(nums) {
    let slow = 0;

    // fast 负责扫描，slow 负责维护非零元素前缀
    for (let fast = 0; fast < nums.length; fast++) {
        if (nums[fast] !== 0) {
            if (slow !== fast) {
                // 交换非零元素和前方的零
                [nums[slow], nums[fast]] = [nums[fast], nums[slow]];
            }
            slow++;
        }
    }
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n)`。只进行一次完整扫描。
- **额外空间复杂度：** `O(1)`。交换只使用一个临时变量，或语言提供的原地交换语法。
- **稳定性：** 稳定。非零元素按 `fast` 的扫描顺序进入前缀。
- **操作成本：** 只有 `slow != fast` 时才交换。交换通常需要多次赋值；它省去了单独的尾部补零阶段，但不意味着机器层面的写入次数一定少于覆盖法。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 覆盖写入 + 补零 | 稳定压缩非零元素，再清理尾部 | `O(n)` | `O(1)` | 写入逻辑清晰，容易分析稳定性 | 需要第二次扫描尾部 |
| 快慢指针交换 | 遇到非零元素时交换到前缀 | `O(n)` | `O(1)` | 一次扫描完成，零自然留在末尾 | 交换涉及多次赋值，不一定减少实际写入 |

**推荐选择：** 两种方法都符合原地、稳定的要求。学习时先掌握覆盖写入法，因为它直接体现“过滤 + 压缩”的思想；面试中再补充交换法，并解释两者在写操作上的区别。

**题型识别信号：**

> 要在原数组中保留某类元素的相对顺序，并将其他元素移动到后方——考虑快慢指针、稳定压缩或原地交换。

这道题的核心不是“把零换到最后”，而是：**用一个指针扫描，一个指针维护已经整理好的有效区间。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-11', 'LeetCode 11｜盛最多水的容器：从暴力枚举到对撞双指针', '从容器面积公式出发，先枚举所有边界组合，再通过短板效应推导左右对撞双指针。文章重点证明为什么移动较短边界能够安全排除搜索空间，并通过手工推演、正确性证明和复杂度分析解释 O(n²) 到 O(n) 的优化过程。', '## 一、题目描述

**题目：** 盛最多水的容器（Container With Most Water）

**题目来源：** [LeetCode 11. 盛最多水的容器](https://leetcode.cn/problems/container-with-most-water/description/)  
**题目难度：** 中等  
**所属专题：** 双指针

给定一个长度为 `n` 的整数数组 `height`。数组中第 `i` 个元素代表一条垂直线的高度，其横坐标为 `i`。从数组中选择两条线，它们与 x 轴共同构成一个容器，要求计算容器能够容纳的最大水量。

容器不能倾斜，水量由两条线中较短的一条决定。

**输入：**

- `height`：非负整数数组，长度满足 `2 <= height.length <= 10^5`。
- `height[i]` 的范围为 `[0, 10^4]`。

**输出：** 任意选择两条不同位置的线，计算它们形成的容器面积，并返回最大值。

两条线位于下标 `left` 和 `right` 时：

\\[
Area = (right-left)\\times \\min(height[left],height[right])
\\]

**示例：**

```text
输入：height = [1,8,6,2,5,4,8,3,7]
输出：49
解释：选择下标 1 和 8，高度分别为 8 和 7，宽度为 7，面积为 7 × 7 = 49。
```

```text
输入：height = [1,1]
输出：1
解释：宽度为 1，容器高度为 1，面积为 1。
```

**容易误解的地方：**

1. 容器高度不是两条线高度的平均值，而是较短线的高度。
2. 容器宽度是两个下标之差。
3. 不能只寻找最高的两条线；两条线之间的距离同样影响面积。
4. 双指针不是凭经验移动，而是基于“移动较高线不可能改善当前边界”的排除证明。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 | 期望输出 | 测试目的 |
|---|---|---:|---|
| B01 | `[1,8,6,2,5,4,8,3,7]` | `49` | 官方典型样例 |
| B02 | `[1,1]` | `1` | 最小长度 |
| B03 | `[1,2,1]` | `2` | 最优解位于一端与中间 |
| B04 | `[0,0,0,0]` | `0` | 所有高度为零 |
| B05 | `[4,3,2,1,4]` | `16` | 两端高度相同 |
| B06 | `[1,2,4,3]` | `4` | 中间较高线并不一定构成最优宽度 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 左边界更短 | `[1,8,6,2]`，初始左右端点 | 计算面积后移动左指针 |
| 右边界更短 | `[8,1,6,2]`，初始左右端点 | 计算面积后移动右指针 |
| 两边高度相等 | `[2,2]` | 移动任意一侧都可以，本实现移动右侧 |
| 更新最大面积 | `[1,8,6,2,5,4,8,3,7]` | 每轮比较当前面积与历史最大值 |
| 指针相遇 | 任意长度至少为 2 的数组 | `left < right` 不再成立，循环结束 |

### 2.3 面积与数值检查

最大宽度不超过 `10^5-1`，最大高度不超过 `10^4`，因此最大面积小于 `10^9`，在 32 位有符号整数范围内。Java、C、C++ 使用 `int` 计算符合当前题目约束；若迁移到更大的宽度或高度范围，应考虑更宽的整数类型。

## 三、解法一：双重枚举（暴力基线）

### 3.1 核心思想

任意两条不同的线都可以组成一个容器。最直接的方法是枚举所有可能的左右边界：

- 固定左边界 `i`。
- 枚举右边界 `j`，其中 `j > i`。
- 根据两条线中较短的一条计算容器面积。
- 用变量 `best` 保存最大面积。

这是一个典型的“枚举所有候选解并取最优值”的基线方法。

### 3.2 执行步骤

1. 初始化最大面积 `best = 0`。
2. 使用外层循环枚举左边界 `left`。
3. 使用内层循环枚举右边界 `right = left + 1`。
4. 计算宽度 `right - left`。
5. 计算容器高度 `min(height[left], height[right])`。
6. 两者相乘得到当前面积。
7. 更新 `best = max(best, area)`。
8. 所有数对枚举结束后返回 `best`。

### 3.3 正确性依据

任意合法容器都由一对下标 `i < j` 唯一确定。双重循环会枚举所有这样的下标对，因此不会遗漏任何候选容器。

算法对每个候选容器都按照题目给定的面积公式计算，并取最大值，所以最终结果就是所有合法容器中的最大面积。

### 3.4 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
int maxArea(int* height, int heightSize) {
    int best = 0;

    // 枚举每一个可能的左边界
    for (int left = 0; left < heightSize; left++) {
        // 右边界必须位于左边界右侧，保证两条线不同
        for (int right = left + 1; right < heightSize; right++) {
            int minHeight = height[left] < height[right]
                ? height[left] : height[right];

            // 面积由较短线高度和两线间距共同决定
            int area = (right - left) * minHeight;
            if (area > best) best = area;
        }
    }

    return best;
}
```

```cpp
#include <algorithm>
#include <vector>
using namespace std;

class Solution {
public:
    int maxArea(vector<int>& height) {
        int best = 0;

        // 枚举所有 left < right 的线段组合
        for (int left = 0; left < (int)height.size(); left++) {
            for (int right = left + 1; right < (int)height.size(); right++) {
                int width = right - left;
                int minHeight = min(height[left], height[right]);

                // 更新所有候选容器中的最大面积
                best = max(best, width * minHeight);
            }
        }

        return best;
    }
};
```

```java
class Solution {
    public int maxArea(int[] height) {
        int best = 0;

        // 外层固定左边界，内层枚举其右侧的所有边界
        for (int left = 0; left < height.length; left++) {
            for (int right = left + 1; right < height.length; right++) {
                int width = right - left;
                int minHeight = Math.min(height[left], height[right]);

                // 计算当前容器面积并维护最大值
                int area = width * minHeight;
                best = Math.max(best, area);
            }
        }

        return best;
    }
}
```

```python
from typing import List

class Solution:
    def maxArea(self, height: List[int]) -> int:
        best = 0

        # 枚举所有不同的左右边界组合
        for left in range(len(height)):
            for right in range(left + 1, len(height)):
                width = right - left
                min_height = min(height[left], height[right])

                # 计算当前容器面积并更新答案
                best = max(best, width * min_height)

        return best
```

```javascript
var maxArea = function(height) {
    let best = 0;

    // 枚举所有 left < right 的候选容器
    for (let left = 0; left < height.length; left++) {
        for (let right = left + 1; right < height.length; right++) {
            const width = right - left;
            const minHeight = Math.min(height[left], height[right]);

            // 保存目前找到的最大容器面积
            best = Math.max(best, width * minHeight);
        }
    }

    return best;
};
```

:::

### 3.5 复杂度分析

- **时间复杂度：** `O(n²)`。需要枚举 `n(n-1)/2` 对边界。
- **额外空间复杂度：** `O(1)`。只使用固定数量的变量。
- **局限：** 当 `n` 达到 `10^5` 时，候选数对数量约为 50 亿，无法满足题目要求的效率。

## 四、解法二：左右对撞双指针（推荐解法）

### 4.1 核心思想

暴力法枚举所有左右边界，但其中存在大量可以提前排除的候选解。

假设当前左右指针为 `left` 和 `right`，当前面积为：

\\[
A=(right-left)\\times\\min(height[left],height[right])
\\]

容器的高度由较短的一侧决定。

假设左边更短，即：

\\[
height[left] \\le height[right]
\\]

现在考虑是否应该移动右指针。

如果保持左边界不变，把右边界从 `right` 向左移动到 `right''`：

- 新宽度一定更小：`right'' - left < right - left`。
- 新容器高度不可能超过当前左边界高度：`min(height[left], height[right'']) <= height[left]`。

因此：

\\[
A'' < A
\\]

也就是说，保留较短的左边界、移动较高的右边界，不可能得到比当前面积更大的结果。所有这些候选方案都可以排除。

所以应该移动**较短的那一侧**，希望在宽度缩小的同时，找到更高的短板，从而有机会增大面积。

### 4.2 执行步骤

1. 初始化 `left = 0`、`right = n - 1`。
2. 初始化最大面积 `best = 0`。
3. 当 `left < right` 时，计算当前宽度。
4. 取左右高度的较小值，计算当前面积。
5. 更新最大面积。
6. 如果左边高度更小，`left++`。
7. 否则，`right--`。两边高度相等时移动右指针也完全正确。
8. 当左右指针相遇时，所有仍可能优于已知答案的候选边界都已处理，返回 `best`。

### 4.3 手工推演

输入：`[1,8,6,2,5,4,8,3,7]`

| left | right | 左高度 | 右高度 | 当前面积 | 移动方向 |
|---:|---:|---:|---:|---:|---|
| 0 | 8 | 1 | 7 | 8 | 左侧较短，左移 |
| 1 | 8 | 8 | 7 | 49 | 右侧较短，右移 |
| 1 | 7 | 8 | 3 | 18 | 右侧较短，右移 |
| 1 | 6 | 8 | 8 | 40 | 相等，移动右侧 |
| 1 | 5 | 8 | 4 | 16 | 右侧较短，右移 |
| 1 | 4 | 8 | 5 | 15 | 右侧较短，右移 |
| 1 | 3 | 8 | 2 | 4 | 右侧较短，右移 |
| 1 | 2 | 8 | 6 | 6 | 右侧较短，右移 |

最大面积为 49。

这里有一个重要观察：当指针位于 `[1,8]` 时，当前面积已经是 49。继续移动较短的右侧，虽然宽度越来越小，但仍有机会找到更高的右边界；移动较高的左侧则无法突破当前短板高度的限制。

### 4.4 正确性证明

设当前左右边界为 `L` 和 `R`。

不妨假设 `height[L] <= height[R]`。当前面积为：

\\[
A=(R-L)\\times height[L]
\\]

对于任何尚未检查且仍然使用左边界 `L` 的候选右边界 `R''`，都有 `L < R'' < R`。因此：

\\[
R''-L < R-L
\\]

并且：

\\[
\\min(height[L],height[R'']) \\le height[L]
\\]

所以：

\\[
A'' < A
\\]

这说明：在当前左边界不变的所有剩余候选中，没有一个能优于当前面积。我们可以安全地丢弃左边界 `L`，移动 `left`。

当右边更短时，完全对称地可以证明应该移动右边界。

每次移动都排除一个不可能产生更优答案的边界。初始时所有候选都包含在搜索区间内，最终指针相遇时搜索结束；由于每次只排除已被证明不可能更优的候选，因此算法不会遗漏全局最优解。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
int maxArea(int* height, int heightSize) {
    int left = 0;
    int right = heightSize - 1;
    int best = 0;

    // 两端向中间收缩，每一步都排除较短边界
    while (left < right) {
        int width = right - left;
        int minHeight = height[left] < height[right]
            ? height[left] : height[right];

        // 先计算当前容器，再决定移动哪一侧
        int area = width * minHeight;
        if (area > best) best = area;

        // 较短的一侧限制水量，只有移动它才可能提高短板
        if (height[left] < height[right]) {
            left++;
        } else {
            right--;
        }
    }

    return best;
}
```

```cpp
#include <algorithm>
#include <vector>
using namespace std;

class Solution {
public:
    int maxArea(vector<int>& height) {
        int left = 0;
        int right = (int)height.size() - 1;
        int best = 0;

        // 对撞指针逐步缩小候选边界区间
        while (left < right) {
            int width = right - left;
            int minHeight = min(height[left], height[right]);

            // 当前面积可能成为全局最优解
            best = max(best, width * minHeight);

            // 移动较短边界，尝试寻找更高的限制边
            if (height[left] < height[right]) {
                left++;
            } else {
                right--;
            }
        }

        return best;
    }
};
```

```java
class Solution {
    public int maxArea(int[] height) {
        int left = 0;
        int right = height.length - 1;
        int best = 0;

        // 左右指针向中间收缩，直到没有合法边界对
        while (left < right) {
            int width = right - left;
            int minHeight = Math.min(height[left], height[right]);

            // 先记录当前面积，不能只在移动后计算
            int area = width * minHeight;
            best = Math.max(best, area);

            // 移动较短的一侧，才有机会改善容器高度上限
            if (height[left] < height[right]) {
                left++;
            } else {
                right--;
            }
        }

        return best;
    }
}
```

```python
from typing import List

class Solution:
    def maxArea(self, height: List[int]) -> int:
        left = 0
        right = len(height) - 1
        best = 0

        # 左右边界不断向中间收缩
        while left < right:
            width = right - left
            min_height = min(height[left], height[right])

            # 计算当前边界组成的容器面积
            best = max(best, width * min_height)

            # 较短边是当前容器的瓶颈，优先尝试替换它
            if height[left] < height[right]:
                left += 1
            else:
                right -= 1

        return best
```

```javascript
var maxArea = function(height) {
    let left = 0;
    let right = height.length - 1;
    let best = 0;

    // 从数组两端开始，逐步排除不可能更优的边界
    while (left < right) {
        const width = right - left;
        const minHeight = Math.min(height[left], height[right]);

        // 更新当前能够得到的最大面积
        best = Math.max(best, width * minHeight);

        // 移动较短边界，尝试找到更高的短板
        if (height[left] < height[right]) {
            left++;
        } else {
            right--;
        }
    }

    return best;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n)`。左右指针每轮至少移动一个位置，最多移动 `n-1` 次。
- **额外空间复杂度：** `O(1)`。只使用左右指针、面积和高度变量。
- **算法策略：** 贪心式排除搜索空间。它不是简单地“每次选一个看起来更好的方向”，而是通过短板性质证明另一种移动方式不可能得到更优解。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 双重枚举 | 检查所有左右边界组合 | `O(n²)` | `O(1)` | 最容易理解，可作为正确性基线 | 大数据规模下不可用 |
| 对撞双指针 | 每次移动较短边界 | `O(n)` | `O(1)` | 线性时间，空间常数 | 必须理解并能证明移动策略 |

**推荐选择：** 面试中直接使用左右对撞双指针，但必须能够解释为什么移动较短边界。只说“因为这样面积可能更大”是不充分的；关键论证是：固定较短边界、移动较高边界时，宽度变小且高度上限不变，面积不可能变大。

**题型识别信号：**

> 数组表示一组位置或边界，需要在满足某种约束的两端之间寻找最优组合，并且能够证明某一侧的边界可以安全排除——考虑对撞双指针。

这道题训练的是：**通过数学性质排除搜索空间，而不是把所有候选组合都计算一遍。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-15', 'LeetCode 15｜三数之和：排序、双指针与重复元素去重', '从三重枚举建立基线，将三数之和转化为固定一个数后的两数之和，再利用排序单调性推导对撞双指针。文章系统分析外层固定值去重、左右指针移动、命中后跳过重复值和正数剪枝，提供五种语言实现及 O(n²) 复杂度证明。', '## 一、题目描述

**题目：** 三数之和（3Sum）

**题目来源：** [LeetCode 15. 三数之和](https://leetcode.cn/problems/3sum/description/)  
**题目难度：** 中等  
**所属专题：** 双指针

给定一个整数数组 `nums`，要求找出所有满足以下条件的三元组：

\\[
nums[i] + nums[j] + nums[k] = 0
\\]

并且三个下标必须互不相同。返回所有不重复的三元组。

**输入：**

- `nums`：整数数组，长度满足 `3 <= nums.length <= 3000`。
- `nums[i]` 的范围为 `[-10^5, 10^5]`。

**输出：** 所有元素和为 0 的不重复三元组。三元组内部顺序和三元组之间的顺序均不作要求，但不能重复返回同一组数值组合。

**示例：**

```text
输入：nums = [-1,0,1,2,-1,-4]
输出：[[-1,-1,2],[-1,0,1]]
解释：两组不同的三元组之和均为 0。
```

```text
输入：nums = [0,1,1]
输出：[]
解释：不存在三个不同位置的元素，使它们的和为 0。
```

```text
输入：nums = [0,0,0]
输出：[[0,0,0]]
解释：三个零可以组成一个合法三元组，但只能返回一次。
```

**容易误解的地方：**

1. 题目要求返回所有三元组，不是只返回其中一组。
2. 下标必须互不相同，但元素值允许相同，例如 `[0,0,0]`。
3. 不能只按下标去重，题目要求的是三元组的数值组合不重复。
4. 排序后可以利用单调性使用双指针，但必须额外处理重复元素。
5. 当前题目要求和为 0；如果目标值改变，算法主体仍可迁移，只需修改目标和及剪枝条件。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 | 期望输出（顺序任意） | 测试目的 |
|---|---|---|---|
| B01 | `[-1,0,1,2,-1,-4]` | `[[-1,-1,2],[-1,0,1]]` | 官方典型样例 |
| B02 | `[0,1,1]` | `[]` | 不存在合法三元组 |
| B03 | `[0,0,0]` | `[[0,0,0]]` | 三个相同元素值 |
| B04 | `[0,0,0,0]` | `[[0,0,0]]` | 多个相同解只能返回一次 |
| B05 | `[-2,0,1,1,2]` | `[[-2,0,2],[-2,1,1]]` | 多种组合及重复元素 |
| B06 | `[-1,-1,-1,2,2]` | `[[-1,-1,2]]` | 多个相同值产生同一解 |
| B07 | `[-4,-2,-2,-2,0,1,2,3]` | `[[-4,1,3],[-2,0,2]]` | 负数、零、正数及重复值混合 |

测试时应把每个三元组内部排序，再把整个结果集合排序后比较，不能依赖返回顺序。

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 固定元素重复 | `[-1,-1,0,1,2]` | 第二次固定相同的 `-1` 时跳过 |
| 和小于目标 | `[-1,0,1]` | 左指针右移，使和增大 |
| 和大于目标 | `[-1,0,2]` | 右指针左移，使和减小 |
| 和等于目标 | `[-1,0,1]` | 保存三元组，并同时移动左右指针 |
| 左侧重复值 | `[-2,0,0,2]` | 找到解后跳过重复左值 |
| 右侧重复值 | `[-2,0,2,2]` | 找到解后跳过重复右值 |
| 全零解 | `[0,0,0,0]` | 只添加一次 `[0,0,0]` |

### 2.3 数值与边界检查

当前元素范围为 `[-10^5, 10^5]`，三个数之和绝对值最大为 `3×10^5`，不会导致 32 位整数溢出。实现中仍使用更宽整数类型计算三数之和，便于迁移到更大数值范围时保持安全。

## 三、解法一：排序 + 三重枚举（暴力基线）

### 3.1 核心思想

最直接的方法是枚举三个不同下标 `i < j < k`，检查：

\\[
nums[i] + nums[j] + nums[k] = 0
\\]

如果直接按照原数组枚举，找到的三元组可能以不同顺序出现，去重会比较麻烦。

因此先对数组排序：

```text
原数组：[-1,0,1,2,-1,-4]
排序后：[-4,-1,-1,0,1,2]
```

排序后，同一个数值的重复元素会相邻。只要在三层循环中跳过重复的固定值和重复候选值，就可以保证每个数值组合只添加一次。

这仍然是暴力枚举，因为核心工作依然是检查三元组，时间复杂度为 `O(n³)`。排序只是让去重变得简单。

### 3.2 执行步骤

1. 对数组升序排序。
2. 使用三层循环枚举 `i < j < k`。
3. 如果 `i` 与前一个固定值相同，跳过当前 `i`，避免重复的第一项。
4. 如果 `j` 与当前 `i` 后面的前一个值相同，跳过当前 `j`。
5. 如果 `k` 与当前 `j` 后面的前一个值相同，跳过当前 `k`。
6. 计算三个数之和。
7. 如果和为 0，将当前三个数加入结果。
8. 如果不为 0，继续枚举后续组合。
9. 所有组合检查结束后返回结果。

### 3.3 手工推演

排序后：`[-4,-1,-1,0,1,2]`

固定 `i = 1`，即第一个 `-1`：

- `j = 2`，值为 `-1`，`k = 5`，值为 `2`，和为 0，加入 `[-1,-1,2]`。
- `j = 3`，值为 `0`，`k = 4`，值为 `1`，和为 0，加入 `[-1,0,1]`。
- 后续重复的 `j`、`k` 值被跳过。

当外层循环再次遇到第二个 `-1` 时，因为它与前一个固定值相同，所以跳过，不会重复生成同样的三元组。

### 3.4 正确性依据

排序不会改变数组中元素的多重集合，因此不会改变合法三元组的存在性。

所有合法下标组合都满足 `i < j < k`，三重循环会枚举这些组合。重复跳过规则只跳过与前一个位置数值相同的候选值，而相同数值在当前层产生的三元组数值组合完全相同，因此跳过不会遗漏新的数值组合。

算法仅在三数之和为 0 时添加结果，所以每个输出三元组都合法；通过三层循环的重复值跳过，每个数值组合只会被添加一次。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

static int compareInt(const void* a, const void* b) {
    int x = *(const int*)a;
    int y = *(const int*)b;
    // 使用比较关系而不是 x - y，避免比较器整数溢出
    return (x > y) - (x < y);
}

static void appendTriplet(int*** result, int** columns,
                          int* size, int* capacity,
                          int a, int b, int c) {
    // 结果数组按倍数扩容，避免预先分配过大的二维数组
    if (*size == *capacity) {
        int newCapacity = (*capacity == 0) ? 8 : (*capacity * 2);
        *result = (int**)realloc(*result, newCapacity * sizeof(int*));
        *columns = (int*)realloc(*columns, newCapacity * sizeof(int));
        *capacity = newCapacity;
    }

    // 每个三元组单独分配三个整数，符合 LeetCode C 返回约定
    (*result)[*size] = (int*)malloc(3 * sizeof(int));
    (*result)[*size][0] = a;
    (*result)[*size][1] = b;
    (*result)[*size][2] = c;
    (*columns)[*size] = 3;
    (*size)++;
}

int** threeSum(int* nums, int numsSize, int* returnSize, int** returnColumnSizes) {
    int** result = NULL;
    int* columns = NULL;
    int size = 0;
    int capacity = 0;

    *returnSize = 0;
    *returnColumnSizes = NULL;

    // 排序后相同数值相邻，便于在每一层枚举中去重
    qsort(nums, numsSize, sizeof(int), compareInt);

    for (int i = 0; i < numsSize - 2; i++) {
        if (i > 0 && nums[i] == nums[i - 1]) {
            continue; // 固定值重复时，不再生成相同的第一项
        }

        for (int j = i + 1; j < numsSize - 1; j++) {
            if (j > i + 1 && nums[j] == nums[j - 1]) {
                continue; // 当前固定 i 时，第二项重复则跳过
            }

            for (int k = j + 1; k < numsSize; k++) {
                if (k > j + 1 && nums[k] == nums[k - 1]) {
                    continue; // 当前 j 下，第三项重复则跳过
                }

                long long sum = (long long)nums[i] + nums[j] + nums[k];
                if (sum == 0) {
                    appendTriplet(&result, &columns, &size, &capacity,
                                  nums[i], nums[j], nums[k]);
                }
            }
        }
    }

    *returnSize = size;
    *returnColumnSizes = columns;
    return result;
}
```

```cpp
#include <algorithm>
#include <vector>
using namespace std;

class Solution {
public:
    vector<vector<int>> threeSum(vector<int>& nums) {
        vector<vector<int>> answer;
        sort(nums.begin(), nums.end());

        // 第一层固定三元组的第一个数
        for (int i = 0; i < (int)nums.size() - 2; i++) {
            if (i > 0 && nums[i] == nums[i - 1]) {
                continue; // 相同的第一项只处理一次
            }

            // 第二、三层枚举剩余两个位置
            for (int j = i + 1; j < (int)nums.size() - 1; j++) {
                if (j > i + 1 && nums[j] == nums[j - 1]) {
                    continue; // 固定 i 后，跳过重复的第二项
                }

                for (int k = j + 1; k < (int)nums.size(); k++) {
                    if (k > j + 1 && nums[k] == nums[k - 1]) {
                        continue; // 固定 i、j 后，跳过重复的第三项
                    }

                    long long sum = (long long)nums[i] + nums[j] + nums[k];
                    if (sum == 0) {
                        answer.push_back({nums[i], nums[j], nums[k]});
                    }
                }
            }
        }

        return answer;
    }
};
```

```java
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

class Solution {
    public List<List<Integer>> threeSum(int[] nums) {
        List<List<Integer>> answer = new ArrayList<>();
        Arrays.sort(nums);

        // 第一层枚举三元组的第一个数
        for (int i = 0; i < nums.length - 2; i++) {
            if (i > 0 && nums[i] == nums[i - 1]) {
                continue; // 相同的第一项只生成一次
            }

            for (int j = i + 1; j < nums.length - 1; j++) {
                if (j > i + 1 && nums[j] == nums[j - 1]) {
                    continue; // 当前 i 下跳过重复的第二项
                }

                for (int k = j + 1; k < nums.length; k++) {
                    if (k > j + 1 && nums[k] == nums[k - 1]) {
                        continue; // 当前 j 下跳过重复的第三项
                    }

                    long sum = (long) nums[i] + nums[j] + nums[k];
                    if (sum == 0) {
                        answer.add(Arrays.asList(nums[i], nums[j], nums[k]));
                    }
                }
            }
        }

        return answer;
    }
}
```

```python
from typing import List

class Solution:
    def threeSum(self, nums: List[int]) -> List[List[int]]:
        nums.sort()
        answer = []

        # 第一层固定三元组的第一个数
        for i in range(len(nums) - 2):
            if i > 0 and nums[i] == nums[i - 1]:
                continue  # 相同的第一项只处理一次

            # 固定第一项后，继续枚举剩余的两个位置
            for j in range(i + 1, len(nums) - 1):
                if j > i + 1 and nums[j] == nums[j - 1]:
                    continue  # 固定 i 后跳过重复的第二项

                for k in range(j + 1, len(nums)):
                    if k > j + 1 and nums[k] == nums[k - 1]:
                        continue  # 固定 j 后跳过重复的第三项

                    if nums[i] + nums[j] + nums[k] == 0:
                        answer.append([nums[i], nums[j], nums[k]])

        return answer
```

```javascript
var threeSum = function(nums) {
    nums.sort((a, b) => a - b);
    const answer = [];

    // 第一层枚举三元组的第一个数
    for (let i = 0; i < nums.length - 2; i++) {
        if (i > 0 && nums[i] === nums[i - 1]) {
            continue; // 相同的第一项只处理一次
        }

        for (let j = i + 1; j < nums.length - 1; j++) {
            if (j > i + 1 && nums[j] === nums[j - 1]) {
                continue; // 当前 i 下跳过重复的第二项
            }

            for (let k = j + 1; k < nums.length; k++) {
                if (k > j + 1 && nums[k] === nums[k - 1]) {
                    continue; // 当前 j 下跳过重复的第三项
                }

                if (nums[i] + nums[j] + nums[k] === 0) {
                    answer.push([nums[i], nums[j], nums[k]]);
                }
            }
        }
    }

    return answer;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(n³)`。排序需要 `O(n log n)`，三层枚举的主导成本为 `O(n³)`。
- **额外空间复杂度：** 不计输出结果时，排序的辅助空间取决于语言和排序实现；代码本身只使用固定数量的循环变量。C 版本需要动态分配输出三元组。
- **局限：** `n` 最大为 3000，三重枚举在最坏情况下需要检查数量级为 `n³` 的组合，效率不足。

## 四、解法二：排序 + 固定枚举 + 对撞双指针（推荐解法）

### 4.1 核心思想

三数之和可以转化为“两数之和”：

先固定一个数 `nums[i]`，剩余两个数就必须满足：

\\[
nums[left] + nums[right] = -nums[i]
\\]

如果数组已经升序排序，那么：

- 左指针右移，取到的数不会变小，三数之和倾向于增大。
- 右指针左移，取到的数不会变大，三数之和倾向于减小。

因此可以使用对撞双指针：

- 如果三数之和小于 0，说明需要更大的数，移动左指针。
- 如果三数之和大于 0，说明需要更小的数，移动右指针。
- 如果三数之和等于 0，记录答案，然后左右指针都移动，并跳过重复值。

这样，外层固定一个数需要 `O(n)` 次，内层双指针最多扫描 `O(n)` 次，总时间复杂度为 `O(n²)`。

### 4.2 执行步骤

1. 对数组升序排序。
2. 初始化结果列表。
3. 使用 `i` 从 `0` 遍历到 `n-3`，固定第一个元素。
4. 如果 `i` 与前一个元素相同，跳过，避免重复的第一项。
5. 如果 `nums[i] > 0`，可以提前结束：后面的数都不小于它，三数之和不可能再等于 0。
6. 初始化 `left = i + 1`、`right = n - 1`。
7. 当 `left < right` 时计算三数之和。
8. 和小于 0：`left++`，尝试增大总和。
9. 和大于 0：`right--`，尝试减小总和。
10. 和等于 0：记录当前三元组，然后左右指针都移动。
11. 找到一个解后，跳过左侧和右侧的重复数值，避免重复输出。
12. 外层遍历结束后返回所有三元组。

### 4.3 手工推演

输入：`[-1,0,1,2,-1,-4]`

排序后：`[-4,-1,-1,0,1,2]`

**第一轮：固定 `i = 0`，值为 `-4`。**

目标是剩余两个数之和等于 4：

| left 值 | right 值 | 三数之和 | 操作 |
|---:|---:|---:|---|
| -1 | 2 | -3 | 和小于 0，左移 |
| -1 | 2 | -3 | 和小于 0，左移 |
| 0 | 2 | -2 | 和小于 0，左移 |
| 1 | 2 | -1 | 和小于 0，左移 |

没有找到答案。

**第二轮：固定 `i = 1`，值为 `-1`。**

| left 值 | right 值 | 三数之和 | 操作 |
|---:|---:|---:|---|
| -1 | 2 | 0 | 找到 `[-1,-1,2]` |
| 0 | 1 | 0 | 找到 `[-1,0,1]` |

之后继续处理剩余固定值，但重复的 `-1` 会被跳过。

最终结果为：

```text
[[-1,-1,2], [-1,0,1]]
```

### 4.4 正确性证明

排序后固定 `nums[i]`，剩余问题是寻找两个数，使其和等于 `-nums[i]`。

在当前区间 `[left,right]` 中：

- 如果总和小于 0，由于数组升序，保持 `right` 不变并减小 `left` 只会使左侧值更小，总和不会增大。因此当前 `left` 不可能与任何不大于当前 `right` 的右侧元素组成解，移动 `left` 是安全的。
- 如果总和大于 0，保持 `left` 不变并增大 `right` 只会使右侧值更大，总和不会减小。因此当前 `right` 不可能与任何不小于当前 `left` 的左侧元素组成解，移动 `right` 是安全的。
- 如果总和等于 0，当前三元组合法。记录后同时移动两侧，并跳过相同数值，不会遗漏新的数值组合，因为相同数值只能产生相同的三元组值。

外层固定指针会覆盖每一种可能的第一项。重复跳过只删除数值相同的等价选择，不删除任何新的数值组合。因此算法能够找到全部合法且不重复的三元组。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

static int compareInt(const void* a, const void* b) {
    int x = *(const int*)a;
    int y = *(const int*)b;
    // 比较关系写法不会因为整数相减而溢出
    return (x > y) - (x < y);
}

static void appendTriplet(int*** result, int** columns,
                          int* size, int* capacity,
                          int a, int b, int c) {
    // 输出数量动态增长，避免为所有可能组合预分配内存
    if (*size == *capacity) {
        int newCapacity = (*capacity == 0) ? 8 : (*capacity * 2);
        *result = (int**)realloc(*result, newCapacity * sizeof(int*));
        *columns = (int*)realloc(*columns, newCapacity * sizeof(int));
        *capacity = newCapacity;
    }

    // 为当前三元组分配独立的连续存储空间
    (*result)[*size] = (int*)malloc(3 * sizeof(int));
    (*result)[*size][0] = a;
    (*result)[*size][1] = b;
    (*result)[*size][2] = c;
    (*columns)[*size] = 3;
    (*size)++;
}

int** threeSum(int* nums, int numsSize, int* returnSize, int** returnColumnSizes) {
    int** result = NULL;
    int* columns = NULL;
    int size = 0;
    int capacity = 0;

    *returnSize = 0;
    *returnColumnSizes = NULL;

    // 排序后，左右指针可以根据总和的大小单调移动
    qsort(nums, numsSize, sizeof(int), compareInt);

    for (int i = 0; i < numsSize - 2; i++) {
        if (i > 0 && nums[i] == nums[i - 1]) {
            continue; // 第一项重复，跳过相同的三元组起点
        }

        if (nums[i] > 0) {
            break; // 后续数字都为正数，不可能再组成和为零的三元组
        }

        int left = i + 1;
        int right = numsSize - 1;

        while (left < right) {
            long long sum = (long long)nums[i] + nums[left] + nums[right];

            if (sum < 0) {
                left++; // 总和偏小，需要增大左侧数值
            } else if (sum > 0) {
                right--; // 总和偏大，需要减小右侧数值
            } else {
                appendTriplet(&result, &columns, &size, &capacity,
                              nums[i], nums[left], nums[right]);

                left++;
                right--;

                // 找到一个解后，左右两侧的相同数值都不再重复处理
                while (left < right && nums[left] == nums[left - 1]) {
                    left++;
                }
                while (left < right && nums[right] == nums[right + 1]) {
                    right--;
                }
            }
        }
    }

    *returnSize = size;
    *returnColumnSizes = columns;
    return result;
}
```

```cpp
#include <algorithm>
#include <vector>
using namespace std;

class Solution {
public:
    vector<vector<int>> threeSum(vector<int>& nums) {
        vector<vector<int>> answer;
        sort(nums.begin(), nums.end());

        for (int i = 0; i < (int)nums.size() - 2; i++) {
            if (i > 0 && nums[i] == nums[i - 1]) {
                continue; // 固定值重复时跳过，防止重复三元组
            }

            if (nums[i] > 0) {
                break; // 当前及后续元素均为正数，无法得到零和
            }

            int left = i + 1;
            int right = (int)nums.size() - 1;

            // 双指针在有序区间内寻找目标和 -nums[i]
            while (left < right) {
                long long sum = (long long)nums[i] + nums[left] + nums[right];

                if (sum < 0) {
                    left++; // 总和偏小，增加左侧值
                } else if (sum > 0) {
                    right--; // 总和偏大，减小右侧值
                } else {
                    answer.push_back({nums[i], nums[left], nums[right]});
                    left++;
                    right--;

                    // 记录答案后跳过左右两侧的重复值
                    while (left < right && nums[left] == nums[left - 1]) {
                        left++;
                    }
                    while (left < right && nums[right] == nums[right + 1]) {
                        right--;
                    }
                }
            }
        }

        return answer;
    }
};
```

```java
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

class Solution {
    public List<List<Integer>> threeSum(int[] nums) {
        List<List<Integer>> answer = new ArrayList<>();
        Arrays.sort(nums);

        for (int i = 0; i < nums.length - 2; i++) {
            if (i > 0 && nums[i] == nums[i - 1]) {
                continue; // 相同的固定值只处理一次
            }

            if (nums[i] > 0) {
                break; // 后面的数字更大，不可能再得到零和
            }

            int left = i + 1;
            int right = nums.length - 1;

            while (left < right) {
                long sum = (long) nums[i] + nums[left] + nums[right];

                if (sum < 0) {
                    left++; // 和太小，尝试增大左侧数值
                } else if (sum > 0) {
                    right--; // 和太大，尝试减小右侧数值
                } else {
                    answer.add(Arrays.asList(nums[i], nums[left], nums[right]));
                    left++;
                    right--;

                    // 命中后跳过重复的左右元素，防止答案重复
                    while (left < right && nums[left] == nums[left - 1]) {
                        left++;
                    }
                    while (left < right && nums[right] == nums[right + 1]) {
                        right--;
                    }
                }
            }
        }

        return answer;
    }
}
```

```python
from typing import List

class Solution:
    def threeSum(self, nums: List[int]) -> List[List[int]]:
        nums.sort()
        answer = []

        for i in range(len(nums) - 2):
            if i > 0 and nums[i] == nums[i - 1]:
                continue  # 相同的第一项只处理一次

            if nums[i] > 0:
                break  # 后续元素都更大，不可能再得到零和

            left = i + 1
            right = len(nums) - 1

            # 固定 nums[i]，用对撞指针寻找另外两个数
            while left < right:
                total = nums[i] + nums[left] + nums[right]

                if total < 0:
                    left += 1  # 和偏小，增大左侧元素
                elif total > 0:
                    right -= 1  # 和偏大，减小右侧元素
                else:
                    answer.append([nums[i], nums[left], nums[right]])
                    left += 1
                    right -= 1

                    # 找到答案后跳过重复值，避免重复分组
                    while left < right and nums[left] == nums[left - 1]:
                        left += 1
                    while left < right and nums[right] == nums[right + 1]:
                        right -= 1

        return answer
```

```javascript
var threeSum = function(nums) {
    nums.sort((a, b) => a - b);
    const answer = [];

    for (let i = 0; i < nums.length - 2; i++) {
        if (i > 0 && nums[i] === nums[i - 1]) {
            continue; // 固定值重复时跳过
        }

        if (nums[i] > 0) {
            break; // 后续元素更大，三数之和不可能为零
        }

        let left = i + 1;
        let right = nums.length - 1;

        // 在有序区间中用双指针寻找另外两个数
        while (left < right) {
            const sum = nums[i] + nums[left] + nums[right];

            if (sum < 0) {
                left++; // 和偏小，左指针右移
            } else if (sum > 0) {
                right--; // 和偏大，右指针左移
            } else {
                answer.push([nums[i], nums[left], nums[right]]);
                left++;
                right--;

                // 记录答案后跳过相同数值，确保结果不重复
                while (left < right && nums[left] === nums[left - 1]) {
                    left++;
                }
                while (left < right && nums[right] === nums[right + 1]) {
                    right--;
                }
            }
        }
    }

    return answer;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n²)`。排序为 `O(n log n)`；外层固定元素最多 `n` 次，每次左右指针最多移动 `O(n)` 次，因此主导成本为 `O(n²)`。
- **额外空间复杂度：** 不计输出结果时，双指针本身为 `O(1)`；排序算法可能使用与实现相关的辅助空间。这里的实现原地排序输入数组，因此会改变原数组顺序。
- **输出空间：** 如果存在 `k` 个不重复三元组，结果需要 `O(k)` 空间；这是返回答案所必需的空间，不计入辅助空间复杂度。
- **去重成本：** 跳过重复值不会增加渐近复杂度，每个指针仍然只向一个方向移动。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 排序 + 三重枚举 | 枚举所有 `i < j < k`，通过排序去重 | `O(n³)` | 不计输出时取决于排序实现 | 逻辑直接，适合作为正确性基线 | 最坏情况下枚举量过大 |
| 排序 + 双指针 | 固定第一个数，在剩余区间对撞搜索 | `O(n²)` | 双指针部分 `O(1)` | 满足题目规模要求，去重清晰 | 必须正确处理三层重复值与指针移动 |

**推荐选择：** 三数之和的标准解法是排序 + 固定枚举 + 对撞双指针。掌握时必须同时理解三个部分：排序提供单调性，双指针缩小搜索空间，重复值跳过保证结果唯一。

**题型识别信号：**

> 需要寻找多个元素组成目标和；固定其中一个元素后，剩余问题可以转化为有序数组上的两数之和——考虑排序 + 双指针。

这道题真正训练的是：**把三层枚举降为一层枚举加一层线性扫描，并用有序性同时解决搜索和去重问题。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-42', 'LeetCode 42｜接雨水：从左右最高墙到双指针空间优化', '从单个位置的积水公式出发，推导左右最高墙预处理，再通过状态不变量将两个辅助数组压缩为双指针。文章比较动态规划与双指针两种主流解法，重点证明为什么当前已知最高墙较低的一侧可以安全结算，并补充单调栈作为后续学习方向。', '## 一、题目描述

**题目：** 接雨水（Trapping Rain Water）

**题目来源：** [LeetCode 42. 接雨水](https://leetcode.cn/problems/trapping-rain-water/)  
**题目难度：** 困难  
**所属专题：** 双指针 / 动态规划 / 单调栈

给定一个长度为 `n` 的非负整数数组 `height`，数组中每个元素表示一根宽度为 1 的柱子的高度。下雨之后，柱子之间的凹陷区域可能积水，要求计算所有位置能够接住的雨水总量。

**输入：**

- `height`：非负整数数组。
- `1 <= height.length <= 2 * 10^4`。
- `0 <= height[i] <= 10^5`。

**输出：** 返回能够接住的雨水总量。

对下标 `i` 而言，它上方的水位由左右两侧最高墙中较低的一侧决定：

\\[
water[i] = \\min(leftMax[i], rightMax[i]) - height[i]
\\]

其中：

- `leftMax[i]`：下标 `i` 左侧（包含自身）的最高柱子高度。
- `rightMax[i]`：下标 `i` 右侧（包含自身）的最高柱子高度。

最终答案为所有位置积水量之和：

\\[
Answer = \\sum_{i=0}^{n-1} water[i]
\\]

**示例：**

```text
输入：height = [0,1,0,2,1,0,1,3,2,1,2,1]
输出：6
```

```text
输入：height = [4,2,0,3,2,5]
输出：9
```

**容易误解的地方：**

1. 雨水不是由某个位置左右相邻的两根柱子决定，而是由该位置左侧和右侧的**最高柱子**决定。
2. 水位取左右最高值中的较小值，因为水会从较矮的一侧溢出。
3. 柱子自身占据的高度不能算作水量，因此要减去 `height[i]`。
4. 不能只统计局部凹槽；一个位置可能受到很远处高墙的限制。
5. 本题可以使用动态规划、单调栈、双指针等方法。本文重点比较动态规划预处理与双指针空间优化。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 | 期望输出 | 测试目的 |
|---|---|---:|---|
| B01 | `[0,1,0,2,1,0,1,3,2,1,2,1]` | `6` | 官方典型样例 |
| B02 | `[4,2,0,3,2,5]` | `9` | 多个凹槽、左右边界不等 |
| B03 | `[0]` | `0` | 单元素 |
| B04 | `[1,2,3,4]` | `0` | 单调递增，无积水 |
| B05 | `[4,3,2,1]` | `0` | 单调递减，无积水 |
| B06 | `[2,0,2]` | `2` | 最简单的封闭凹槽 |
| B07 | `[3,0,1,3]` | `5` | 左右高墙共同限制 |
| B08 | `[5,4,1,2]` | `1` | 右侧边界较低，验证短板限制 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 左右最高墙都高于当前柱子 | `[2,0,2]` | 当前积水量为 `2 - 0 = 2` |
| 左侧最高墙较低 | `[3,0,1,3]` | 中间位置的水位受左侧最高墙限制 |
| 右侧最高墙较低 | `[5,4,1,2]` | 必须取两侧最高墙中的较小值 |
| 当前柱子刷新左侧最高值 | `[1,3,0,2]` | `leftMax` 更新为 3 |
| 当前柱子刷新右侧最高值 | `[2,0,4]` | `rightMax` 更新为 4 |
| 双指针移动左侧 | `[1,0,2]` | 左侧已知最高墙不高于右侧时处理左端 |
| 双指针移动右侧 | `[2,0,1]` | 右侧已知最高墙较低时处理右端 |

### 2.3 核心状态检查

对每个位置，水位不可能超过左右最高墙中的较低值：

\\[
water[i] = \\min(leftMax[i],rightMax[i]) - height[i]
\\]

- 当前柱子高度高于或等于两侧较低最高墙时，该位置不能积水。
- 当前柱子低于两侧较低最高墙时，差值就是该位置的积水深度。
- 数组两端至少有一侧没有边界墙，因此端点积水量一定为 0。

## 三、解法一：动态规划（预处理左右最高墙）

### 3.1 核心思想

先不考虑如何优化空间，直接从每个位置的积水公式出发：

\\[
water[i] = \\min(leftMax[i],rightMax[i]) - height[i]
\\]

如果每次计算一个位置时，都重新向左扫描寻找最高墙、再向右扫描寻找最高墙，那么每个位置都要重复做大量工作，时间复杂度会达到 `O(n²)`。

可以提前把两侧最高墙计算出来：

- 从左向右遍历，得到每个位置的 `leftMax`。
- 从右向左遍历，得到每个位置的 `rightMax`。
- 最后遍历一次数组，累加每个位置的积水量。

这就是**预处理（Precomputation）**：把反复需要的信息提前计算并保存，避免重复扫描。

### 3.2 执行步骤

1. 创建 `leftMax` 数组和 `rightMax` 数组，长度都与 `height` 相同。
2. 设置 `leftMax[0] = height[0]`。
3. 从左向右遍历：`leftMax[i] = max(leftMax[i - 1], height[i])`。
4. 设置 `rightMax[n - 1] = height[n - 1]`。
5. 从右向左遍历：`rightMax[i] = max(rightMax[i + 1], height[i])`。
6. 遍历每个位置，计算 `min(leftMax[i], rightMax[i]) - height[i]`。
7. 将每个位置的积水量累加，返回总量。

### 3.3 手工推演

输入：`[4,2,0,3,2,5]`

**第一步：计算左侧最高墙。**

```text
height : [4, 2, 0, 3, 2, 5]
leftMax: [4, 4, 4, 4, 4, 5]
```

**第二步：计算右侧最高墙。**

```text
height  : [4, 2, 0, 3, 2, 5]
rightMax: [5, 5, 5, 5, 5, 5]
```

**第三步：计算每个位置的积水。**

| 下标 | 当前高度 | leftMax | rightMax | 可达到水位 | 积水量 |
|---:|---:|---:|---:|---:|---:|
| 0 | 4 | 4 | 5 | 4 | 0 |
| 1 | 2 | 4 | 5 | 4 | 2 |
| 2 | 0 | 4 | 5 | 4 | 4 |
| 3 | 3 | 4 | 5 | 4 | 1 |
| 4 | 2 | 4 | 5 | 4 | 2 |
| 5 | 5 | 5 | 5 | 5 | 0 |

最终：

\\[
0 + 2 + 4 + 1 + 2 + 0 = 9
\\]

### 3.4 正确性依据

对于任意位置 `i`，水位不可能高于左侧最高墙，也不可能高于右侧最高墙，否则水会从较低的一侧溢出。因此水位上限就是两者的较小值。

`leftMax[i]` 通过从左向右的最大值递推，准确记录了 `i` 左侧（包含自身）的最高柱子；`rightMax[i]` 通过从右向左的最大值递推，准确记录了 `i` 右侧（包含自身）的最高柱子。

所以 `min(leftMax[i], rightMax[i]) - height[i]` 就是位置 `i` 能够容纳的水量。每个位置都被计算一次，累加后即为总雨水量。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

int trap(int* height, int heightSize) {
    if (heightSize == 0) {
        return 0;
    }

    int* leftMax = (int*)malloc(sizeof(int) * heightSize);
    int* rightMax = (int*)malloc(sizeof(int) * heightSize);

    // 从左向右预处理每个位置左侧的最高柱子
    leftMax[0] = height[0];
    for (int i = 1; i < heightSize; i++) {
        leftMax[i] = leftMax[i - 1] > height[i]
            ? leftMax[i - 1] : height[i];
    }

    // 从右向左预处理每个位置右侧的最高柱子
    rightMax[heightSize - 1] = height[heightSize - 1];
    for (int i = heightSize - 2; i >= 0; i--) {
        rightMax[i] = rightMax[i + 1] > height[i]
            ? rightMax[i + 1] : height[i];
    }

    long long water = 0;

    // 每个位置的水位由左右最高墙中较低的一侧决定
    for (int i = 0; i < heightSize; i++) {
        int limit = leftMax[i] < rightMax[i] ? leftMax[i] : rightMax[i];
        water += limit - height[i];
    }

    free(leftMax);
    free(rightMax);
    return (int)water;
}
```

```cpp
#include <algorithm>
#include <vector>
using namespace std;

class Solution {
public:
    int trap(vector<int>& height) {
        int n = (int)height.size();
        if (n == 0) return 0;

        vector<int> leftMax(n);
        vector<int> rightMax(n);

        // leftMax[i] 保存从 0 到 i 的最大高度
        leftMax[0] = height[0];
        for (int i = 1; i < n; i++) {
            leftMax[i] = max(leftMax[i - 1], height[i]);
        }

        // rightMax[i] 保存从 i 到 n-1 的最大高度
        rightMax[n - 1] = height[n - 1];
        for (int i = n - 2; i >= 0; i--) {
            rightMax[i] = max(rightMax[i + 1], height[i]);
        }

        long long water = 0;

        // 逐个位置计算被左右最高墙围住的水量
        for (int i = 0; i < n; i++) {
            int limit = min(leftMax[i], rightMax[i]);
            water += limit - height[i];
        }

        return (int)water;
    }
};
```

```java
class Solution {
    public int trap(int[] height) {
        int n = height.length;
        if (n == 0) {
            return 0;
        }

        int[] leftMax = new int[n];
        int[] rightMax = new int[n];

        // leftMax[i] 记录下标 i 左侧（包含自身）的最大高度
        leftMax[0] = height[0];
        for (int i = 1; i < n; i++) {
            leftMax[i] = Math.max(leftMax[i - 1], height[i]);
        }

        // rightMax[i] 记录下标 i 右侧（包含自身）的最大高度
        rightMax[n - 1] = height[n - 1];
        for (int i = n - 2; i >= 0; i--) {
            rightMax[i] = Math.max(rightMax[i + 1], height[i]);
        }

        long water = 0;

        // 水位由两侧最高墙中较低的一侧决定
        for (int i = 0; i < n; i++) {
            int limit = Math.min(leftMax[i], rightMax[i]);
            water += limit - height[i];
        }

        return (int) water;
    }
}
```

```python
from typing import List

class Solution:
    def trap(self, height: List[int]) -> int:
        n = len(height)
        if n == 0:
            return 0

        left_max = [0] * n
        right_max = [0] * n

        # 从左向右，记录每个位置之前出现过的最高柱子
        left_max[0] = height[0]
        for i in range(1, n):
            left_max[i] = max(left_max[i - 1], height[i])

        # 从右向左，记录每个位置之后出现过的最高柱子
        right_max[n - 1] = height[n - 1]
        for i in range(n - 2, -1, -1):
            right_max[i] = max(right_max[i + 1], height[i])

        water = 0

        # 每个位置的积水深度等于较低边界减去柱子高度
        for i in range(n):
            limit = min(left_max[i], right_max[i])
            water += limit - height[i]

        return water
```

```javascript
var trap = function(height) {
    const n = height.length;
    if (n === 0) return 0;

    const leftMax = new Array(n);
    const rightMax = new Array(n);

    // leftMax[i] 保存当前柱子及其左侧的最高高度
    leftMax[0] = height[0];
    for (let i = 1; i < n; i++) {
        leftMax[i] = Math.max(leftMax[i - 1], height[i]);
    }

    // rightMax[i] 保存当前柱子及其右侧的最高高度
    rightMax[n - 1] = height[n - 1];
    for (let i = n - 2; i >= 0; i--) {
        rightMax[i] = Math.max(rightMax[i + 1], height[i]);
    }

    let water = 0;

    // 逐个位置计算水位上限与柱子高度之间的差值
    for (let i = 0; i < n; i++) {
        const limit = Math.min(leftMax[i], rightMax[i]);
        water += limit - height[i];
    }

    return water;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(n)`。两次预处理和一次累加都是线性遍历。
- **额外空间复杂度：** `O(n)`。需要保存 `leftMax` 和 `rightMax` 两个长度为 `n` 的数组。
- **优点：** 公式直观，容易推导、实现和调试。
- **局限：** 左右最高值都被保存下来，存在可以进一步消除的空间开销。

## 四、解法二：双指针（维护两侧最高墙）

### 4.1 核心思想

动态规划方法已经告诉我们：每个位置的积水只依赖两侧最高墙中的较小值。

但计算答案时，不一定要提前保存所有位置的 `leftMax` 和 `rightMax`。

可以使用两个指针：

- `left` 从左向右移动。
- `right` 从右向左移动。
- `leftMax` 保存已经扫描过的左侧最高墙。
- `rightMax` 保存已经扫描过的右侧最高墙。

关键在于：**优先处理当前已知最高墙较低的一侧。**

如果 `leftMax <= rightMax`，那么左侧的水位上限已经确定为 `leftMax`：

- 右侧已处理区域至少存在一根高度为 `rightMax` 的柱子。
- `rightMax` 不低于 `leftMax`，所以右侧真实最高墙至少也不低于 `leftMax`。
- 当前左侧位置的水位上限就是 `leftMax`，不需要知道右侧剩余区间的具体最高值。

因此可以安全计算左端位置的积水，然后 `left++`。

反过来，如果 `leftMax > rightMax`，就可以安全计算右端位置，然后 `right--`。

这不是简单地“看哪边柱子矮就移动哪边”，而是根据**两侧已知最高墙**判断当前哪一侧的积水已经可以确定。

### 4.2 执行步骤

1. 初始化 `left = 0`、`right = n - 1`。
2. 初始化 `leftMax = 0`、`rightMax = 0`、`water = 0`。
3. 当 `left <= right` 时继续处理。
4. 如果 `leftMax <= rightMax`：
   - 用 `height[left]` 更新 `leftMax`。
   - 当前左端积水量为 `leftMax - height[left]`。
   - 累加后执行 `left++`。
5. 否则：
   - 用 `height[right]` 更新 `rightMax`。
   - 当前右端积水量为 `rightMax - height[right]`。
   - 累加后执行 `right--`。
6. 当左右指针交错时，所有位置均已处理，返回总水量。

### 4.3 手工推演

输入：`[4,2,0,3,2,5]`

| 轮次 | leftMax | rightMax | 处理位置 | 当前高度 | 本轮积水 | 操作 |
|---:|---:|---:|---:|---:|---:|---|
| 1 | 0 | 0 | 左 0 | 4 | 0 | 更新左最高值，left++ |
| 2 | 4 | 0 | 右 5 | 5 | 0 | 更新右最高值，right-- |
| 3 | 4 | 5 | 左 1 | 2 | 2 | 左侧水位已确定，left++ |
| 4 | 4 | 5 | 左 2 | 0 | 4 | 左侧水位已确定，left++ |
| 5 | 4 | 5 | 左 3 | 3 | 1 | 左侧水位已确定，left++ |
| 6 | 4 | 5 | 左 4 | 2 | 2 | 左侧水位已确定，left++ |

累计：

\\[
0 + 0 + 2 + 4 + 1 + 2 = 9
\\]

### 4.4 正确性证明

考虑循环中 `leftMax <= rightMax` 的情况。先看当前左端柱子是否刷新了左侧最高值：

- 如果 `height[left] >= leftMax`，更新后 `leftMax = height[left]`，当前位置没有低于左侧最高墙，因此积水量为 0。
- 如果 `height[left] < leftMax`，说明左侧最高值没有改变。此时进入分支前已有 `leftMax <= rightMax`，而右侧已处理区域中存在高度为 `rightMax` 的柱子，所以当前位置右侧的真实最高墙至少为 `rightMax`。

第二种情况下：

\\[
leftMax \\le rightMax \\le actualRightMax
\\]

所以：

\\[
\\min(leftMax, actualRightMax) = leftMax
\\]

当前位置的积水量已经确定为：

\\[
leftMax - height[left]
\\]

因此可以立即计算并移动左指针，不需要知道右侧剩余区间的具体最高值。

当 `leftMax > rightMax` 时，利用完全对称的论证：如果当前右端柱子刷新了右侧最高值，它的积水量为 0；否则左侧已知最高墙至少不低于 `rightMax`，因此右端积水量已经确定为 `rightMax - height[right]`。

每次循环只处理一个尚未处理的位置，且处理时所需的水位上限已经确定。最终所有位置都被处理一次，所以累加结果正确。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
int trap(int* height, int heightSize) {
    int left = 0;
    int right = heightSize - 1;
    int leftMax = 0;
    int rightMax = 0;
    long long water = 0;

    // 每轮处理已知最高墙较低的一侧
    while (left <= right) {
        if (leftMax <= rightMax) {
            // 左侧最高墙不高于右侧最高墙，左端水位已经确定
            if (height[left] > leftMax) {
                leftMax = height[left];
            }
            water += leftMax - height[left];
            left++;
        } else {
            // 右侧最高墙更低，右端水位由 rightMax 决定
            if (height[right] > rightMax) {
                rightMax = height[right];
            }
            water += rightMax - height[right];
            right--;
        }
    }

    return (int)water;
}
```

```cpp
#include <algorithm>
#include <vector>
using namespace std;

class Solution {
public:
    int trap(vector<int>& height) {
        int left = 0;
        int right = (int)height.size() - 1;
        int leftMax = 0;
        int rightMax = 0;
        long long water = 0;

        // 两侧最高墙中较低的一侧，其当前端点可以安全结算
        while (left <= right) {
            if (leftMax <= rightMax) {
                leftMax = max(leftMax, height[left]);

                // 右侧已有边界不低于 leftMax，左端水位已确定
                water += leftMax - height[left];
                left++;
            } else {
                rightMax = max(rightMax, height[right]);

                // 左侧已有边界高于 rightMax，右端水位已确定
                water += rightMax - height[right];
                right--;
            }
        }

        return (int)water;
    }
};
```

```java
class Solution {
    public int trap(int[] height) {
        int left = 0;
        int right = height.length - 1;
        int leftMax = 0;
        int rightMax = 0;
        long water = 0;

        // 每次只结算水位已经能够确定的一侧
        while (left <= right) {
            if (leftMax <= rightMax) {
                leftMax = Math.max(leftMax, height[left]);

                // 右侧已知最高墙不低于 leftMax，因此左端水量确定
                water += leftMax - height[left];
                left++;
            } else {
                rightMax = Math.max(rightMax, height[right]);

                // 左侧已知最高墙高于 rightMax，因此右端水量确定
                water += rightMax - height[right];
                right--;
            }
        }

        return (int) water;
    }
}
```

```python
from typing import List

class Solution:
    def trap(self, height: List[int]) -> int:
        left = 0
        right = len(height) - 1
        left_max = 0
        right_max = 0
        water = 0

        # 优先处理两侧已知最高墙中较低的一侧
        while left <= right:
            if left_max <= right_max:
                left_max = max(left_max, height[left])

                # 右侧已知边界足够高，当前左端水量可以直接确定
                water += left_max - height[left]
                left += 1
            else:
                right_max = max(right_max, height[right])

                # 左侧已知边界更高，当前右端水量可以直接确定
                water += right_max - height[right]
                right -= 1

        return water
```

```javascript
var trap = function(height) {
    let left = 0;
    let right = height.length - 1;
    let leftMax = 0;
    let rightMax = 0;
    let water = 0;

    // 优先结算当前已知最高墙较低的一侧
    while (left <= right) {
        if (leftMax <= rightMax) {
            leftMax = Math.max(leftMax, height[left]);

            // 右侧已知边界不低于 leftMax，左端水位已经确定
            water += leftMax - height[left];
            left++;
        } else {
            rightMax = Math.max(rightMax, height[right]);

            // 左侧已知边界高于 rightMax，右端水位已经确定
            water += rightMax - height[right];
            right--;
        }
    }

    return water;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n)`。每轮只移动左指针或右指针，两个指针合计最多处理 `n` 个位置。
- **额外空间复杂度：** `O(1)`。只维护两个指针、两侧最高墙和累计水量。
- **优点：** 不需要保存两个最高墙数组，在保持线性时间的同时将辅助空间降为常数。
- **注意：** 本实现比较的是 `leftMax` 和 `rightMax`，不是简单比较当前 `height[left]` 与 `height[right]`。理解并维护这个状态不变量，是避免错误的关键。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 动态规划预处理 | 保存每个位置左右两侧最高墙 | `O(n)` | `O(n)` | 公式直观，容易验证 | 需要两个辅助数组 |
| 双指针 | 维护两侧已知最高墙，优先结算较低一侧 | `O(n)` | `O(1)` | 空间最优，单次扫描完成 | 必须理解状态不变量与结算依据 |

**推荐学习顺序：** 先掌握动态规划预处理，因为它直接体现每个位置的积水公式；再学习双指针，理解为什么能够在不保存所有边界信息的情况下提前确定一侧的水量。

**拓展知识：** 本题还可以使用单调栈（Monotonic Stack）按凹槽逐层计算积水。单调栈更适合训练“遇到更高柱子时结算之前凹槽”的思路，后续学习栈与单调结构时可以再次回看。

**题型识别信号：**

> 每个位置的答案取决于其左侧和右侧的某种最值——先考虑预处理前缀 / 后缀信息；如果只需要其中一侧已确定的答案，再尝试双指针压缩空间。

这道题真正训练的是：**从“保存全部信息”过渡到“证明当前信息足够结算一个位置”。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-3', 'LeetCode 3｜无重复字符的最长子串：可变长度滑动窗口', '通过连续子串的约束建立可变长度滑动窗口，先使用 Set 在重复时收缩左边界，再使用最近出现位置直接跳跃左边界。文章重点解释窗口不变量、`max(left, lastSeen + 1)` 的必要性，以及 ASCII 字符范围下的 Java 与多语言实现。', '## 一、题目描述

**题目：** 无重复字符的最长子串（Longest Substring Without Repeating Characters）

**题目来源：** [LeetCode 3. 无重复字符的最长子串](https://leetcode.cn/problems/longest-substring-without-repeating-characters/)  
**题目难度：** 中等  
**所属专题：** 滑动窗口 / 哈希表

给定一个字符串 `s`，请找出其中不含有重复字符的最长**子串**的长度。

**输入：**

- `s`：字符串。
- `0 <= s.length <= 10^5`。
- 字符由英文字母、数字、符号和空格组成。

**输出：** 返回不包含重复字符的最长连续子串的长度。

**重要概念：子串（Substring）与子序列（Subsequence）**

- 子串必须连续，例如 `"abcabcbb"` 中的 `"abc"` 是子串。
- 子序列不要求连续，例如 `"ace"` 可以是 `"abcde"` 的子序列。

本题要求的是子串，因此不能跳过中间字符来拼接答案。

**示例：**

```text
输入：s = "abcabcbb"
输出：3
解释：最长无重复字符子串可以是 "abc"、"bca" 或 "cab"。
```

```text
输入：s = "bbbbb"
输出：1
解释：最长无重复字符子串为 "b"。
```

```text
输入：s = "pwwkew"
输出：3
解释：最长无重复字符子串为 "wke"，"pwke" 不是连续子串。
```

**容易误解的地方：**

1. 题目只要求返回长度，不要求返回具体子串。
2. 子串必须连续，不能把不相邻字符拼在一起。
3. 遇到重复字符时，窗口左边界必须移动到重复字符上一次出现位置的右侧。
4. 左边界只能向右移动，不能因为某个字符的旧位置而倒退。
5. 字符可以是空格、数字和符号，不能只假设输入全是小写字母。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 | 期望输出 | 测试目的 |
|---|---|---:|---|
| B01 | `"abcabcbb"` | `3` | 官方典型样例 |
| B02 | `"bbbbb"` | `1` | 全部字符相同 |
| B03 | `"pwwkew"` | `3` | 重复字符导致窗口收缩 |
| B04 | `""` | `0` | 空字符串 |
| B05 | `" "` | `1` | 空格是合法字符 |
| B06 | `"abba"` | `2` | 防止左边界因旧位置而倒退 |
| B07 | `"dvdf"` | `3` | 收缩后仍可继续扩展 |
| B08 | `"abcdef"` | `6` | 全部字符不同 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 当前字符不重复 | `"abc"` | 右边界扩展，窗口长度增加 |
| 当前字符在窗口内重复 | `"abca"` | 移动左边界，移除旧的 `a` |
| 重复字符在窗口外 | `"abba"` | 左边界不能退回到旧 `b` 的后面 |
| 窗口只剩一个字符 | `"bbbbb"` | 每次重复都收缩到单字符窗口 |
| 空字符串 | `""` | 循环不执行，答案保持为 0 |
| 所有字符唯一 | `"abcdef"` | 左边界不移动，答案持续增长 |

### 2.3 窗口不变量

在每轮处理结束后，窗口 `[left, right]` 必须满足：

- 窗口内不存在重复字符。
- `left` 不会小于此前任何一轮的左边界。
- 当前答案是所有已经检查过的合法窗口长度的最大值。

窗口长度为：

\\[
length = right - left + 1
\\]

这三个条件是判断滑动窗口实现是否正确的核心。

## 三、解法一：滑动窗口 + Set（重复时收缩左边界）

### 3.1 核心思想

把字符串看作一个不断向右移动的区间：

```text
[left ........ right]
```

我们希望这个区间始终满足：**每个字符最多出现一次**。

使用一个集合 `seen` 保存当前窗口内出现过的字符：

- `right` 向右移动，尝试把新字符加入窗口。
- 如果新字符不在集合中，直接加入。
- 如果新字符已经存在，说明窗口出现重复字符。
- 不断移除窗口最左侧字符，并移动 `left`，直到新字符不再重复。
- 将新字符加入集合，更新最大窗口长度。

这是一种**可变长度滑动窗口（Variable-size Sliding Window）**：窗口右边界负责扩张，左边界只在窗口不满足条件时收缩。

### 3.2 执行步骤

1. 初始化 `left = 0`、`best = 0`。
2. 创建集合 `seen`，表示当前窗口内的字符。
3. 使用 `right` 从左到右遍历字符串。
4. 当当前字符已经存在于 `seen` 中时：
   - 取出 `s[left]`。
   - 从集合中删除该字符。
   - 执行 `left++`。
5. 当前字符不再重复后，将它加入 `seen`。
6. 计算当前窗口长度 `right - left + 1`。
7. 更新最大长度 `best`。
8. 遍历结束后返回 `best`。

### 3.3 手工推演

输入：`"abba"`

| right | 当前字符 | 收缩前窗口 | 操作 | 收缩后窗口 | best |
|---:|---|---|---|---|---:|
| 0 | a | `a` | 无重复，加入 | `a` | 1 |
| 1 | b | `ab` | 无重复，加入 | `ab` | 2 |
| 2 | b | `abb` | 删除左侧 a，再删除旧 b | `b` | 2 |
| 3 | a | `ba` | 无重复，加入 | `ba` | 2 |

最终答案为 2。

注意：处理第二个 `b` 时，左边界必须一直移动到旧 `b` 被移出窗口为止。只移动一次是不够的。

### 3.4 正确性依据

循环开始时，假设当前窗口 `[left, right - 1]` 中没有重复字符。

当新字符 `s[right]` 不在集合中时，将其加入后窗口仍然无重复。

当新字符已经存在时，算法不断从左侧移除字符，直到集合中不再包含当前字符。由于原窗口本身没有重复字符，所以移除过程不会破坏其他字符的唯一性。随后加入当前字符，窗口重新满足无重复条件。

因此每轮结束时窗口始终合法。算法遍历了每一个可能的右边界，并在该右边界下维护了一个合法窗口，记录所有这些窗口长度的最大值，即可得到最长无重复子串长度。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdbool.h>
#include <string.h>

int lengthOfLongestSubstring(char* s) {
    int n = (int)strlen(s);
    bool seen[128] = {false};
    int left = 0;
    int best = 0;

    // C 版本用字符存在表模拟集合，题目字符范围为 ASCII
    for (int right = 0; right < n; right++) {
        unsigned char current = (unsigned char)s[right];

        // 当前字符已在窗口中时，持续移除左侧字符
        while (seen[current]) {
            unsigned char outgoing = (unsigned char)s[left];
            seen[outgoing] = false;
            left++;
        }

        // 当前字符现在可以安全加入窗口
        seen[current] = true;
        int length = right - left + 1;
        if (length > best) best = length;
    }

    return best;
}
```

```cpp
#include <algorithm>
#include <string>
#include <unordered_set>
using namespace std;

class Solution {
public:
    int lengthOfLongestSubstring(string s) {
        unordered_set<char> seen;
        int left = 0;
        int best = 0;

        // right 不断扩展窗口，seen 维护窗口内的唯一字符
        for (int right = 0; right < (int)s.size(); right++) {
            char current = s[right];

            // 如果新字符重复，就从左侧逐个移除旧字符
            while (seen.count(current)) {
                seen.erase(s[left]);
                left++;
            }

            // 加入当前字符后，窗口重新满足无重复条件
            seen.insert(current);
            best = max(best, right - left + 1);
        }

        return best;
    }
};
```

```java
import java.util.HashSet;
import java.util.Set;

class Solution {
    public int lengthOfLongestSubstring(String s) {
        Set<Character> seen = new HashSet<>();
        int left = 0;
        int best = 0;

        // right 负责扩张窗口，seen 保存当前窗口中的字符
        for (int right = 0; right < s.length(); right++) {
            char current = s.charAt(right);

            // 当前字符重复时，持续删除窗口最左侧字符
            while (seen.contains(current)) {
                seen.remove(s.charAt(left));
                left++;
            }

            // 将当前字符加入合法窗口并更新最大长度
            seen.add(current);
            best = Math.max(best, right - left + 1);
        }

        return best;
    }
}
```

```python
class Solution:
    def lengthOfLongestSubstring(self, s: str) -> int:
        seen = set()
        left = 0
        best = 0

        # right 向右扫描，seen 保存当前窗口中的字符
        for right, current in enumerate(s):
            # 如果当前字符重复，就从左边持续缩小窗口
            while current in seen:
                seen.remove(s[left])
                left += 1

            # 当前字符加入后，窗口重新变成无重复窗口
            seen.add(current)
            best = max(best, right - left + 1)

        return best
```

```javascript
var lengthOfLongestSubstring = function(s) {
    const seen = new Set();
    let left = 0;
    let best = 0;

    // right 不断扩展窗口，Set 保存当前窗口中的字符
    for (let right = 0; right < s.length; right++) {
        const current = s[right];

        // 当前字符已经存在时，从窗口左侧逐个移除
        while (seen.has(current)) {
            seen.delete(s[left]);
            left++;
        }

        // 将当前字符加入窗口并更新最长长度
        seen.add(current);
        best = Math.max(best, right - left + 1);
    }

    return best;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** 平均 `O(n)`。右指针遍历 `n` 个字符；每个字符最多被加入集合一次、从集合中删除一次。
- **额外空间复杂度：** `O(min(n, |Σ|))`，其中 `|Σ|` 是字符集大小。若字符集固定为 ASCII，则为 `O(1)`；若字符集更大，则最多保存窗口中的不同字符。
- **注意：** C 代码用 128 项存在表对应题目给出的 ASCII 字符范围；如果扩展为任意字节数据，应调整字符表范围或改用哈希结构。

## 四、解法二：滑动窗口 + 最近出现位置（直接跳跃左边界）

### 4.1 核心思想

集合解法遇到重复字符时，需要从左侧逐个删除字符。

其实我们可以直接知道：当前字符上一次出现在哪里。

使用 `lastSeen` 记录每个字符最近一次出现的下标：

- `lastSeen[c] = -1` 表示字符此前没有出现。
- `lastSeen[c] = k` 表示字符上一次出现在下标 `k`。

当遍历到下标 `right`，发现当前字符上一次出现在 `lastSeen[c]` 时，如果这个位置位于当前窗口内，就必须把左边界移动到它的右侧。

因此：

\\[
left = \\max(left, lastSeen[c] + 1)
\\]

这里的 `max` 非常重要：它保证左边界只向右移动，不会因为字符在窗口外的旧位置而倒退。

### 4.2 执行步骤

1. 创建 `lastSeen`，记录字符最近出现的位置，初始值全部为 `-1`。
2. 初始化 `left = 0`、`best = 0`。
3. 使用 `right` 从左到右遍历字符串。
4. 取出当前字符 `c`。
5. 根据 `lastSeen[c] + 1` 计算当前字符重复时要求的新左边界。
6. 使用 `left = max(left, lastSeen[c] + 1)` 更新左边界。
7. 更新当前字符的最近出现位置：`lastSeen[c] = right`。
8. 计算当前合法窗口长度，更新 `best`。
9. 遍历结束后返回 `best`。

### 4.3 手工推演

输入：`"abba"`

| right | 当前字符 | lastSeen | 计算的新左边界 | 实际 left | 当前窗口 | best |
|---:|---|---:|---:|---:|---|---:|
| 0 | a | -1 | 0 | 0 | `a` | 1 |
| 1 | b | -1 | 0 | 0 | `ab` | 2 |
| 2 | b | 1 | 2 | 2 | `b` | 2 |
| 3 | a | 0 | 1 | 2 | `ba` | 2 |

处理最后一个 `a` 时，它上一次出现在下标 0。但下标 0 已经位于当前窗口之外，因此不能把 `left` 从 2 退回到 1。

这正是 `max(left, lastSeen[c] + 1)` 的意义。

### 4.4 正确性依据

在处理下标 `right` 之前，假设窗口 `[left, right - 1]` 中没有重复字符。

当前字符 `c` 上一次出现的位置为 `lastSeen[c]`：

- 如果 `lastSeen[c] < left`，说明上一次出现位置已经在窗口之外，当前字符不会造成窗口内重复，左边界保持不变。
- 如果 `lastSeen[c] >= left`，说明当前窗口中存在一个相同字符。为了使窗口合法，必须将左边界移动到 `lastSeen[c] + 1`。

因此：

\\[
left = \\max(left, lastSeen[c] + 1)
\\]

恰好得到满足无重复条件的最小合法左边界。更新最近出现位置后，当前窗口仍然无重复。

对每个右边界都执行这一过程，并记录最大窗口长度，最终结果就是最长无重复子串的长度。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <string.h>

int lengthOfLongestSubstring(char* s) {
    int n = (int)strlen(s);
    int lastSeen[128];
    int left = 0;
    int best = 0;

    // -1 表示对应 ASCII 字符尚未出现
    for (int i = 0; i < 128; i++) {
        lastSeen[i] = -1;
    }

    for (int right = 0; right < n; right++) {
        unsigned char current = (unsigned char)s[right];

        // 只能向右更新左边界，不能回到窗口外的旧位置
        if (lastSeen[current] + 1 > left) {
            left = lastSeen[current] + 1;
        }

        // 记录当前字符最新出现的位置
        lastSeen[current] = right;
        int length = right - left + 1;
        if (length > best) best = length;
    }

    return best;
}
```

```cpp
#include <algorithm>
#include <string>
#include <vector>
using namespace std;

class Solution {
public:
    int lengthOfLongestSubstring(string s) {
        vector<int> lastSeen(128, -1);
        int left = 0;
        int best = 0;

        // lastSeen 保存每个 ASCII 字符最近一次出现的下标
        for (int right = 0; right < (int)s.size(); right++) {
            unsigned char current = (unsigned char)s[right];

            // 重复字符在窗口内时，直接跳到其上一次位置之后
            left = max(left, lastSeen[current] + 1);

            // 更新字符最新位置，供后续重复判断使用
            lastSeen[current] = right;
            best = max(best, right - left + 1);
        }

        return best;
    }
};
```

```java
import java.util.Arrays;

class Solution {
    public int lengthOfLongestSubstring(String s) {
        int[] lastSeen = new int[128];
        Arrays.fill(lastSeen, -1);
        int left = 0;
        int best = 0;

        // lastSeen[c] 保存字符 c 最近出现的下标
        for (int right = 0; right < s.length(); right++) {
            char current = s.charAt(right);

            // max 防止左边界因窗口外的旧位置而倒退
            left = Math.max(left, lastSeen[current] + 1);

            // 当前字符的位置更新为最新下标
            lastSeen[current] = right;
            best = Math.max(best, right - left + 1);
        }

        return best;
    }
}
```

```python
class Solution:
    def lengthOfLongestSubstring(self, s: str) -> int:
        last_seen = [-1] * 128
        left = 0
        best = 0

        # last_seen 记录每个 ASCII 字符最近出现的位置
        for right, current in enumerate(s):
            code = ord(current)

            # max 保证左边界不会因为旧位置而向左移动
            left = max(left, last_seen[code] + 1)

            # 更新字符最近出现位置，再计算当前窗口长度
            last_seen[code] = right
            best = max(best, right - left + 1)

        return best
```

```javascript
var lengthOfLongestSubstring = function(s) {
    const lastSeen = new Int32Array(128);
    lastSeen.fill(-1);
    let left = 0;
    let best = 0;

    // lastSeen[code] 保存对应 ASCII 字符最近出现的下标
    for (let right = 0; right < s.length; right++) {
        const code = s.charCodeAt(right);

        // max 防止左边界退回到当前窗口之外
        left = Math.max(left, lastSeen[code] + 1);

        // 记录字符本次出现的位置并更新最大窗口
        lastSeen[code] = right;
        best = Math.max(best, right - left + 1);
    }

    return best;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n)`。每个字符只访问一次，每轮只进行常数次数组读写和比较。
- **额外空间复杂度：** `O(1)`。题目字符范围固定为 ASCII，`lastSeen` 长度固定为 128。
- **优点：** 不需要逐个删除重复字符，遇到重复时可以直接跳跃左边界。
- **局限：** 该数组实现依赖题目给出的 ASCII 字符范围；若扩展到任意 Unicode 字符，需要改用适合字符编码的映射结构，并明确按 Unicode 码点还是 UTF-16 代码单元定义字符。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 滑动窗口 + Set | 重复时从左侧逐个删除字符 | 平均 `O(n)` | `O(min(n, |Σ|))` | 直觉清晰，适合建立窗口模型 | 收缩时需要循环删除 |
| 滑动窗口 + 最近位置 | 记录字符上次出现下标，直接跳跃左边界 | `O(n)` | `O(1)`（固定 ASCII 字符集） | 每个字符只处理一次，状态紧凑 | 必须正确使用 `max`，并考虑字符集范围 |

**推荐选择：** 初学滑动窗口时先写 Set 版本，理解“扩张—发现冲突—收缩—恢复合法”；熟练后使用最近出现位置版本，它更简洁，也更容易体现状态压缩。

**题型识别信号：**

> 题目要求最长连续子串，并且窗口必须满足“没有重复字符”——考虑可变长度滑动窗口 + Set / 最近出现位置。

这道题的核心不是记住 `left = lastSeen[c] + 1`，而是理解：**每次扩张窗口后，只需要把左边界移动到重新满足约束的最小位置。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-438', 'LeetCode 438｜找到字符串中所有字母异位词：定长滑动窗口与频次差分', '从异位词的字符频次定义出发，将搜索问题转化为固定长度窗口的频次匹配。先使用两组 26 项频次数组直接比较，再使用差异数组与 `nonZero` 实现增量维护，解释如何将每次窗口移动的检查压缩为常数次更新。', '## 一、题目描述

**题目：** 找到字符串中所有字母异位词（Find All Anagrams in a String）

**题目来源：** [LeetCode 438. 找到字符串中所有字母异位词](https://leetcode.cn/problems/find-all-anagrams-in-a-string/)  
**题目难度：** 中等  
**所属专题：** 滑动窗口 / 字符频次统计

给定两个字符串 `s` 和 `p`，找到 `s` 中所有 `p` 的异位词子串，并返回这些子串的起始索引。

**字母异位词（Anagram）：**

如果两个字符串包含完全相同的字符，并且每种字符出现的次数也完全相同，那么它们互为字母异位词。

例如：

- `"abc"` 与 `"bca"` 互为字母异位词。
- `"aab"` 与 `"aba"` 互为字母异位词。
- `"abc"` 与 `"abb"` 不互为字母异位词，因为字符频次不同。

**输入：**

- `s`：待搜索字符串。
- `p`：目标字符串。
- `1 <= s.length, p.length <= 3 * 10^4`。
- `s` 和 `p` 仅包含小写英文字母。

**输出：** 返回 `s` 中所有与 `p` 互为字母异位词的子串起始索引。

**关键观察：** `p` 的所有异位词长度都等于 `p.length()`。因此，只需要在 `s` 中维护一个长度固定为 `p.length()` 的窗口。

**示例：**

```text
输入：s = "cbaebabacd", p = "abc"
输出：[0,6]
解释：
下标 0 的子串 "cba" 是 "abc" 的异位词。
下标 6 的子串 "bac" 是 "abc" 的异位词。
```

```text
输入：s = "abab", p = "ab"
输出：[0,1,2]
解释：
"ab"、"ba"、"ab" 都与目标字符串 "ab" 互为异位词。
```

**容易误解的地方：**

1. 本题要求返回所有符合条件的起始下标，不是只返回一个。
2. 判断异位词必须比较每种字符的出现次数，不能只比较字符种类。
3. 窗口长度必须固定为 `p.length()`，因为异位词长度不会改变。
4. 同一个位置只能对应一个窗口，窗口每次向右移动一格。
5. 题目只包含小写英文字母，因此可以使用长度为 26 的数组代替哈希表。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 `s` | 输入 `p` | 期望输出 | 测试目的 |
|---|---|---|---|---|
| B01 | `"cbaebabacd"` | `"abc"` | `[0,6]` | 官方典型样例 |
| B02 | `"abab"` | `"ab"` | `[0,1,2]` | 相邻窗口均可能命中 |
| B03 | `"aaaa"` | `"aa"` | `[0,1,2]` | 大量重复字符 |
| B04 | `"ab"` | `"abc"` | `[]` | 目标长度大于搜索串 |
| B05 | `"baa"` | `"aa"` | `[1]` | 字符频次必须完全一致 |
| B06 | `"abc"` | `"abc"` | `[0]` | 整个字符串恰好命中 |
| B07 | `"aabbcc"` | `"aabc"` | `[]` | 字符种类相同但频次不匹配 |
| B08 | `"abcabc"` | `"cab"` | `[0,1,2,3]` | 多个连续异位词窗口 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 首个窗口建立 | `s="cba"`, `p="abc"` | 窗口频次与目标频次相等 |
| 窗口移出左侧字符 | `s="cbaebabacd"`, `p="abc"` | 每次右移都移除最左侧旧字符 |
| 窗口加入右侧字符 | 同上 | 新字符频次及时增加 |
| 字符种类相同但次数不同 | `s="aabbcc"`, `p="aabc"` | 不能错误地判断为异位词 |
| 差异计数从 0 变为非 0 | 任意命中窗口滑出一个字符 | `nonZero` 增加 |
| 差异计数从非 0 变回 0 | 窗口重新满足频次要求 | `nonZero` 减少 |
| 最后一个合法窗口 | `s="abab"`, `p="ab"` | 不能漏掉字符串末尾窗口 |

### 2.3 固定窗口不变量

窗口始终表示 `s[left ... right]`，并维护：

- 窗口长度不超过 `p.length()`。
- 当窗口长度达到 `p.length()` 时，才有资格判断是否为异位词。
- 窗口内每种字符的出现次数，必须与 `p` 中对应字符的出现次数完全一致。

异位词判断本质上是一个**频次向量相等问题**：

\\[
countWindow[c] = countPattern[c],\\quad c \\in \\{a,\\ldots,z\\}
\\]

## 三、解法一：定长滑动窗口 + 两组频次数组

### 3.1 核心思想

由于 `p` 的所有异位词长度都固定为 `m = p.length()`，所以可以让窗口长度始终保持为 `m`。

使用两个长度为 26 的数组：

- `need`：记录目标字符串 `p` 中每个字母出现的次数。
- `window`：记录当前窗口中每个字母出现的次数。

每次窗口向右移动一格：

1. 新字符进入窗口，对应频次加一。
2. 如果窗口长度超过 `m`，旧字符离开窗口，对应频次减一。
3. 当窗口长度等于 `m` 时，比较 `need` 与 `window`。
4. 如果 26 个字母的频次全部相同，当前窗口就是一个异位词，记录其起始下标。

因为字母范围固定为 26 个小写英文字母，所以每次比较 26 个位置是常数成本。

### 3.2 执行步骤

1. 令 `m = p.length()`、`n = s.length()`。
2. 如果 `m > n`，不可能存在答案，直接返回空列表。
3. 创建 `need[26]` 和 `window[26]`。
4. 遍历 `p`，统计目标字符频次。
5. 使用右指针 `right` 遍历 `s`：
   - 将 `s[right]` 加入窗口。
   - 如果当前窗口长度大于 `m`，移除 `s[right - m]`。
   - 如果当前窗口长度恰好等于 `m`，比较两组频次数组。
6. 两组频次完全相同，则记录起始下标 `right - m + 1`。
7. 遍历结束后返回所有起始下标。

### 3.3 手工推演

输入：`s = "cbaebabacd"`，`p = "abc"`。

目标频次：

```text
a:1  b:1  c:1
```

窗口长度固定为 3：

| 窗口起始下标 | 当前窗口 | 窗口频次 | 是否匹配 |
|---:|---|---|---|
| 0 | `cba` | a:1, b:1, c:1 | 是，记录 0 |
| 1 | `bae` | a:1, b:1, e:1 | 否 |
| 2 | `aeb` | a:1, b:1, e:1 | 否 |
| 3 | `eba` | a:1, b:1, e:1 | 否 |
| 4 | `bab` | a:0, b:2, c:0 | 否 |
| 5 | `aba` | a:2, b:1, c:0 | 否 |
| 6 | `bac` | a:1, b:1, c:1 | 是，记录 6 |
| 7 | `acd` | a:1, c:1, d:1 | 否 |

最终返回 `[0,6]`。

### 3.4 正确性依据

异位词必须与目标字符串长度相同，并且每个字符出现次数完全一致。

算法枚举了 `s` 中所有长度为 `m` 的连续窗口。窗口每次右移一格，通过加入新字符和移除旧字符，准确维护当前窗口的频次数组。

对于每个长度为 `m` 的窗口，算法比较 26 个小写字母的出现次数。只有所有字符频次都与 `p` 相同才记录答案。因此：

- 不会把字符频次不匹配的窗口加入答案。
- 每个合法起始位置都会对应一个被检查的窗口，不会遗漏。
- 每个窗口只检查一次，不会重复记录同一位置。

所以返回的下标集合恰好是所有异位词子串的起始位置。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>
#include <string.h>

int* findAnagrams(char* s, char* p, int* returnSize) {
    int n = (int)strlen(s);
    int m = (int)strlen(p);
    *returnSize = 0;

    if (m == 0 || m > n) {
        return NULL;
    }

    int need[26] = {0};
    int window[26] = {0};
    int capacity = n - m + 1;
    int* answer = (int*)malloc(sizeof(int) * capacity);

    // 统计目标字符串中每个小写字母的出现次数
    for (int i = 0; i < m; i++) {
        need[p[i] - ''a'']++;
    }

    // 右指针扩张窗口，窗口超长时移除最左侧字符
    for (int right = 0; right < n; right++) {
        window[s[right] - ''a'']++;

        if (right >= m) {
            window[s[right - m] - ''a'']--;
        }

        // 只有长度恰好为 m 的窗口才可能是异位词
        if (right >= m - 1) {
            int same = 1;
            for (int k = 0; k < 26; k++) {
                if (need[k] != window[k]) {
                    same = 0;
                    break;
                }
            }

            if (same) {
                answer[(*returnSize)++] = right - m + 1;
            }
        }
    }

    return answer;
}
```

```cpp
#include <string>
#include <vector>
using namespace std;

class Solution {
public:
    vector<int> findAnagrams(string s, string p) {
        vector<int> answer;
        int n = (int)s.size();
        int m = (int)p.size();

        if (m == 0 || m > n) return answer;

        vector<int> need(26, 0);
        vector<int> window(26, 0);

        // 先统计目标字符串 p 的字符频次
        for (char c : p) {
            need[c - ''a'']++;
        }

        // 通过进入和离开窗口的字符维护固定长度窗口
        for (int right = 0; right < n; right++) {
            window[s[right] - ''a'']++;

            if (right >= m) {
                window[s[right - m] - ''a'']--;
            }

            // 窗口长度达到 m 后，比较全部 26 种字符的频次
            if (right >= m - 1 && need == window) {
                answer.push_back(right - m + 1);
            }
        }

        return answer;
    }
};
```

```java
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

class Solution {
    public List<Integer> findAnagrams(String s, String p) {
        List<Integer> answer = new ArrayList<>();
        int n = s.length();
        int m = p.length();

        if (m == 0 || m > n) {
            return answer;
        }

        int[] need = new int[26];
        int[] window = new int[26];

        // 统计目标字符串 p 中每个字母需要出现的次数
        for (int i = 0; i < m; i++) {
            need[p.charAt(i) - ''a'']++;
        }

        // 右边界每前进一步，就把新字符加入窗口
        for (int right = 0; right < n; right++) {
            window[s.charAt(right) - ''a'']++;

            // 窗口长度超过 m 时，移除最左侧的旧字符
            if (right >= m) {
                window[s.charAt(right - m) - ''a'']--;
            }

            // 固定长度窗口与目标频次完全相同才记录起点
            if (right >= m - 1 && Arrays.equals(need, window)) {
                answer.add(right - m + 1);
            }
        }

        return answer;
    }
}
```

```python
from typing import List

class Solution:
    def findAnagrams(self, s: str, p: str) -> List[int]:
        answer = []
        n = len(s)
        m = len(p)

        if m == 0 or m > n:
            return answer

        need = [0] * 26
        window = [0] * 26

        # 先建立目标字符串的字母频次表
        for ch in p:
            need[ord(ch) - ord(''a'')] += 1

        # 每次加入右侧新字符，并在窗口超长时移除左侧字符
        for right, ch in enumerate(s):
            window[ord(ch) - ord(''a'')] += 1

            if right >= m:
                outgoing = s[right - m]
                window[ord(outgoing) - ord(''a'')] -= 1

            # 只有固定窗口长度达到 m 才进行频次比较
            if right >= m - 1 and need == window:
                answer.append(right - m + 1)

        return answer
```

```javascript
var findAnagrams = function(s, p) {
    const answer = [];
    const n = s.length;
    const m = p.length;

    if (m === 0 || m > n) return answer;

    const need = new Array(26).fill(0);
    const window = new Array(26).fill(0);

    // 统计目标字符串中每个字母需要出现的次数
    for (const ch of p) {
        need[ch.charCodeAt(0) - 97]++;
    }

    // 右指针扩张窗口，窗口超长时移除最左侧字符
    for (let right = 0; right < n; right++) {
        window[s.charCodeAt(right) - 97]++;

        if (right >= m) {
            window[s.charCodeAt(right - m) - 97]--;
        }

        // 比较 26 个字符的频次，匹配时记录窗口起始下标
        if (right >= m - 1) {
            let same = true;
            for (let k = 0; k < 26; k++) {
                if (need[k] !== window[k]) {
                    same = false;
                    break;
                }
            }

            if (same) {
                answer.push(right - m + 1);
            }
        }
    }

    return answer;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(26 × (n - m + 1))`，由于字符集固定为 26 个小写字母，可简化为 `O(n)`。
- **额外空间复杂度：** `O(26) = O(1)`。只维护两组长度为 26 的频次数组，不计返回结果。
- **优点：** 模型直观，窗口长度和频次数组都容易检查。
- **局限：** 每移动一次窗口都要比较 26 个位置。虽然渐近复杂度仍是 `O(n)`，但可以进一步减少常数操作。

## 四、解法二：定长滑动窗口 + 差异计数（O(1) 判断窗口是否匹配）

### 4.1 核心思想

上一种方法每次移动窗口，都要遍历 26 个字母，判断两组频次数组是否相同。

其实不需要每次都从头比较 26 个位置。

可以只维护一组差异数组：

\\[
diff[c] = count_p[c] - countWindow[c]
\\]

如果某个字符的频次不同，对应的 `diff[c]` 就不为 0。

再维护一个变量：

- `nonZero`：当前差异数组中不为 0 的位置数量。

那么：

- `nonZero == 0`：所有字符频次都相等，当前窗口就是异位词。
- `nonZero != 0`：至少有一种字符频次不同，当前窗口不是异位词。

窗口右移时，只会发生两件事：

1. 旧字符离开窗口：`diff[old]++`。
2. 新字符进入窗口：`diff[new]--`。

每次只修改两个字符的差异，不需要重新比较 26 个位置。

这是一种**增量维护（Incremental Maintenance）**：只更新发生变化的状态，而不是每次重新计算全部状态。

### 4.2 执行步骤

1. 如果 `p` 比 `s` 长，直接返回空列表。
2. 创建 `diff[26]`，先统计 `p` 中每个字符的频次。
3. 再将 `s` 的第一个长度为 `m` 的窗口频次从 `diff` 中减去。
4. 遍历 `diff`，统计非零位置数量 `nonZero`。
5. 从窗口起点 `start = 0` 开始：
   - 如果 `nonZero == 0`，记录 `start`。
   - 如果还有下一个窗口：
     - 当前窗口最左字符离开，执行 `diff[outgoing]++`。
     - 下一个窗口最右字符进入，执行 `diff[incoming]--`。
6. 更新差异计数时：
   - 修改前如果该位置为 0，修改后会变成非零，`nonZero++`。
   - 修改后如果该位置重新变成 0，`nonZero--`。
7. 所有窗口处理结束后返回答案。

### 4.3 手工推演

输入：`s = "abab"`，`p = "ab"`。

目标频次与第一个窗口频次相同：

```text
p      = "ab"
window = "ab"
diff   = [0, 0, 0, ...]
nonZero = 0
```

窗口向右移动：

| 窗口起点 | 当前窗口 | 移出字符 | 移入字符 | diff 是否全为 0 | 是否记录 |
|---:|---|---|---|---|---|
| 0 | `ab` | — | — | 是 | 记录 0 |
| 1 | `ba` | a | a | 是 | 记录 1 |
| 2 | `ab` | b | b | 是 | 记录 2 |

从 `"ab"` 移动到 `"ba"` 时，移出的是 `a`，移入的也是 `a`，窗口频次没有变化；从 `"ba"` 移动到 `"ab"` 时，移出 `b`，移入 `b`，频次仍然没有变化。

所以三个窗口都满足异位词条件，答案为 `[0,1,2]`。

### 4.4 正确性依据

差异数组的定义为：

\\[
diff[c] = count_p[c] - countWindow[c]
\\]

因此：

\\[
nonZero = 0
\\]

当且仅当每个字符的 `diff[c]` 都为 0，也就是窗口与目标字符串的所有字符频次完全相同。

窗口移动时，只有一个字符离开、一个字符进入。离开的字符使窗口计数减一，因此 `diff` 对应位置加一；进入的字符使窗口计数加一，因此 `diff` 对应位置减一。

`adjust` 操作在修改前后检查该位置是否为零，准确维护非零位置数量。于是 `nonZero` 始终等于差异数组中非零元素的数量。

每个固定长度窗口只在 `nonZero == 0` 时被记录，因此不会产生错误答案；所有窗口起点都会被检查，因此不会遗漏合法答案。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>
#include <string.h>

// 修改一个字符的频次差异，并同步维护非零位置数量
static void adjustDiff(int diff[26], int index, int delta, int* nonZero) {
    if (diff[index] == 0) {
        (*nonZero)++;
    }

    diff[index] += delta;

    if (diff[index] == 0) {
        (*nonZero)--;
    }
}

int* findAnagrams(char* s, char* p, int* returnSize) {
    int n = (int)strlen(s);
    int m = (int)strlen(p);
    *returnSize = 0;

    if (m == 0 || m > n) {
        return NULL;
    }

    int diff[26] = {0};
    int capacity = n - m + 1;
    int* answer = (int*)malloc(sizeof(int) * capacity);

    // 目标字符串增加需求，首个窗口抵消对应的字符数量
    for (int i = 0; i < m; i++) {
        diff[p[i] - ''a'']++;
        diff[s[i] - ''a'']--;
    }

    int nonZero = 0;
    for (int i = 0; i < 26; i++) {
        if (diff[i] != 0) nonZero++;
    }

    // 每个窗口起点只检查一次，窗口右移时只修改两个字符
    for (int start = 0; start <= n - m; start++) {
        if (nonZero == 0) {
            answer[(*returnSize)++] = start;
        }

        if (start < n - m) {
            int outgoing = s[start] - ''a'';
            int incoming = s[start + m] - ''a'';

            // 旧字符离开窗口，目标与窗口的差值增加一
            adjustDiff(diff, outgoing, 1, &nonZero);

            // 新字符进入窗口，目标与窗口的差值减少一
            adjustDiff(diff, incoming, -1, &nonZero);
        }
    }

    return answer;
}
```

```cpp
#include <string>
#include <vector>
using namespace std;

class Solution {
public:
    vector<int> findAnagrams(string s, string p) {
        vector<int> answer;
        int n = (int)s.size();
        int m = (int)p.size();

        if (m == 0 || m > n) return answer;

        vector<int> diff(26, 0);

        // diff 表示目标频次减去当前窗口频次
        for (int i = 0; i < m; i++) {
            diff[p[i] - ''a'']++;
            diff[s[i] - ''a'']--;
        }

        int nonZero = 0;
        for (int value : diff) {
            if (value != 0) nonZero++;
        }

        // 单次字符变化只影响一个差异位置及 nonZero
        auto adjust = [&](int index, int delta) {
            if (diff[index] == 0) nonZero++;
            diff[index] += delta;
            if (diff[index] == 0) nonZero--;
        };

        // 检查当前窗口，再通过移出和移入字符构造下一个窗口
        for (int start = 0; start <= n - m; start++) {
            if (nonZero == 0) {
                answer.push_back(start);
            }

            if (start < n - m) {
                adjust(s[start] - ''a'', 1);
                adjust(s[start + m] - ''a'', -1);
            }
        }

        return answer;
    }
};
```

```java
import java.util.ArrayList;
import java.util.List;

class Solution {
    // 修改一个字符的频次差异，并同步更新非零位置数量
    private void adjust(int[] diff, int index, int delta, int[] nonZero) {
        if (diff[index] == 0) {
            nonZero[0]++;
        }

        diff[index] += delta;

        if (diff[index] == 0) {
            nonZero[0]--;
        }
    }

    public List<Integer> findAnagrams(String s, String p) {
        List<Integer> answer = new ArrayList<>();
        int n = s.length();
        int m = p.length();

        if (m == 0 || m > n) {
            return answer;
        }

        int[] diff = new int[26];

        // 目标字符串频次减去第一个窗口的频次
        for (int i = 0; i < m; i++) {
            diff[p.charAt(i) - ''a'']++;
            diff[s.charAt(i) - ''a'']--;
        }

        int[] nonZero = {0};
        for (int value : diff) {
            if (value != 0) nonZero[0]++;
        }

        // 每个窗口只检查 nonZero，无需再次比较完整频次数组
        for (int start = 0; start <= n - m; start++) {
            if (nonZero[0] == 0) {
                answer.add(start);
            }

            if (start < n - m) {
                int outgoing = s.charAt(start) - ''a'';
                int incoming = s.charAt(start + m) - ''a'';

                // 移出字符使窗口频次减少，因此差异值增加
                adjust(diff, outgoing, 1, nonZero);

                // 移入字符使窗口频次增加，因此差异值减少
                adjust(diff, incoming, -1, nonZero);
            }
        }

        return answer;
    }
}
```

```python
from typing import List

class Solution:
    def findAnagrams(self, s: str, p: str) -> List[int]:
        answer = []
        n = len(s)
        m = len(p)

        if m == 0 or m > n:
            return answer

        diff = [0] * 26

        # 目标字符串频次减去第一个固定窗口的频次
        for i in range(m):
            diff[ord(p[i]) - ord(''a'')] += 1
            diff[ord(s[i]) - ord(''a'')] -= 1

        non_zero = sum(value != 0 for value in diff)

        # 修改一个差异位置时，只需局部更新非零位置数量
        def adjust(index: int, delta: int) -> None:
            nonlocal non_zero
            if diff[index] == 0:
                non_zero += 1
            diff[index] += delta
            if diff[index] == 0:
                non_zero -= 1

        # 每次检查当前窗口，再把窗口向右移动一格
        for start in range(n - m + 1):
            if non_zero == 0:
                answer.append(start)

            if start < n - m:
                outgoing = ord(s[start]) - ord(''a'')
                incoming = ord(s[start + m]) - ord(''a'')

                # 旧字符离开，窗口计数减少，差异值增加
                adjust(outgoing, 1)

                # 新字符进入，窗口计数增加，差异值减少
                adjust(incoming, -1)

        return answer
```

```javascript
var findAnagrams = function(s, p) {
    const answer = [];
    const n = s.length;
    const m = p.length;

    if (m === 0 || m > n) return answer;

    const diff = new Array(26).fill(0);

    // 目标字符串频次减去第一个窗口的频次
    for (let i = 0; i < m; i++) {
        diff[p.charCodeAt(i) - 97]++;
        diff[s.charCodeAt(i) - 97]--;
    }

    let nonZero = diff.reduce((count, value) => count + (value !== 0 ? 1 : 0), 0);

    // 修改单个字符差异时，只维护受影响的位置
    const adjust = (index, delta) => {
        if (diff[index] === 0) nonZero++;
        diff[index] += delta;
        if (diff[index] === 0) nonZero--;
    };

    // 每个窗口起点检查一次，随后增量更新下一个窗口
    for (let start = 0; start <= n - m; start++) {
        if (nonZero === 0) {
            answer.push(start);
        }

        if (start < n - m) {
            const outgoing = s.charCodeAt(start) - 97;
            const incoming = s.charCodeAt(start + m) - 97;

            // 移出旧字符，差异值增加
            adjust(outgoing, 1);

            // 加入新字符，差异值减少
            adjust(incoming, -1);
        }
    }

    return answer;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n + 26)`，即 `O(n)`。初始化频次数组需要 `O(m)`，统计差异需要 `O(26)`，每次窗口移动只修改两个位置。
- **额外空间复杂度：** `O(26) = O(1)`，不计返回结果。
- **优点：** 每次窗口移动只进行常数次状态更新，不需要比较完整的 26 项数组。
- **局限：** 实现比直接比较频次数组复杂，必须正确维护 `nonZero`，尤其要区分修改前为零和修改后为零这两个时刻。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 定长窗口 + 两组频次数组 | 每个窗口直接比较 26 种字符频次 | `O(26n) = O(n)` | `O(1)` | 最直观，适合初学和调试 | 每次移动都要比较 26 个位置 |
| 定长窗口 + 差异计数 | 维护频次差异及非零位置数量 | `O(n)` | `O(1)` | 每次窗口移动只更新两个字符 | 状态维护更精细，容易写错更新顺序 |

**推荐选择：** 先写第一种解法，确保理解固定窗口、字符频次和窗口边界；再掌握第二种解法，体会如何通过增量维护把重复比较转化为常数次更新。

**题型识别信号：**

> 在字符串中寻找与目标字符串具有相同字符组成的连续片段，且片段长度固定——考虑定长滑动窗口 + 字符频次统计。

这道题真正训练的是：**当窗口每次只发生少量变化时，如何只维护变化部分，而不是反复统计整个窗口。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-560', 'LeetCode 560｜和为 K 的子数组：前缀和 + HashMap', '从连续子数组的暴力枚举出发，利用前缀和差值公式将区间和转化为历史前缀状态查询，再用 HashMap 记录前缀和出现次数，实现一次遍历统计所有目标和子数组。重点解释负数场景、初始前缀和 0、重复前缀和，以及先查询后更新的原因。', '## 一、题目描述

**题目：** 和为 K 的子数组（Subarray Sum Equals K）

**题目来源：** [LeetCode 560. 和为 K 的子数组](https://leetcode.cn/problems/subarray-sum-equals-k/)  
**题目难度：** 中等  
**所属专题：** 前缀和 / 哈希表

给定一个整数数组 `nums` 和一个整数 `k`，请统计并返回数组中和为 `k` 的**连续非空子数组**的个数。

**输入：**

- `nums`：整数数组。
- `k`：目标子数组和。
- `1 <= nums.length <= 2 * 10^4`。
- `-1000 <= nums[i] <= 1000`。
- `-10^7 <= k <= 10^7`。

**输出：** 返回所有元素和等于 `k` 的连续非空子数组数量。

**重要概念：子数组（Subarray）**

子数组必须连续。例如：

```text
nums = [1, 2, 3, 4]

[1, 2] 是子数组
[2, 3, 4] 是子数组
[1, 3] 不是子数组，因为中间跳过了 2
```

**示例：**

```text
输入：nums = [1,1,1], k = 2
输出：2
解释：满足条件的子数组为 [1,1]、[1,1]。
```

```text
输入：nums = [1,2,3], k = 3
输出：2
解释：满足条件的子数组为 [1,2]、[3]。
```

**容易误解的地方：**

1. 题目要求统计子数组的**数量**，不是返回某一个子数组。
2. 子数组必须连续，并且不能为空。
3. 数组允许出现负数和 0，因此不能直接套用“窗口和超过 k 就收缩”的普通滑动窗口。
4. 同一个前缀和可能出现多次，每一次都代表一个不同的起点，必须记录出现次数，而不只是记录是否出现过。
5. 统计答案时，应先查询之前的前缀和，再把当前前缀和加入哈希表，避免把空区间计算进去。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 `nums` | `k` | 期望输出 | 测试目的 |
|---|---|---:|---:|---|
| B01 | `[1,1,1]` | 2 | `2` | 官方典型样例 |
| B02 | `[1,2,3]` | 3 | `2` | 不同长度的子数组 |
| B03 | `[1,-1,0]` | 0 | `3` | 负数与零 |
| B04 | `[0,0,0]` | 0 | `6` | 重复前缀和、多组答案 |
| B05 | `[3,4,7,2,-3,1,4,2]` | 7 | `4` | 较长数组中的多段匹配 |
| B06 | `[-1,-1,1]` | 0 | `1` | 负数抵消 |
| B07 | `[1]` | 0 | `0` | 单元素、不满足目标 |
| B08 | `[1]` | 1 | `1` | 单元素、恰好满足 |
| B09 | `[1,-1,1,-1]` | 0 | `4` | 多次出现相同前缀和 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 前缀和为 0 的初始状态 | `[1,-1]`, `k=1` | 初始 `freq[0]=1` 能统计从下标 0 开始的子数组 |
| 当前前缀和减去 k 已出现 | `[1,2,3]`, `k=3` | 当前前缀和为 3 时，能找到之前的前缀和 0 |
| 同一个前缀和出现多次 | `[0,0,0]`, `k=0` | 哈希表保存频次，不能只保存布尔值 |
| 负数使前缀和下降 | `[1,-1,0]`, `k=0` | 算法不能依赖窗口和单调变化 |
| 当前前缀和重复 | `[1,-1,1,-1]`, `k=0` | 先查询，再更新当前前缀和频次 |
| 答案累计较大 | 20,000 个 0，`k=0` | 答案为 `200010000`，验证计数范围 |

### 2.3 前缀和核心公式

定义：

\\[
prefix[i] = nums[0] + nums[1] + \\cdots + nums[i-1]
\\]

其中 `prefix[0] = 0`。

下标区间 `[left, right]` 的子数组和为：

\\[
sum(left,right) = prefix[right+1] - prefix[left]
\\]

如果当前遍历到位置 `right`，当前前缀和为 `currentPrefix`，那么要让子数组和等于 `k`，之前必须出现过：

\\[
previousPrefix = currentPrefix - k
\\]

因此，只需要统计历史前缀和 `currentPrefix - k` 出现过多少次。

## 三、解法一：枚举左端点 + 累加右端点（暴力基准）

### 3.1 核心思想

最直接的做法是枚举所有连续子数组：

- 固定一个左端点 `left`。
- 从 `left` 开始向右扩展右端点 `right`。
- 每扩展一次，就把新元素累加到当前子数组和中。
- 如果当前和等于 `k`，答案加一。

不需要每次重新计算整个区间的和，只需在扩展右端点时增量累加。

这比“三层循环：左端点、右端点、重新求和”更好，但仍然需要枚举所有起点和终点。

### 3.2 执行步骤

1. 初始化答案 `count = 0`。
2. 使用 `left` 枚举每一个可能的子数组起点。
3. 每次固定 `left`，将当前子数组和 `sum` 重置为 0。
4. 使用 `right` 从 `left` 向右遍历。
5. 将 `nums[right]` 加入 `sum`。
6. 如果 `sum == k`，则 `count++`。
7. 所有左端点处理完成后返回 `count`。

### 3.3 手工推演

输入：`nums = [1,1,1]`，`k = 2`。

| left | right | 当前子数组 | 当前和 | 是否命中 |
|---:|---:|---|---:|---|
| 0 | 0 | `[1]` | 1 | 否 |
| 0 | 1 | `[1,1]` | 2 | 是 |
| 0 | 2 | `[1,1,1]` | 3 | 否 |
| 1 | 1 | `[1]` | 1 | 否 |
| 1 | 2 | `[1,1]` | 2 | 是 |
| 2 | 2 | `[1]` | 1 | 否 |

最终答案为 2。

### 3.4 正确性依据

任意一个非空连续子数组都唯一对应一组左右端点 `(left, right)`，其中 `0 <= left <= right < n`。

算法枚举了所有这样的端点组合，并且在固定左端点时，通过逐步累加右端点对应的元素，准确得到每个子数组的和。

因此，每一个和为 `k` 的非空子数组都会被统计一次，不满足条件的子数组不会被统计，最终计数正确。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
int subarraySum(int* nums, int numsSize, int k) {
    int count = 0;

    // 枚举每一个可能的子数组左端点
    for (int left = 0; left < numsSize; left++) {
        long long sum = 0;

        // 固定左端点，逐步扩展右端点并累加区间和
        for (int right = left; right < numsSize; right++) {
            sum += nums[right];

            // 每个右端点对应一个非空连续子数组
            if (sum == k) {
                count++;
            }
        }
    }

    return count;
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    int subarraySum(vector<int>& nums, int k) {
        int count = 0;

        // 枚举所有可能的左端点
        for (int left = 0; left < (int)nums.size(); left++) {
            long long sum = 0;

            // 右端点不断向右扩展，避免重复计算区间和
            for (int right = left; right < (int)nums.size(); right++) {
                sum += nums[right];

                // 当前连续子数组的和等于 k 时计数
                if (sum == k) {
                    count++;
                }
            }
        }

        return count;
    }
};
```

```java
class Solution {
    public int subarraySum(int[] nums, int k) {
        int count = 0;

        // 固定左端点，枚举所有可能的子数组起点
        for (int left = 0; left < nums.length; left++) {
            long sum = 0;

            // 右端点逐步扩展，当前区间和只需增量更新
            for (int right = left; right < nums.length; right++) {
                sum += nums[right];

                // 当前子数组非空，且其元素和恰好等于 k
                if (sum == k) {
                    count++;
                }
            }
        }

        return count;
    }
}
```

```python
from typing import List

class Solution:
    def subarraySum(self, nums: List[int], k: int) -> int:
        count = 0

        # 依次固定每一个可能的子数组左端点
        for left in range(len(nums)):
            current_sum = 0

            # 右端点向右扩展，只累加新加入的元素
            for right in range(left, len(nums)):
                current_sum += nums[right]

                # 当前连续非空子数组满足目标和时增加计数
                if current_sum == k:
                    count += 1

        return count
```

```javascript
var subarraySum = function(nums, k) {
    let count = 0;

    // 枚举所有可能的子数组左端点
    for (let left = 0; left < nums.length; left++) {
        let sum = 0;

        // 固定左端点，逐步扩展右端点
        for (let right = left; right < nums.length; right++) {
            sum += nums[right];

            // 每次扩展后检查当前连续子数组的和
            if (sum === k) {
                count++;
            }
        }
    }

    return count;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(n²)`。左端点有 `n` 种选择，所有右端点扩展次数合计为 `n(n+1)/2`。
- **额外空间复杂度：** `O(1)`。只使用当前区间和、左右端点和计数变量。
- **优点：** 思路直接，适合建立“枚举所有连续区间”的基准认识。
- **局限：** 当 `n = 2 * 10^4` 时，最坏情况下需要检查约 2 亿个区间，不能作为本题的大规模提交方案。

## 四、解法二：前缀和 + HashMap（一次遍历统计）

### 4.1 核心思想

暴力方法的瓶颈在于：固定右端点时，我们仍然需要考虑很多左端点。

前缀和公式提供了一个关键转化：

\\[
subarraySum = currentPrefix - previousPrefix
\\]

要让子数组和为 `k`，就需要：

\\[
previousPrefix = currentPrefix - k
\\]

因此，在从左向右遍历数组时，可以用哈希表记录**此前每个前缀和出现的次数**。

遍历到当前位置：

1. 更新当前前缀和。
2. 查询哈希表中 `currentPrefix - k` 的出现次数。
3. 将这个次数累加到答案。
4. 把当前前缀和的出现次数加一。

这里必须先查询、后记录当前前缀和，否则当 `k = 0` 时，当前前缀和可能与自己匹配，从而错误地把空子数组算进去。

### 4.2 执行步骤

1. 创建哈希表 `freq`，保存“前缀和 → 出现次数”。
2. 初始化 `freq[0] = 1`，表示在数组开始位置之前，前缀和 0 已经出现一次。
3. 初始化 `prefix = 0`、`count = 0`。
4. 从左到右遍历每个元素：
   - `prefix += nums[i]`。
   - 查询 `freq[prefix - k]`，并将其加入答案。
   - 将 `freq[prefix]` 的出现次数加一。
5. 遍历结束后返回 `count`。

### 4.3 手工推演

输入：`nums = [1,1,1]`，`k = 2`。

初始状态：

```text
prefix = 0
freq = {0: 1}
count = 0
```

| 下标 | 当前元素 | prefix | 需要查找的前缀和 `prefix-k` | 查找次数 | count | 更新后的 freq |
|---:|---:|---:|---:|---:|---:|---|
| 0 | 1 | 1 | -1 | 0 | 0 | `{0:1, 1:1}` |
| 1 | 1 | 2 | 0 | 1 | 1 | `{0:1, 1:1, 2:1}` |
| 2 | 1 | 3 | 1 | 1 | 2 | `{0:1, 1:1, 2:1, 3:1}` |

最终答案为 2。

再看重复前缀和：`nums = [0,0,0]`，`k = 0`。

```text
初始 freq = {0: 1}

读入第一个 0：查询到 1 次，答案 +1
读入第二个 0：查询到 2 次，答案 +2
读入第三个 0：查询到 3 次，答案 +3

总答案 = 1 + 2 + 3 = 6
```

这说明哈希表必须保存出现次数，而不是只保存前缀和是否出现过。

### 4.4 正确性依据

处理当前位置时，设当前前缀和为 `P`。任意一个以当前位置为右端点、和为 `k` 的非空子数组，都对应一个此前出现过的前缀和 `P-k`。

哈希表 `freq` 中保存的正是此前每种前缀和的出现次数，因此 `freq[P-k]` 恰好等于以当前位置为右端点、和为 `k` 的子数组数量。

把它累加到答案，就统计了所有以当前位置结尾的合法子数组。遍历每个位置后，每个非空子数组只会按其唯一右端点被统计一次。

初始化 `freq[0]=1` 可以正确处理从数组下标 0 开始的子数组；先查询再更新，则保证当前前缀和不会与自身配对形成空区间。因此算法正确。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdint.h>
#include <stdlib.h>

// 将 64 位前缀和混合后映射到容量为 2 的幂的哈希表下标
static unsigned int hashIndex(long long key, unsigned int mask) {
    uint64_t value = (uint64_t)key;
    value ^= value >> 33;
    value *= UINT64_C(0xff51afd7ed558ccd);
    value ^= value >> 33;
    value *= UINT64_C(0xc4ceb9fe1a85ec53);
    value ^= value >> 33;
    return (unsigned int)(value & mask);
}

int subarraySum(int* nums, int numsSize, int k) {
    if (numsSize <= 0) {
        return 0;
    }

    // 容量取 2 的幂，并预留空间降低开放寻址哈希表的负载因子
    int capacity = 1;
    while (capacity < (numsSize + 1) * 4) {
        capacity <<= 1;
    }

    long long* keys = (long long*)calloc((size_t)capacity, sizeof(long long));
    int* counts = (int*)calloc((size_t)capacity, sizeof(int));
    unsigned char* used = (unsigned char*)calloc((size_t)capacity, sizeof(unsigned char));

    if (keys == NULL || counts == NULL || used == NULL) {
        free(keys);
        free(counts);
        free(used);
        return 0;
    }

    unsigned int mask = (unsigned int)capacity - 1U;
    unsigned int slot = hashIndex(0, mask);

    // 前缀和 0 在数组开始之前出现一次，用于统计从下标 0 开始的区间
    used[slot] = 1;
    keys[slot] = 0;
    counts[slot] = 1;

    long long prefix = 0;
    int answer = 0;

    for (int i = 0; i < numsSize; i++) {
        prefix += nums[i];
        long long wanted = prefix - k;

        // 先查询历史前缀和，避免当前前缀和与自身配对
        slot = hashIndex(wanted, mask);
        while (used[slot] && keys[slot] != wanted) {
            slot = (slot + 1U) & mask;
        }
        if (used[slot]) {
            answer += counts[slot];
        }

        // 再把当前前缀和的出现次数写入哈希表
        slot = hashIndex(prefix, mask);
        while (used[slot] && keys[slot] != prefix) {
            slot = (slot + 1U) & mask;
        }
        if (!used[slot]) {
            used[slot] = 1;
            keys[slot] = prefix;
        }
        counts[slot]++;
    }

    free(keys);
    free(counts);
    free(used);
    return answer;
}
```

```cpp
#include <unordered_map>
#include <vector>
using namespace std;

class Solution {
public:
    int subarraySum(vector<int>& nums, int k) {
        unordered_map<long long, int> freq;

        // 前缀和 0 先出现一次，表示数组开始位置之前的边界
        freq[0] = 1;

        long long prefix = 0;
        int answer = 0;

        for (int num : nums) {
            prefix += num;
            long long wanted = prefix - k;

            // 查询此前需要的前缀和出现次数，累加所有合法起点
            if (freq.count(wanted)) {
                answer += freq[wanted];
            }

            // 当前前缀和只能在查询之后加入，避免统计空子数组
            freq[prefix]++;
        }

        return answer;
    }
};
```

```java
import java.util.HashMap;
import java.util.Map;

class Solution {
    public int subarraySum(int[] nums, int k) {
        Map<Long, Integer> freq = new HashMap<>();

        // 前缀和 0 在数组开始之前出现一次
        freq.put(0L, 1);

        long prefix = 0;
        int answer = 0;

        for (int num : nums) {
            prefix += num;
            long wanted = prefix - k;

            // 当前前缀和减去 k，得到所有可能的历史起点前缀和
            answer += freq.getOrDefault(wanted, 0);

            // 查询结束后再登记当前前缀和及其出现次数
            freq.put(prefix, freq.getOrDefault(prefix, 0) + 1);
        }

        return answer;
    }
}
```

```python
from typing import List

class Solution:
    def subarraySum(self, nums: List[int], k: int) -> int:
        freq = {0: 1}

        # 初始前缀和 0 出现一次，用于覆盖从数组开头开始的子数组
        prefix = 0
        answer = 0

        for num in nums:
            prefix += num
            wanted = prefix - k

            # 查询此前出现过多少次所需前缀和
            answer += freq.get(wanted, 0)

            # 当前前缀和在查询后登记，保证子数组非空
            freq[prefix] = freq.get(prefix, 0) + 1

        return answer
```

```javascript
var subarraySum = function(nums, k) {
    const freq = new Map();

    // 虚拟的数组起点前缀和为 0，出现次数为 1
    freq.set(0, 1);

    let prefix = 0;
    let answer = 0;

    for (const num of nums) {
        prefix += num;
        const wanted = prefix - k;

        // 统计此前满足差值条件的前缀和数量
        answer += freq.get(wanted) || 0;

        // 查询完成后再更新当前前缀和的出现次数
        freq.set(prefix, (freq.get(prefix) || 0) + 1);
    }

    return answer;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** 平均 `O(n)`。每个元素只遍历一次，哈希表查询和更新的平均时间复杂度为 `O(1)`。
- **额外空间复杂度：** `O(n)`。最坏情况下，每个位置都产生一个不同的前缀和。
- **优点：** 将枚举所有起点的过程转化为一次哈希查询，能够处理正数、负数和 0。
- **注意：** C 语言没有标准库哈希表，因此代码使用开放寻址法实现了一个轻量级整数哈希表；C++、Java、Python、JavaScript 使用各自语言的映射结构。哈希表算法的 `O(n)` 时间复杂度是平均意义上的。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 枚举左端点 + 累加右端点 | 枚举每个连续区间并增量计算区间和 | `O(n²)` | `O(1)` | 最容易理解，适合作为基准 | 数据规模大时会超时 |
| 前缀和 + HashMap | 查询 `prefix-k` 的历史出现次数 | 平均 `O(n)` | `O(n)` | 一次遍历，支持负数和重复前缀和 | 需要维护前缀和频次 |

**推荐选择：** 先理解暴力枚举的“固定左端点、扩展右端点”，再从区间和公式推导出前缀和差值，最后引入哈希表保存历史前缀和频次。

**题型识别信号：**

> 连续子数组 + 目标和 + 数组中可能有负数——优先考虑前缀和；如果还需要统计满足条件的区间数量，考虑前缀和 + HashMap 频次表。

这道题真正训练的是：**把区间问题转化为两个前缀状态之间的差值问题，再用哈希表消除重复查找。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-239', 'LeetCode 239｜滑动窗口最大值：单调递减双端队列', '从逐窗口暴力扫描出发，分析相邻窗口之间的重复工作，再通过单调递减双端队列只保留可能成为窗口最大值的下标。文章解释下标过期、队尾淘汰、队首取最大值三个关键操作，并给出 C、C++、Java、Python、JavaScript 实现。', '## 一、题目描述

**题目：** 滑动窗口最大值（Sliding Window Maximum）

**题目来源：** [LeetCode 239. 滑动窗口最大值](https://leetcode.cn/problems/sliding-window-maximum/)  
**题目难度：** 困难  
**所属专题：** 滑动窗口 / 单调队列 / 双端队列

给定一个整数数组 `nums`，有一个大小为 `k` 的滑动窗口从数组最左侧移动到最右侧。每次窗口向右移动一位，请返回每个窗口中的最大值。

**输入：**

- `nums`：整数数组。
- `k`：滑动窗口大小。
- `1 <= nums.length <= 10^5`。
- `-10^4 <= nums[i] <= 10^4`。
- `1 <= k <= nums.length`。

**输出：** 返回每个长度为 `k` 的连续窗口中的最大值。

**示例：**

```text
输入：nums = [1,3,-1,-3,5,3,6,7], k = 3
输出：[3,3,5,5,6,7]
解释：
窗口 [1,3,-1] 的最大值为 3
窗口 [3,-1,-3] 的最大值为 3
窗口 [-1,-3,5] 的最大值为 5
窗口 [-3,5,3] 的最大值为 5
窗口 [5,3,6] 的最大值为 6
窗口 [3,6,7] 的最大值为 7
```

```text
输入：nums = [1], k = 1
输出：[1]
```

**容易误解的地方：**

1. 窗口每次只向右移动一位，因此相邻窗口有大量重叠元素。
2. 不能每次都重新扫描窗口中的全部元素，否则时间复杂度为 `O(nk)`。
3. 单调队列保存的是**下标**，不是只保存数值，因为需要判断队首元素是否已经离开窗口。
4. 单调队列中的数值从队首到队尾保持单调递减，队首才是当前窗口最大值。
5. 新元素进入时，可以从队尾删除比它小或等于它的元素，因为新元素更靠右、不会更早过期。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 `nums` | `k` | 期望输出 | 测试目的 |
|---|---|---:|---|---|
| B01 | `[1,3,-1,-3,5,3,6,7]` | 3 | `[3,3,5,5,6,7]` | 官方典型样例 |
| B02 | `[1]` | 1 | `[1]` | 单元素窗口 |
| B03 | `[1,3,-1]` | 1 | `[1,3,-1]` | 窗口长度为 1 |
| B04 | `[4,4,4,4]` | 2 | `[4,4,4]` | 重复最大值 |
| B05 | `[-1,-2,-3]` | 2 | `[-1,-2]` | 全部为负数 |
| B06 | `[9,11]` | 2 | `[11]` | 窗口长度等于数组长度 |
| B07 | `[7,6,5,4]` | 3 | `[7,6]` | 最大值逐步过期 |
| B08 | `[1,2,3]` | 3 | `[3]` | 整个数组作为一个窗口 |
| B09 | `[1,2,3]` | 1 | `[1,2,3]` | 每个元素分别成为窗口 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 队首下标过期 | `[9,1,2]`, `k=2` | 下标 0 离开窗口后必须从队首删除 |
| 新元素淘汰队尾较小元素 | `[1,3,2]`, `k=2` | 读入 3 时，队尾的 1 不可能再成为最大值 |
| 相等元素处理 | `[4,4,4,4]`, `k=2` | 使用 `<=` 删除旧的相等值，保留更晚出现的下标 |
| 队列只保留候选最大值 | `[1,2,3,4]`, `k=3` | 队列不会保存所有窗口元素 |
| 负数比较 | `[-1,-2,-3]`, `k=2` | 不能把 0 当成默认最大值 |
| 窗口长度为 1 | `[1,3,-1]`, `k=1` | 每轮旧下标过期，当前元素成为最大值 |

### 2.3 单调队列不变量

队列保存数组下标，并始终满足三个条件：

1. **下标递增：** 从队首到队尾，下标越来越大。
2. **数值递减：** 从队首到队尾，对应的数组值严格递减（本实现遇到相等值时删除旧下标）。
3. **下标有效：** 队列中的下标都属于当前窗口。

因此，队首下标对应的元素就是当前窗口最大值。

## 三、解法一：暴力扫描每个窗口

### 3.1 核心思想

最直接的做法是：窗口每移动一次，就把窗口内的 `k` 个元素全部检查一遍，找到最大值。

例如：

```text
nums = [1, 3, -1, -3, 5, 3, 6, 7]
k = 3

窗口 1：[1, 3, -1] -> 最大值 3
窗口 2：[3, -1, -3] -> 最大值 3
窗口 3：[-1, -3, 5] -> 最大值 5
```

这种方法没有利用相邻窗口之间的重叠关系，但它最容易理解，也能作为优化方案的性能基准。

### 3.2 执行步骤

1. 计算窗口数量 `n - k + 1`。
2. 枚举每一个窗口起点 `start`。
3. 初始化当前窗口最大值为 `nums[start]`。
4. 遍历该窗口剩余的 `k - 1` 个元素。
5. 如果发现更大的元素，就更新当前最大值。
6. 当前窗口扫描结束后，将最大值加入结果。
7. 所有窗口处理完成后返回结果数组。

### 3.3 手工推演

输入：`nums = [1,3,-1,-3,5,3,6,7]`，`k = 3`。

| 窗口起点 | 当前窗口 | 扫描结果 | 最大值 |
|---:|---|---|---:|
| 0 | `[1,3,-1]` | `1 → 3 → 3` | 3 |
| 1 | `[3,-1,-3]` | `3 → 3 → 3` | 3 |
| 2 | `[-1,-3,5]` | `-1 → -1 → 5` | 5 |
| 3 | `[-3,5,3]` | `-3 → 5 → 5` | 5 |
| 4 | `[5,3,6]` | `5 → 5 → 6` | 6 |
| 5 | `[3,6,7]` | `3 → 6 → 7` | 7 |

最终结果为 `[3,3,5,5,6,7]`。

### 3.4 正确性依据

每个窗口都包含且只包含从 `start` 到 `start+k-1` 的 `k` 个元素。算法完整扫描这 `k` 个元素，并通过逐次比较维护其中的最大值。

所有窗口起点从 0 遍历到 `n-k`，因此每个合法窗口都恰好计算一次。每个窗口输出的值都是该窗口的最大值，最终结果正确。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

int* maxSlidingWindow(int* nums, int numsSize, int k, int* returnSize) {
    *returnSize = 0;

    if (k <= 0 || k > numsSize) {
        return NULL;
    }

    int resultCount = numsSize - k + 1;
    int* answer = (int*)malloc(sizeof(int) * resultCount);
    if (answer == NULL) {
        return NULL;
    }

    // 枚举每一个合法的窗口起点
    for (int start = 0; start <= numsSize - k; start++) {
        int maximum = nums[start];

        // 完整扫描当前窗口，维护已经发现的最大值
        for (int j = start + 1; j < start + k; j++) {
            if (nums[j] > maximum) {
                maximum = nums[j];
            }
        }

        // 当前窗口扫描结束，将最大值写入结果
        answer[(*returnSize)++] = maximum;
    }

    return answer;
}
```

```cpp
#include <vector>
#include <algorithm>
using namespace std;

class Solution {
public:
    vector<int> maxSlidingWindow(vector<int>& nums, int k) {
        vector<int> answer;

        // 每个窗口都单独扫描，作为单调队列优化前的基准方案
        for (int start = 0; start <= (int)nums.size() - k; start++) {
            int maximum = nums[start];

            // 遍历当前窗口的剩余元素并更新最大值
            for (int j = start + 1; j < start + k; j++) {
                maximum = max(maximum, nums[j]);
            }

            // 保存当前窗口的最大值
            answer.push_back(maximum);
        }

        return answer;
    }
};
```

```java
import java.util.ArrayList;
import java.util.List;

class Solution {
    public int[] maxSlidingWindow(int[] nums, int k) {
        int[] answer = new int[nums.length - k + 1];

        // 枚举每一个窗口起点
        for (int start = 0; start <= nums.length - k; start++) {
            int maximum = nums[start];

            // 扫描当前窗口中的所有剩余元素
            for (int j = start + 1; j < start + k; j++) {
                maximum = Math.max(maximum, nums[j]);
            }

            // 当前窗口的最大值按窗口顺序写入结果数组
            answer[start] = maximum;
        }

        return answer;
    }
}
```

```python
from typing import List

class Solution:
    def maxSlidingWindow(self, nums: List[int], k: int) -> List[int]:
        answer = []

        # 依次枚举所有长度为 k 的窗口
        for start in range(len(nums) - k + 1):
            maximum = nums[start]

            # 扫描窗口剩余元素，逐步维护最大值
            for j in range(start + 1, start + k):
                maximum = max(maximum, nums[j])

            # 将当前窗口的最大值加入结果
            answer.append(maximum)

        return answer
```

```javascript
var maxSlidingWindow = function(nums, k) {
    const answer = [];

    // 枚举每一个窗口的左端点
    for (let start = 0; start <= nums.length - k; start++) {
        let maximum = nums[start];

        // 重新扫描当前窗口，找到其中的最大元素
        for (let j = start + 1; j < start + k; j++) {
            maximum = Math.max(maximum, nums[j]);
        }

        // 按窗口从左到右的顺序保存最大值
        answer.push(maximum);
    }

    return answer;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O((n-k+1) * k)`，共有 `n-k+1` 个窗口，每个窗口扫描 `k` 个元素；最坏情况下为 `O(nk)`。
- **额外空间复杂度：** `O(1)`，不计返回结果。
- **优点：** 实现简单，适合作为正确性基准。
- **局限：** 相邻窗口高度重叠，但每次都重新扫描全部元素，重复工作很多；当 `n` 达到 `10^5` 时无法满足题目要求。

## 四、解法二：单调递减双端队列（Monotonic Deque）

### 4.1 核心思想

暴力方法的主要问题是：窗口向右移动一格时，只有一个新元素进入、一个旧元素离开，但我们却重新扫描了整个窗口。

可以维护一个**单调递减双端队列**，只保存仍有可能成为窗口最大值的元素下标。

队列从队首到队尾，对应的数值严格递减：

```text
队首                                  队尾
最大候选值  >  次大候选值  >  更小候选值
```

每次新元素 `nums[i]` 进入：

- 如果队尾元素小于或等于 `nums[i]`，就删除队尾元素。
- 因为新元素更大或相等，而且下标更靠右，它至少会比被删除的旧元素晚离开窗口。
- 所以旧元素不可能在未来窗口中重新成为最大值。

同时，窗口每次右移时，还要检查队首下标是否已经过期。

**为什么队列保存下标，而不是只保存数值？**

因为数值本身无法告诉我们它什么时候离开窗口。保存下标，才能通过 `index <= i-k` 判断它是否已经过期。

### 4.2 执行步骤

1. 创建双端队列 `deque`，保存数组下标。
2. 从左到右遍历数组，当前下标为 `i`。
3. **删除过期下标：** 如果队首下标 `<= i-k`，将其从队首移除。
4. **维护单调性：** 如果队尾对应的数值 `<= nums[i]`，持续从队尾移除。
5. 将当前下标 `i` 加入队尾。
6. 当 `i >= k-1` 时，说明第一个完整窗口已经形成。
7. 当前窗口最大值就是队首下标对应的数值 `nums[deque.front]`。
8. 遍历结束后返回所有窗口最大值。

### 4.3 手工推演

输入：`nums = [1,3,-1,-3,5,3,6,7]`，`k = 3`。

表格中的队列保存下标，括号内为对应数值：

| i | 当前值 | 删除过期下标后 | 删除队尾较小或相等值后 | 加入当前下标 | 当前窗口最大值 |
|---:|---:|---|---|---|---:|
| 0 | 1 | `[]` | `[]` | `[(0,1)]` | — |
| 1 | 3 | `[(0,1)]` | `[]` | `[(1,3)]` | — |
| 2 | -1 | `[(1,3)]` | `[(1,3)]` | `[(1,3),(2,-1)]` | 3 |
| 3 | -3 | `[(1,3),(2,-1)]` | 不删除 | `[(1,3),(2,-1),(3,-3)]` | 3 |
| 4 | 5 | 删除过期的下标 1 | 删除 3、-1、-3 | `[(4,5)]` | 5 |
| 5 | 3 | `[(4,5)]` | 不删除 | `[(4,5),(5,3)]` | 5 |
| 6 | 6 | `[(4,5),(5,3)]` | 删除 5、3 | `[(6,6)]` | 6 |
| 7 | 7 | `[(6,6)]` | 删除 6 | `[(7,7)]` | 7 |

最终结果为 `[3,3,5,5,6,7]`。

### 4.4 正确性依据

队列中的下标始终递增，且对应数值严格递减。所有已经离开当前窗口的下标都会从队首删除，因此队列只保存当前窗口内的候选元素。

当新元素进入时，如果队尾元素小于或等于它，那么新元素下标更大、离开窗口更晚，并且数值不小于旧元素。旧元素在新元素仍处于窗口时不可能成为最大值，因此可以安全删除。

经过过期清理和队尾淘汰后，队首就是当前窗口中所有未被支配候选元素的最大值。每当窗口长度达到 `k`，输出队首对应的数值，就得到了该窗口的最大值。

每个下标最多入队一次，也最多从队首或队尾离开一次，因此所有窗口最大值都能在正确结果下以线性时间得到。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

int* maxSlidingWindow(int* nums, int numsSize, int k, int* returnSize) {
    *returnSize = 0;

    if (k <= 0 || k > numsSize) {
        return NULL;
    }

    int resultCount = numsSize - k + 1;
    int* answer = (int*)malloc(sizeof(int) * resultCount);
    int* deque = (int*)malloc(sizeof(int) * k);

    if (answer == NULL || deque == NULL) {
        free(answer);
        free(deque);
        return NULL;
    }

    // 使用循环数组实现容量为 k 的双端队列
    int head = 0;
    int size = 0;
    int output = 0;

    for (int i = 0; i < numsSize; i++) {
        // 队首下标已经离开当前窗口时，将其从队首删除
        while (size > 0 && deque[head] <= i - k) {
            head = (head + 1) % k;
            size--;
        }

        // 新元素不小于队尾元素时，旧队尾不可能再成为最大值
        while (size > 0) {
            int back = (head + size - 1) % k;
            if (nums[deque[back]] <= nums[i]) {
                size--;
            } else {
                break;
            }
        }

        // 当前下标进入队尾，队列数值保持严格递减
        deque[(head + size) % k] = i;
        size++;

        // 窗口形成后，队首对应的数值就是当前窗口最大值
        if (i >= k - 1) {
            answer[output++] = nums[deque[head]];
        }
    }

    free(deque);
    *returnSize = output;
    return answer;
}
```

```cpp
#include <deque>
#include <vector>
using namespace std;

class Solution {
public:
    vector<int> maxSlidingWindow(vector<int>& nums, int k) {
        deque<int> dq;
        vector<int> answer;

        for (int i = 0; i < (int)nums.size(); i++) {
            // 先删除已经离开当前窗口的队首下标
            while (!dq.empty() && dq.front() <= i - k) {
                dq.pop_front();
            }

            // 删除被当前新元素支配的队尾候选下标
            while (!dq.empty() && nums[dq.back()] <= nums[i]) {
                dq.pop_back();
            }

            // 保存当前下标，维持队列下标递增和数值递减
            dq.push_back(i);

            // 完整窗口形成后，队首就是窗口最大值
            if (i >= k - 1) {
                answer.push_back(nums[dq.front()]);
            }
        }

        return answer;
    }
};
```

```java
import java.util.ArrayDeque;
import java.util.Deque;

class Solution {
    public int[] maxSlidingWindow(int[] nums, int k) {
        int[] answer = new int[nums.length - k + 1];
        Deque<Integer> deque = new ArrayDeque<>();
        int output = 0;

        for (int i = 0; i < nums.length; i++) {
            // 队首下标小于当前窗口左边界时，说明它已经过期
            while (!deque.isEmpty() && deque.peekFirst() <= i - k) {
                deque.pollFirst();
            }

            // 新元素更大或相等时，删除不再有机会成为最大值的旧下标
            while (!deque.isEmpty() && nums[deque.peekLast()] <= nums[i]) {
                deque.pollLast();
            }

            // 队列保存下标，以便同时维护单调性和窗口有效范围
            deque.offerLast(i);

            // 当前窗口长度达到 k 后，读取队首对应的最大值
            if (i >= k - 1) {
                answer[output++] = nums[deque.peekFirst()];
            }
        }

        return answer;
    }
}
```

```python
from collections import deque
from typing import List

class Solution:
    def maxSlidingWindow(self, nums: List[int], k: int) -> List[int]:
        dq = deque()
        answer = []

        for i, value in enumerate(nums):
            # 移除已经不属于当前窗口的队首下标
            while dq and dq[0] <= i - k:
                dq.popleft()

            # 新值更大或相等时，队尾旧值不可能再成为窗口最大值
            while dq and nums[dq[-1]] <= value:
                dq.pop()

            # 只把仍可能成为最大值的当前下标加入队尾
            dq.append(i)

            # 窗口完整形成后，队首对应的元素就是最大值
            if i >= k - 1:
                answer.append(nums[dq[0]])

        return answer
```

```javascript
var maxSlidingWindow = function(nums, k) {
    const answer = [];
    const deque = new Array(k);
    let head = 0;
    let size = 0;

    for (let i = 0; i < nums.length; i++) {
        // 队首下标过期时，从循环双端队列的头部删除
        while (size > 0 && deque[head] <= i - k) {
            head = (head + 1) % k;
            size--;
        }

        // 当前值不小于队尾值时，淘汰被支配的旧下标
        while (size > 0) {
            const back = (head + size - 1) % k;
            if (nums[deque[back]] <= nums[i]) {
                size--;
            } else {
                break;
            }
        }

        // 将当前下标加入队尾，保持候选值严格递减
        deque[(head + size) % k] = i;
        size++;

        // 完整窗口形成后，读取队首对应的最大值
        if (i >= k - 1) {
            answer.push(nums[deque[head]]);
        }
    }

    return answer;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n)`。每个下标最多入队一次，最多从队首或队尾删除一次，因此所有队列操作总计为线性次数。
- **额外空间复杂度：** `O(k)`。单调队列最多保存当前窗口中的 `k` 个下标。
- **优点：** 不再重复扫描窗口，适合处理大规模连续区间最值问题。
- **注意：** 本实现使用 `<=` 淘汰队尾相等值，保留更靠右的下标。若使用 `<`，也能得到正确最大值，但队列可能同时保留多个相等最大值。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 暴力扫描 | 每个窗口重新遍历全部元素 | `O(nk)` | `O(1)` | 简单直观，便于验证 | 重复扫描严重，无法通过大规模数据 |
| 单调递减双端队列 | 只保留可能成为窗口最大值的下标 | `O(n)` | `O(k)` | 线性时间，适合连续区间最值 | 需要维护队列的三个不变量 |

**推荐选择：** 先理解暴力扫描为什么重复，再学习单调队列如何淘汰“未来不可能成为答案”的元素。重点不是背诵 `while` 循环，而是理解每个被删除的队尾元素为什么可以永久淘汰。

**题型识别信号：**

> 固定长度窗口 + 每个窗口都要求最大值或最小值——优先考虑单调队列；如果窗口最大值需要动态更新，不要每次重新排序或扫描整个窗口。

这道题真正训练的是：**利用元素之间的支配关系，提前删除永远不会成为答案的候选元素。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-76', 'LeetCode 76｜最小覆盖子串：可变长度滑动窗口与字符频次', '从枚举左右端点的暴力方案出发，建立目标字符需求数组与 missing 缺失计数，通过右指针扩张满足覆盖条件、左指针收缩寻找最短窗口。重点解释重复字符、无关字符、大小写敏感和窗口重新失效时的状态更新。', '## 一、题目描述

**题目：** 最小覆盖子串（Minimum Window Substring）

**题目来源：** [LeetCode 76. 最小覆盖子串](https://leetcode.cn/problems/minimum-window-substring/)  
**题目难度：** 困难  
**所属专题：** 可变长度滑动窗口 / 哈希表 / 字符频次统计

给定两个字符串 `s` 和 `t`，请在 `s` 中找到最短的子串，使得该子串包含 `t` 中的每一个字符，包括字符重复次数。如果不存在符合条件的子串，返回空字符串 `""`。

题目保证符合条件的最短答案唯一。

**输入：**

- `s`：待搜索字符串。
- `t`：需要被覆盖的目标字符串。
- `1 <= s.length, t.length <= 10^5`。
- `s` 和 `t` 由英文字母组成，大小写敏感。

**输出：** 返回 `s` 中最短的、能够覆盖 `t` 所有字符及其重复次数的连续子串；如果不存在，返回空字符串。

**示例：**

```text
输入：s = "ADOBECODEBANC", t = "ABC"
输出："BANC"
解释："BANC" 包含 A、B、C，且是最短的覆盖子串。
```

```text
输入：s = "a", t = "a"
输出："a"
```

```text
输入：s = "a", t = "aa"
输出：""
解释：目标字符串需要两个 a，但 s 中只有一个 a。
```

**容易误解的地方：**

1. 题目要求的是最短连续子串，不是最短子序列。
2. 必须满足目标字符串中每个字符的出现次数，不能只判断字符种类是否出现。
3. `t` 中如果有两个 `a`，窗口中至少也必须有两个 `a`。
4. 窗口一旦满足覆盖条件，就应该尝试移动左边界缩小窗口，而不是立即停止。
5. 大写字母和小写字母是不同字符，例如 `A` 与 `a` 不能混为一谈。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 `s` | 输入 `t` | 期望输出 | 测试目的 |
|---|---|---|---|---|
| B01 | `"ADOBECODEBANC"` | `"ABC"` | `"BANC"` | 官方典型样例 |
| B02 | `"a"` | `"a"` | `"a"` | 最短窗口恰好等于目标 |
| B03 | `"a"` | `"aa"` | `""` | 目标字符数量不足 |
| B04 | `"aa"` | `"aa"` | `"aa"` | 重复字符必须全部覆盖 |
| B05 | `"ab"` | `"b"` | `"b"` | 目标只有一个字符 |
| B06 | `"bba"` | `"ab"` | `"ba"` | 需要保留目标字符的不同位置 |
| B07 | `"aaflslflsldkalskaaa"` | `"aaa"` | `"aaa"` | 多次重复字符 |
| B08 | `"abc"` | `"d"` | `""` | 目标字符不存在 |
| B09 | `"acbbaca"` | `"aba"` | `"baca"` | 目标字符频次与窗口缩小 |
| B10 | `"aA"` | `"Aa"` | `"aA"` | 大小写敏感 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 右指针加入目标字符 | `"ADOBECODEBANC"`, `"ABC"` | 所需字符进入窗口后，缺失数量减少 |
| 右指针加入无关字符 | 同上 | 无关字符不能错误地增加覆盖数量 |
| 重复字符数量不足 | `"a"`, `"aa"` | 只有一个 a 时，窗口仍不满足条件 |
| 窗口第一次满足条件 | `"ADOBECODEBANC"`, `"ABC"` | 开始尝试收缩左边界 |
| 左指针移除必要字符 | `"bba"`, `"ab"` | 移除后窗口重新变成不合法状态 |
| 左指针移除多余字符 | `"aaflslflsldkalskaaa"`, `"aaa"` | 可以删除多余字符而不破坏覆盖条件 |
| 目标字符不存在 | `"abc"`, `"d"` | 遍历结束后返回空字符串 |
| 大小写区分 | `"aA"`, `"Aa"` | `a` 与 `A` 分别统计 |

### 2.3 窗口有效性不变量

定义 `need[c]` 表示目标字符串中字符 `c` 还需要满足的数量。

使用一个变量 `missing` 表示当前窗口仍缺少的目标字符总数：

- 初始时 `missing = t.length()`。
- 右指针加入字符时，如果该字符仍是需要的字符，`missing--`。
- 左指针移除字符时，如果移除后该字符重新成为缺失字符，`missing++`。
- `missing == 0` 表示当前窗口已经覆盖目标字符串的全部字符及其重复次数。

因此，窗口有效的判断不需要每次重新比较全部字符频次，只需要检查 `missing` 是否为 0。

## 三、解法一：枚举左端点 + 扩展右端点（暴力基准）

### 3.1 核心思想

最直接的做法是枚举所有可能的窗口：

1. 固定左端点 `left`。
2. 从 `left` 开始向右扩展。
3. 使用频次数组记录当前窗口中每种字符出现的次数。
4. 当窗口长度足够时，检查窗口是否覆盖 `t`。
5. 对于当前左端点，一旦找到第一个满足条件的右端点，它就是该左端点下最短的合法窗口；记录后即可停止继续扩展。

如果所有左端点都检查一遍，就能找到全局最短覆盖子串。

### 3.2 执行步骤

1. 统计目标字符串 `t` 中每个字符需要出现的次数。
2. 初始化 `bestStart = -1`、`bestLen = +∞`。
3. 枚举每一个左端点 `left`。
4. 为当前左端点创建一个窗口频次数组 `window`。
5. 从 `left` 向右扩展 `right`，并更新窗口频次。
6. 当窗口长度至少为 `t.length()` 时，检查所有字符是否满足 `window[c] >= need[c]`。
7. 如果满足覆盖条件：
   - 更新全局最短窗口。
   - 停止当前左端点的继续扩展。
8. 所有左端点处理完成后，返回最短窗口；如果从未找到合法窗口，则返回空字符串。

### 3.3 手工推演

输入：`s = "bba"`，`t = "ab"`。

目标频次：

```text
a:1
b:1
```

| 左端点 | 扩展窗口 | 当前频次是否覆盖目标 | 处理 |
|---:|---|---|---|
| 0 | `"b"` | 否 | 继续扩展 |
| 0 | `"bb"` | 否 | 继续扩展 |
| 0 | `"bba"` | 是 | 记录长度 3，结束该左端点 |
| 1 | `"b"` | 否 | 继续扩展 |
| 1 | `"ba"` | 是 | 记录长度 2，更新答案 |
| 2 | `"a"` | 否 | 无法覆盖 b |

最终最短覆盖子串为 `"ba"`。

### 3.4 正确性依据

对于固定左端点 `left`，右端点从左向右递增，窗口长度也随之递增。算法在每次扩展后准确维护窗口字符频次，并检查是否满足 `window[c] >= need[c]`。

一旦找到第一个合法右端点，继续扩大右端点只会让当前左端点对应的窗口更长，因此不可能得到更短答案。算法记录这个最短合法窗口，再检查下一个左端点。

所有可能的左端点都被检查，因此全局最短合法窗口一定会被记录；如果没有任何合法窗口，答案保持未找到状态，最终返回空字符串。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <limits.h>
#include <stdlib.h>
#include <string.h>

char* minWindow(char* s, char* t) {
    int m = (int)strlen(s);
    int n = (int)strlen(t);
    int need[128] = {0};

    // 统计目标字符串中每种字符必须出现的次数
    for (int i = 0; i < n; i++) {
        need[(unsigned char)t[i]]++;
    }

    int bestStart = -1;
    int bestLen = INT_MAX;

    // 枚举所有可能的窗口左端点
    for (int left = 0; left < m; left++) {
        int window[128] = {0};

        // 固定左端点，逐步扩展右端点并维护窗口频次
        for (int right = left; right < m; right++) {
            window[(unsigned char)s[right]]++;

            if (right - left + 1 < n) {
                continue;
            }

            // 检查窗口是否覆盖目标字符串的全部字符及重复次数
            int covers = 1;
            for (int c = 0; c < 128; c++) {
                if (window[c] < need[c]) {
                    covers = 0;
                    break;
                }
            }

            if (covers) {
                int length = right - left + 1;

                // 记录当前左端点下找到的最短合法窗口
                if (length < bestLen) {
                    bestLen = length;
                    bestStart = left;
                }

                break;
            }
        }
    }

    // 没有合法窗口时返回一个空字符串
    if (bestStart == -1) {
        char* empty = (char*)malloc(1);
        if (empty != NULL) empty[0] = ''\\0'';
        return empty;
    }

    // 分配结果空间并复制最短覆盖子串
    char* answer = (char*)malloc((size_t)bestLen + 1U);
    if (answer == NULL) return NULL;
    memcpy(answer, s + bestStart, (size_t)bestLen);
    answer[bestLen] = ''\\0'';
    return answer;
}
```

```cpp
#include <climits>
#include <string>
using namespace std;

class Solution {
public:
    string minWindow(string s, string t) {
        int need[128] = {0};
        int m = (int)s.size();
        int n = (int)t.size();

        // 统计目标字符串中每种字符需要出现的次数
        for (char c : t) {
            need[(unsigned char)c]++;
        }

        int bestStart = -1;
        int bestLen = INT_MAX;

        // 枚举每一个可能的窗口左端点
        for (int left = 0; left < m; left++) {
            int window[128] = {0};

            // 右端点逐步扩展，窗口频次随之更新
            for (int right = left; right < m; right++) {
                window[(unsigned char)s[right]]++;

                if (right - left + 1 < n) continue;

                // 检查窗口是否覆盖目标字符的全部数量
                bool covers = true;
                for (int c = 0; c < 128; c++) {
                    if (window[c] < need[c]) {
                        covers = false;
                        break;
                    }
                }

                if (covers) {
                    int length = right - left + 1;

                    // 当前左端点的第一个合法窗口就是它的最短窗口
                    if (length < bestLen) {
                        bestLen = length;
                        bestStart = left;
                    }
                    break;
                }
            }
        }

        // 根据是否找到合法窗口返回结果
        return bestStart == -1 ? "" : s.substr(bestStart, bestLen);
    }
};
```

```java
class Solution {
    public String minWindow(String s, String t) {
        int[] need = new int[128];

        // 统计目标字符串中每种字符需要出现的次数
        for (int i = 0; i < t.length(); i++) {
            need[t.charAt(i)]++;
        }

        int bestStart = -1;
        int bestLen = Integer.MAX_VALUE;

        // 固定每一个左端点，尝试寻找其最短合法窗口
        for (int left = 0; left < s.length(); left++) {
            int[] window = new int[128];

            // 右端点向右扩展，并持续维护窗口字符频次
            for (int right = left; right < s.length(); right++) {
                window[s.charAt(right)]++;

                if (right - left + 1 < t.length()) {
                    continue;
                }

                // 检查所有 ASCII 字符的窗口频次是否覆盖目标频次
                boolean covers = true;
                for (int c = 0; c < 128; c++) {
                    if (window[c] < need[c]) {
                        covers = false;
                        break;
                    }
                }

                if (covers) {
                    int length = right - left + 1;

                    // 更新当前找到的全局最短覆盖窗口
                    if (length < bestLen) {
                        bestLen = length;
                        bestStart = left;
                    }
                    break;
                }
            }
        }

        // 未找到覆盖窗口时返回空字符串
        return bestStart == -1 ? "" : s.substring(bestStart, bestStart + bestLen);
    }
}
```

```python
class Solution:
    def minWindow(self, s: str, t: str) -> str:
        need = [0] * 128

        # 统计目标字符串中每种字符需要出现的次数
        for ch in t:
            need[ord(ch)] += 1

        best_start = -1
        best_len = float("inf")

        # 枚举所有可能的窗口左端点
        for left in range(len(s)):
            window = [0] * 128

            # 固定左端点，逐步扩展右端点
            for right in range(left, len(s)):
                window[ord(s[right])] += 1

                if right - left + 1 < len(t):
                    continue

                # 检查窗口是否包含目标字符串要求的全部字符数量
                covers = True
                for code in range(128):
                    if window[code] < need[code]:
                        covers = False
                        break

                if covers:
                    length = right - left + 1

                    # 记录当前左端点下最短的合法窗口
                    if length < best_len:
                        best_len = length
                        best_start = left
                    break

        # 没有合法窗口时返回空字符串
        if best_start == -1:
            return ""

        return s[best_start:best_start + best_len]
```

```javascript
var minWindow = function(s, t) {
    const need = new Array(128).fill(0);

    // 统计目标字符串中每种字符需要出现的次数
    for (let i = 0; i < t.length; i++) {
        need[t.charCodeAt(i)]++;
    }

    let bestStart = -1;
    let bestLen = Infinity;

    // 枚举所有可能的窗口左端点
    for (let left = 0; left < s.length; left++) {
        const window = new Array(128).fill(0);

        // 固定左端点，逐步扩展右端点
        for (let right = left; right < s.length; right++) {
            window[s.charCodeAt(right)]++;

            if (right - left + 1 < t.length) {
                continue;
            }

            // 比较全部字符频次，判断当前窗口是否覆盖目标
            let covers = true;
            for (let code = 0; code < 128; code++) {
                if (window[code] < need[code]) {
                    covers = false;
                    break;
                }
            }

            if (covers) {
                const length = right - left + 1;

                // 当前左端点首次合法时，窗口长度已经最短
                if (length < bestLen) {
                    bestLen = length;
                    bestStart = left;
                }
                break;
            }
        }
    }

    // 找不到合法窗口时返回空字符串
    return bestStart === -1 ? "" : s.substring(bestStart, bestStart + bestLen);
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(m² * |Σ|)`，其中 `m = s.length`，`|Σ|` 为字符集大小；本题字符集固定为 ASCII 英文字母，因此可视为 `O(m²)`。
- **额外空间复杂度：** `O(|Σ|)`，每个左端点维护一个固定大小的频次数组。
- **优点：** 直接体现“固定左端点、扩展右端点、检查覆盖条件”的搜索过程。
- **局限：** 每个左端点都可能向右扫描大量字符，无法满足 `10^5` 规模下的效率要求。

## 四、解法二：可变长度滑动窗口 + missing（线性时间）

### 4.1 核心思想

暴力方法每次都从头建立窗口，重复扫描了大量重叠区间。

滑动窗口可以复用上一次窗口的信息：

- 右指针 `right` 不断向右扩张，直到窗口覆盖 `t`。
- 一旦窗口合法，就移动左指针 `left`，尽可能缩小窗口。
- 当窗口再次不合法时，继续移动右指针寻找新的合法窗口。

关键是维护 `missing`：

- 初始值为 `t.length()`，表示还缺少多少个目标字符。
- 右指针加入字符 `c` 前，如果 `need[c] > 0`，说明这个字符确实是当前缺少的目标字符，`missing--`。
- 然后执行 `need[c]--`。
- 当 `missing == 0` 时，窗口已经覆盖目标字符串。
- 左指针移除字符 `c` 时，执行 `need[c]++`；如果增加后 `need[c] > 0`，说明窗口缺少了一个目标字符，`missing++`。

这里的 `need` 是一个动态差额数组：

- 正数：当前窗口还缺少该字符的数量。
- 0：当前窗口刚好满足该字符的数量。
- 负数：当前窗口拥有该字符的数量超过目标需求。

### 4.2 执行步骤

1. 创建 `need`，统计目标字符串 `t` 的字符频次。
2. 初始化 `missing = t.length()`、`left = 0`。
3. 使用 `right` 从左向右遍历 `s`。
4. 处理进入窗口的字符：
   - 如果 `need[c] > 0`，说明它能填补一个缺失字符，执行 `missing--`。
   - 执行 `need[c]--`。
5. 当 `missing == 0` 时，当前窗口已经合法：
   - 更新最短窗口答案。
   - 移除最左侧字符。
   - 执行 `need[outgoing]++`。
   - 如果 `need[outgoing] > 0`，执行 `missing++`，结束本轮收缩。
   - 否则继续收缩左边界。
6. 遍历结束后，如果没有记录答案，返回空字符串；否则返回最短窗口。

### 4.3 手工推演

输入：`s = "ADOBECODEBANC"`，`t = "ABC"`。

初始目标需求：

```text
A:1  B:1  C:1
missing = 3
```

右指针不断扩张，直到窗口 `"ADOBEC"` 覆盖了 A、B、C：

```text
窗口 = "ADOBEC"
missing = 0
```

开始移动左指针：

- 移除 `A` 后，`need[A]` 从 0 变成 1，`missing` 变成 1，窗口不再合法。
- 继续向右扩张，直到再次覆盖 A、B、C。
- 后续得到窗口 `"BANC"`，长度为 4。
- 再尝试删除最左侧的 `B`，窗口失去必要字符，停止收缩。

关键窗口变化：

| 阶段 | 窗口 | 是否覆盖目标 | 操作 |
|---|---|---|---|
| 第一次满足 | `"ADOBEC"` | 是 | 记录并开始收缩 |
| 移除 A 后 | `"DOBEC"` | 否 | 继续扩张右边界 |
| 再次满足 | `"DOBECODEBA"` | 是 | 继续收缩并更新答案 |
| 缩小后 | `"BANC"` | 是 | 记录长度 4 |
| 移除 B 后 | `"ANC"` | 否 | 停止收缩 |

最终答案为 `"BANC"`。

### 4.4 正确性依据

`need[c]` 表示当前窗口相对于目标字符串还缺少的字符数量，`missing` 表示所有字符缺失数量之和。

右指针加入字符时，只有当 `need[c] > 0`，该字符才真正填补了一个需求，因此 `missing` 减一；随后 `need[c]--`，无关字符或多余字符会使对应差额变成负数，但不会错误地减少 `missing`。

当 `missing == 0` 时，窗口已经满足目标字符串的所有字符及重复次数。此时移动左指针并更新答案，能够找到当前右端点下最短的合法窗口。

移除左端字符后，如果 `need[c] > 0`，说明该字符已经重新成为缺失字符，窗口不再合法，必须继续扩张右端点。由于两个指针都只向右移动，每个字符最多进入窗口一次、离开窗口一次，因此不会遗漏更短合法窗口，也不会重复扫描。

所有合法窗口都会在某个右端点扩张后被发现，并在失效前尽可能收缩左边界；算法记录其中最短者，因此最终答案正确。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <limits.h>
#include <stdlib.h>
#include <string.h>

char* minWindow(char* s, char* t) {
    int m = (int)strlen(s);
    int n = (int)strlen(t);
    int need[128] = {0};

    // 建立目标字符的需求计数，missing 表示还缺少的字符总数
    for (int i = 0; i < n; i++) {
        need[(unsigned char)t[i]]++;
    }

    int missing = n;
    int left = 0;
    int bestStart = -1;
    int bestLen = INT_MAX;

    for (int right = 0; right < m; right++) {
        unsigned char incoming = (unsigned char)s[right];

        // 只有仍然缺少的目标字符进入窗口时，missing 才减少
        if (need[incoming] > 0) {
            missing--;
        }
        need[incoming]--;

        // 窗口覆盖目标后，尝试持续删除左侧多余字符
        while (missing == 0) {
            int length = right - left + 1;
            if (length < bestLen) {
                bestLen = length;
                bestStart = left;
            }

            unsigned char outgoing = (unsigned char)s[left];
            need[outgoing]++;

            // 移除字符后重新产生需求，当前窗口不再合法
            if (need[outgoing] > 0) {
                missing++;
            }
            left++;
        }
    }

    // 没有合法窗口时返回空字符串
    if (bestStart == -1) {
        char* empty = (char*)malloc(1);
        if (empty != NULL) empty[0] = ''\\0'';
        return empty;
    }

    // 复制最短窗口并添加字符串结束符
    char* answer = (char*)malloc((size_t)bestLen + 1U);
    if (answer == NULL) return NULL;
    memcpy(answer, s + bestStart, (size_t)bestLen);
    answer[bestLen] = ''\\0'';
    return answer;
}
```

```cpp
#include <climits>
#include <string>
using namespace std;

class Solution {
public:
    string minWindow(string s, string t) {
        int need[128] = {0};

        // 统计目标字符的需求，并初始化缺失字符总数
        for (char c : t) {
            need[(unsigned char)c]++;
        }

        int missing = (int)t.size();
        int left = 0;
        int bestStart = -1;
        int bestLen = INT_MAX;

        for (int right = 0; right < (int)s.size(); right++) {
            unsigned char incoming = (unsigned char)s[right];

            // 当前字符填补了一个尚未满足的目标需求
            if (need[incoming] > 0) {
                missing--;
            }
            need[incoming]--;

            // 窗口合法时，记录答案并尽可能缩小左边界
            while (missing == 0) {
                int length = right - left + 1;
                if (length < bestLen) {
                    bestLen = length;
                    bestStart = left;
                }

                unsigned char outgoing = (unsigned char)s[left];
                need[outgoing]++;

                // 左侧必要字符被移除后，窗口重新变得不合法
                if (need[outgoing] > 0) {
                    missing++;
                }
                left++;
            }
        }

        // 根据是否找到合法窗口返回子串
        return bestStart == -1 ? "" : s.substr(bestStart, bestLen);
    }
};
```

```java
class Solution {
    public String minWindow(String s, String t) {
        int[] need = new int[128];

        // 统计目标字符串每种字符的需求数量
        for (int i = 0; i < t.length(); i++) {
            need[t.charAt(i)]++;
        }

        int missing = t.length();
        int left = 0;
        int bestStart = -1;
        int bestLen = Integer.MAX_VALUE;

        for (int right = 0; right < s.length(); right++) {
            char incoming = s.charAt(right);

            // 当前字符能够填补目标需求时，缺失数量减一
            if (need[incoming] > 0) {
                missing--;
            }
            need[incoming]--;

            // 窗口合法后，尝试删除左侧多余字符
            while (missing == 0) {
                int length = right - left + 1;
                if (length < bestLen) {
                    bestLen = length;
                    bestStart = left;
                }

                char outgoing = s.charAt(left);
                need[outgoing]++;

                // 移除后重新缺少目标字符，停止本轮收缩
                if (need[outgoing] > 0) {
                    missing++;
                }
                left++;
            }
        }

        // 未找到覆盖窗口时返回空字符串
        return bestStart == -1 ? "" : s.substring(bestStart, bestStart + bestLen);
    }
}
```

```python
class Solution:
    def minWindow(self, s: str, t: str) -> str:
        need = [0] * 128

        # 统计目标字符串中每种字符的需求数量
        for ch in t:
            need[ord(ch)] += 1

        missing = len(t)
        left = 0
        best_start = -1
        best_len = float("inf")

        for right, incoming in enumerate(s):
            code = ord(incoming)

            # 当前字符填补了一个尚未满足的目标字符需求
            if need[code] > 0:
                missing -= 1
            need[code] -= 1

            # 窗口合法时，更新答案并尝试收缩左边界
            while missing == 0:
                length = right - left + 1
                if length < best_len:
                    best_len = length
                    best_start = left

                outgoing = ord(s[left])
                need[outgoing] += 1

                # 移除必要字符后，窗口重新产生缺失需求
                if need[outgoing] > 0:
                    missing += 1
                left += 1

        # 没有合法窗口时返回空字符串
        if best_start == -1:
            return ""

        return s[best_start:best_start + best_len]
```

```javascript
var minWindow = function(s, t) {
    const need = new Array(128).fill(0);

    // 统计目标字符串每种字符需要出现的次数
    for (let i = 0; i < t.length; i++) {
        need[t.charCodeAt(i)]++;
    }

    let missing = t.length;
    let left = 0;
    let bestStart = -1;
    let bestLen = Infinity;

    for (let right = 0; right < s.length; right++) {
        const incoming = s.charCodeAt(right);

        // 当前字符填补了一个尚未满足的目标字符需求
        if (need[incoming] > 0) {
            missing--;
        }
        need[incoming]--;

        // 窗口合法时，记录答案并尽可能缩小左边界
        while (missing === 0) {
            const length = right - left + 1;
            if (length < bestLen) {
                bestLen = length;
                bestStart = left;
            }

            const outgoing = s.charCodeAt(left);
            need[outgoing]++;

            // 移除必要字符后，窗口重新变得不合法
            if (need[outgoing] > 0) {
                missing++;
            }
            left++;
        }
    }

    // 未找到覆盖窗口时返回空字符串
    return bestStart === -1 ? "" : s.substring(bestStart, bestStart + bestLen);
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(m+n)`。统计目标字符串需要 `O(n)`；左右指针都只向右移动，字符串 `s` 中每个字符最多进入和离开窗口各一次。
- **额外空间复杂度：** `O(|Σ|)`。使用固定大小的字符需求数组；本题英文字母范围固定，因此为 `O(1)`。
- **优点：** 不重复扫描窗口，能够在线性时间内找到最短覆盖子串。
- **注意：** 本实现利用题目“英文字母”的约束使用长度为 128 的 ASCII 数组；若扩展到任意 Unicode 字符，需要更换字符映射方式。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 枚举左端点 + 扩展右端点 | 每个起点都寻找第一个合法窗口 | `O(m² * |Σ|)` | `O(|Σ|)` | 思路直观，适合建立覆盖条件 | 重复扫描严重，不能通过大规模数据 |
| 滑动窗口 + missing | 扩张右边界满足覆盖，再收缩左边界 | `O(m+n)` | `O(|Σ|)` | 线性时间，频次维护只需局部更新 | 必须准确维护缺失字符数量 |

**推荐选择：** 先理解暴力方法如何判断“覆盖”，再掌握 `missing` 的含义。重点理解为什么右指针加入字符时只在 `need[c] > 0` 时减少缺失量，以及左指针移除字符后为什么要检查 `need[c] > 0`。

**题型识别信号：**

> 在一个字符串中寻找最短连续窗口，并且窗口必须包含目标字符串的全部字符及其重复次数——考虑可变长度滑动窗口 + 字符频次统计。

这道题真正训练的是：**让窗口在“合法”和“尽可能短”之间切换，通过两个单向指针在线性时间内找到最优区间。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-53', 'LeetCode 53｜最大子数组和：从暴力枚举到 Kadane 动态规划', '从枚举连续子数组的暴力方案出发，定义“以当前位置结尾的最大子数组和”作为动态规划状态，推导 `dp[i] = max(nums[i], dp[i-1] + nums[i])`，再将 DP 数组压缩为常数空间的 Kadane 算法。重点解释全负数边界、局部状态与全局答案的区别。', '## 一、题目描述

**题目：** 最大子数组和（Maximum Subarray）

**题目来源：** [LeetCode 53. 最大子数组和](https://leetcode.cn/problems/maximum-subarray/)  
**题目难度：** 中等  
**所属专题：** 数组 / 动态规划 / 贪心思想

给你一个整数数组 `nums`，请你找出一个具有最大和的连续子数组（子数组最少包含一个元素），返回其最大和。

**输入：**

- `nums`：整数数组。
- `1 <= nums.length <= 10^5`。
- `-10^4 <= nums[i] <= 10^4`。

**输出：** 返回所有非空连续子数组中，元素和的最大值。

**示例：**

```text
输入：nums = [-2,1,-3,4,-1,2,1,-5,4]
输出：6
解释：连续子数组 [4,-1,2,1] 的和最大，为 6。
```

```text
输入：nums = [1]
输出：1
```

```text
输入：nums = [5,4,-1,7,8]
输出：23
解释：整个数组的和最大。
```

**容易误解的地方：**

1. 子数组必须连续，不能跳过元素。
2. 子数组至少包含一个元素，不能把空子数组当成答案。
3. 数组允许全部为负数，因此答案可能是负数。
4. 不能把当前和小于 0 时直接返回 0；正确做法是决定是否从当前位置重新开始一段子数组。
5. 题目只要求最大和，不要求返回子数组本身；如果需要返回区间，还要额外记录起点和终点。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 `nums` | 期望输出 | 测试目的 |
|---|---|---:|---|
| B01 | `[-2,1,-3,4,-1,2,1,-5,4]` | `6` | 官方典型样例 |
| B02 | `[1]` | `1` | 单元素 |
| B03 | `[5,4,-1,7,8]` | `23` | 整个数组都是最优子数组 |
| B04 | `[-1,-2,-3,-4]` | `-1` | 全负数，验证非空子数组 |
| B05 | `[0]` | `0` | 单个零 |
| B06 | `[0,0,0]` | `0` | 多个零 |
| B07 | `[-2,1]` | `1` | 最优子数组位于末尾 |
| B08 | `[1,-2,3,4]` | `7` | 最优子数组从中间开始 |
| B09 | `[8,-19,5,-4,20]` | `21` | 负数导致重新开始 |
| B10 | `[-2,-1]` | `-1` | 全负数中的较大单元素 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 继续延长当前子数组 | `[4,-1,2,1]` | 当前和为正，后续元素加入后可能继续增大 |
| 舍弃负的历史贡献 | `[-2,1]` | `-2 + 1` 不如从 `1` 重新开始 |
| 所有元素均为负 | `[-1,-2,-3]` | 最大值必须初始化为第一个元素，不能初始化为 0 |
| 最优子数组从中间开始 | `[-2,1,-3,4]` | 允许在中间位置重新开始 |
| 最优子数组延伸到末尾 | `[-2,1,5]` | 最优状态可能一直延伸到最后一个元素 |
| 最优子数组覆盖全数组 | `[5,4,-1,7,8]` | 当前状态持续累加即可 |

### 2.3 动态规划状态

定义：

\\[
dp[i] = \\text{以 nums[i] 结尾的非空连续子数组的最大和}
\\]

对于位置 `i`，以它结尾的最优子数组只有两种可能：

1. 从 `nums[i]` 重新开始。
2. 接在以 `nums[i-1]` 结尾的最优子数组后面。

因此：

\\[
dp[i] = \\max(nums[i], dp[i-1] + nums[i])
\\]

最终答案不是一定等于 `dp[n-1]`，而是：

\\[
answer = \\max_{0 \\le i < n} dp[i]
\\]

## 三、解法一：枚举左端点 + 累加右端点（暴力基准）

### 3.1 核心思想

最直接的思路是枚举所有连续子数组，并计算它们的元素和：

- 固定左端点 `left`。
- 将右端点 `right` 从 `left` 向右扩展。
- 使用变量 `sum` 累加新加入的元素。
- 每得到一个非空子数组，就用它的和更新全局最大值。

这里采用增量累加，而不是每次重新计算整个区间的和。这样将三层循环的 `O(n³)` 降为两层循环的 `O(n²)`。

### 3.2 执行步骤

1. 初始化 `answer = nums[0]`，保证全负数时答案仍然正确。
2. 枚举每一个可能的左端点 `left`。
3. 对每个左端点，将当前区间和 `sum` 重置为 0。
4. 枚举右端点 `right`，每次执行 `sum += nums[right]`。
5. 用 `sum` 更新全局最大值。
6. 所有左右端点组合处理完毕后返回答案。

### 3.3 手工推演

输入：`nums = [-2,1,-3,4,-1,2,1,-5,4]`。

固定左端点为 3：

| right | 新加入元素 | 当前子数组 | 当前和 | 全局最大值 |
|---:|---:|---|---:|---:|
| 3 | 4 | `[4]` | 4 | 4 |
| 4 | -1 | `[4,-1]` | 3 | 4 |
| 5 | 2 | `[4,-1,2]` | 5 | 5 |
| 6 | 1 | `[4,-1,2,1]` | 6 | 6 |
| 7 | -5 | `[4,-1,2,1,-5]` | 1 | 6 |
| 8 | 4 | `[4,-1,2,1,-5,4]` | 5 | 6 |

最终最大子数组和为 6。

### 3.4 正确性依据

任意一个非空连续子数组都唯一对应一组端点 `(left, right)`，其中 `0 <= left <= right < n`。

算法枚举了全部合法端点组合。对于固定左端点，`sum` 从 0 开始，每次只累加新加入的元素，因此始终准确等于当前区间的元素和。

每个非空子数组的和都会参与全局最大值比较，且 `answer` 初始化为数组中的真实元素，因而不会错误地把空子数组计入答案。最终得到的就是所有非空连续子数组中的最大和。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
int maxSubArray(int* nums, int numsSize) {
    int answer = nums[0];

    // 枚举每一个可能的子数组左端点
    for (int left = 0; left < numsSize; left++) {
        int sum = 0;

        // 固定左端点，逐步扩展右端点并累加区间和
        for (int right = left; right < numsSize; right++) {
            sum += nums[right];

            // 每个非空区间都参与全局最大值比较
            if (sum > answer) {
                answer = sum;
            }
        }
    }

    return answer;
}
```

```cpp
#include <algorithm>
#include <vector>
using namespace std;

class Solution {
public:
    int maxSubArray(vector<int>& nums) {
        int answer = nums[0];

        // 枚举所有可能的子数组左端点
        for (int left = 0; left < (int)nums.size(); left++) {
            int sum = 0;

            // 右端点逐步扩展，只累加本轮新加入的元素
            for (int right = left; right < (int)nums.size(); right++) {
                sum += nums[right];

                // 将当前非空子数组的和与全局答案比较
                answer = max(answer, sum);
            }
        }

        return answer;
    }
};
```

```java
class Solution {
    public int maxSubArray(int[] nums) {
        int answer = nums[0];

        // 枚举每一个可能的子数组起点
        for (int left = 0; left < nums.length; left++) {
            int sum = 0;

            // 固定左端点，向右扩展并增量计算区间和
            for (int right = left; right < nums.length; right++) {
                sum += nums[right];

                // 当前区间非空，使用它的和更新全局最大值
                answer = Math.max(answer, sum);
            }
        }

        return answer;
    }
}
```

```python
from typing import List

class Solution:
    def maxSubArray(self, nums: List[int]) -> int:
        answer = nums[0]

        # 枚举每一个可能的连续子数组左端点
        for left in range(len(nums)):
            current_sum = 0

            # 右端点逐步向右扩展，避免重复计算区间和
            for right in range(left, len(nums)):
                current_sum += nums[right]

                # 每个非空连续子数组都参与最大值比较
                answer = max(answer, current_sum)

        return answer
```

```javascript
var maxSubArray = function(nums) {
    let answer = nums[0];

    // 枚举所有可能的子数组左端点
    for (let left = 0; left < nums.length; left++) {
        let sum = 0;

        // 固定左端点，逐步扩展右端点并累计当前区间和
        for (let right = left; right < nums.length; right++) {
            sum += nums[right];

            // 使用当前非空区间和更新全局最大值
            answer = Math.max(answer, sum);
        }
    }

    return answer;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(n²)`。共有 `n` 个左端点，每个左端点最多扩展 `n` 次。
- **额外空间复杂度：** `O(1)`。只使用左右端点、当前区间和及答案变量。
- **优点：** 能够直接建立“所有连续子数组中取最大值”的问题模型。
- **局限：** 每个左端点都会重新扫描后续元素，数据规模达到 `10^5` 时无法通过。

## 四、解法二：动态规划 + Kadane 算法（线性扫描）

### 4.1 核心思想

暴力方法反复枚举左端点。我们换一个角度：

> 当遍历到 `nums[i]` 时，如果要求子数组必须以 `nums[i]` 结尾，最优的前一段状态是什么？

定义 `dp[i]` 为“以 `nums[i]` 结尾的最大子数组和”。

对于当前元素 `nums[i]`，只有两个选择：

- **重新开始：** 当前子数组只有 `nums[i]`。
- **继续延长：** 把 `nums[i]` 接在前一个位置的最优子数组后面。

因此：

\\[
dp[i] = \\max(nums[i], dp[i-1] + nums[i])
\\]

每个位置只依赖前一个位置，所以不需要保存完整 `dp` 数组。用 `current` 保存上一轮的最优状态即可。

### 4.2 执行步骤

1. 将 `current` 和 `answer` 都初始化为 `nums[0]`。
2. 从下标 1 开始遍历数组。
3. 对于当前元素 `nums[i]`：
   - 比较单独从当前元素开始的和 `nums[i]`；
   - 比较延长之前子数组得到的和 `current + nums[i]`；
   - 取两者较大值更新 `current`。
4. 使用 `current` 更新全局答案 `answer`。
5. 遍历结束后返回 `answer`。

### 4.3 手工推演

输入：`nums = [-2,1,-3,4,-1,2,1,-5,4]`。

状态定义：`current` 表示“必须以当前位置结尾”的最大子数组和。

| i | nums[i] | 重新开始 | 延长上一状态 | current | answer |
|---:|---:|---:|---:|---:|---:|
| 0 | -2 | -2 | — | -2 | -2 |
| 1 | 1 | 1 | -1 | 1 | 1 |
| 2 | -3 | -3 | -2 | -2 | 1 |
| 3 | 4 | 4 | 2 | 4 | 4 |
| 4 | -1 | -1 | 3 | 3 | 4 |
| 5 | 2 | 2 | 5 | 5 | 5 |
| 6 | 1 | 1 | 6 | 6 | 6 |
| 7 | -5 | -5 | 1 | 1 | 6 |
| 8 | 4 | 4 | 5 | 5 | 6 |

最终答案为 6，对应子数组 `[4,-1,2,1]`。

### 4.4 正确性依据

对于任意位置 `i`，一个以 `nums[i]` 结尾的非空连续子数组只有两类：

1. 只包含 `nums[i]`。
2. 由一个以 `nums[i-1]` 结尾的连续子数组，再接上 `nums[i]`。

第二类中，若前一段不是以 `nums[i-1]` 结尾的最大子数组和，那么替换为更大的前一段不会使当前结果变差。因此，只需比较 `nums[i]` 与 `dp[i-1] + nums[i]`，就能得到以 `i` 结尾的最优状态。

所有非空连续子数组都有唯一的右端点，因此全局最优答案就是所有 `dp[i]` 的最大值。算法逐个计算这些状态并维护最大值，故结果正确。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
int maxSubArray(int* nums, int numsSize) {
    // 当前状态表示必须以当前位置结尾的最大子数组和
    int current = nums[0];
    int answer = nums[0];

    for (int i = 1; i < numsSize; i++) {
        // 比较从当前元素重新开始与延长上一段子数组
        int extend = current + nums[i];
        current = extend > nums[i] ? extend : nums[i];

        // 全局答案不要求必须以当前位置结尾
        if (current > answer) {
            answer = current;
        }
    }

    return answer;
}
```

```cpp
#include <algorithm>
#include <vector>
using namespace std;

class Solution {
public:
    int maxSubArray(vector<int>& nums) {
        // current 表示以当前位置结尾的最优子数组和
        int current = nums[0];
        int answer = nums[0];

        for (int i = 1; i < (int)nums.size(); i++) {
            // 当前元素可以单独开始，也可以接在上一段后面
            current = max(nums[i], current + nums[i]);

            // 记录所有右端点对应状态中的最大值
            answer = max(answer, current);
        }

        return answer;
    }
};
```

```java
class Solution {
    public int maxSubArray(int[] nums) {
        // current 表示必须以当前下标结尾的最大子数组和
        int current = nums[0];
        int answer = nums[0];

        for (int i = 1; i < nums.length; i++) {
            // 当前元素单独开始，或延长上一位置的最优子数组
            current = Math.max(nums[i], current + nums[i]);

            // 全局答案是所有右端点状态中的最大值
            answer = Math.max(answer, current);
        }

        return answer;
    }
}
```

```python
from typing import List

class Solution:
    def maxSubArray(self, nums: List[int]) -> int:
        # current 表示以当前元素结尾的最大子数组和
        current = nums[0]
        answer = nums[0]

        for i in range(1, len(nums)):
            # 比较从当前元素重新开始与延长之前的子数组
            current = max(nums[i], current + nums[i])

            # 更新所有非空连续子数组中的全局最大值
            answer = max(answer, current)

        return answer
```

```javascript
var maxSubArray = function(nums) {
    // current 表示必须以当前下标结尾的最大子数组和
    let current = nums[0];
    let answer = nums[0];

    for (let i = 1; i < nums.length; i++) {
        // 比较单独从当前元素开始与延长上一段子数组
        current = Math.max(nums[i], current + nums[i]);

        // 全局答案允许以任意位置作为右端点
        answer = Math.max(answer, current);
    }

    return answer;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n)`。只遍历数组一次，每个位置执行常数次比较和加法。
- **额外空间复杂度：** `O(1)`。只保存 `current` 和 `answer`，没有建立完整 DP 数组。
- **优点：** 将枚举所有区间转化为维护局部最优状态，线性时间即可完成。
- **注意：** `current` 与 `answer` 含义不同。`current` 必须以当前位置结尾；`answer` 可以以任意位置结尾。两者都初始化为 `nums[0]`，才能正确处理全负数数组。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 枚举左端点 + 累加右端点 | 枚举所有非空连续子数组 | `O(n²)` | `O(1)` | 直观，适合作为基准 | 大规模输入会超时 |
| 动态规划 / Kadane | 维护以当前位置结尾的最大子数组和 | `O(n)` | `O(1)` | 一次遍历，状态清晰 | 需要准确区分局部状态与全局答案 |

**推荐选择：** 先理解暴力枚举中的“固定左端点、不断扩展右端点”，再思考：如果只关心以当前位置结尾的最优子数组，之前的所有左端点信息是否都需要保存？这就自然导出了 Kadane 状态转移。

**题型识别信号：**

> 连续子数组 + 最大和 / 最优和，且允许负数——优先考虑最大子数组和动态规划；核心状态是“以当前位置结尾的最优结果”。

这道题真正训练的是：**用一个局部最优状态压缩历史信息，只保留对后续决策有用的部分。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-56', 'LeetCode 56｜合并区间：排序 + 线性扫描 + 原地写指针', '通过区间起点排序建立可判断的扫描顺序，再维护当前已合并区间的右边界，在线性遍历中完成重叠区间合并。进一步介绍原地写指针压缩，解释端点相接、包含关系、比较器安全和输入修改约束。', '## 一、题目描述

**题目：** 合并区间（Merge Intervals）

**题目来源：** [LeetCode 56. 合并区间](https://leetcode.cn/problems/merge-intervals/)  
**题目难度：** 中等  
**所属专题：** 数组排序 / 区间问题 / 贪心扫描

以数组 `intervals` 表示若干个区间的集合，其中单个区间为 `intervals[i] = [start_i, end_i]`。请你合并所有重叠的区间，并返回一个不重叠的区间数组，该数组需恰好覆盖输入中的所有区间。

**输入：**

- `intervals`：二维整数数组，每个区间由起点和终点组成。
- `1 <= intervals.length <= 10^4`。
- `intervals[i].length == 2`。
- `0 <= start_i <= end_i <= 10^4`。

**输出：** 返回合并后的区间集合。结果中任意两个区间都不重叠，且覆盖范围与原始区间集合完全相同。

**示例：**

```text
输入：intervals = [[1,3],[2,6],[8,10],[15,18]]
输出：[[1,6],[8,10],[15,18]]
解释：[1,3] 与 [2,6] 重叠，合并为 [1,6]。
```

```text
输入：intervals = [[1,4],[4,5]]
输出：[[1,5]]
解释：两个区间的端点相接，按照本题定义应合并。
```

```text
输入：intervals = [[4,7],[1,4]]
输出：[[1,7]]
```

**容易误解的地方：**

1. 输入区间不保证按照起点排序。
2. `[1,4]` 和 `[4,5]` 也要合并，因为端点相接。
3. 两个区间是否重叠，排序后只需要比较下一个区间的起点与当前合并区间的终点。
4. 合并时，新终点应该取两个终点的较大值，而不是简单覆盖。
5. 题目要求返回覆盖范围完全一致的区间集合，不能丢失任何原始区间的覆盖部分。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 `intervals` | 期望输出 | 测试目的 |
|---|---|---|---|
| B01 | `[[1,3],[2,6],[8,10],[15,18]]` | `[[1,6],[8,10],[15,18]]` | 官方典型样例 |
| B02 | `[[1,4],[4,5]]` | `[[1,5]]` | 端点相接也合并 |
| B03 | `[[4,7],[1,4]]` | `[[1,7]]` | 输入未排序 |
| B04 | `[[1,2]]` | `[[1,2]]` | 单区间 |
| B05 | `[[1,10],[2,3],[4,5],[6,7]]` | `[[1,10]]` | 一个大区间覆盖多个小区间 |
| B06 | `[[1,2],[3,4],[5,6]]` | `[[1,2],[3,4],[5,6]]` | 完全不重叠 |
| B07 | `[[1,4],[2,3],[3,8]]` | `[[1,8]]` | 多次连续合并 |
| B08 | `[[1,4],[0,0],[5,6]]` | `[[0,0],[1,4],[5,6]]` | 零长度区间与端点相接 |
| B09 | `[[2,2],[2,2]]` | `[[2,2]]` | 相同区间 |
| B10 | `[[1,4],[0,1]]` | `[[0,4]]` | 起点相接 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 输入需要排序 | `[[4,7],[1,4]]` | 排序后才能从左到右判断重叠 |
| 下一个区间与当前区间重叠 | `[[1,3],[2,6]]` | 更新当前终点为 `max(3,6)` |
| 下一个区间完全被当前区间包含 | `[[1,10],[2,3]]` | 当前终点保持 10 |
| 下一个区间与当前区间分离 | `[[1,2],[4,5]]` | 输出当前区间，开始新区间 |
| 端点相接 | `[[1,4],[4,5]]` | 因为 `4 <= 4`，必须合并 |
| 连续多个区间重叠 | `[[1,3],[2,4],[3,8]]` | 合并结果应持续扩展到 8 |
| 多个相同起点 | `[[1,3],[1,5]]` | 排序后合并为 `[1,5]` |

### 2.3 区间合并判断

先按照区间起点升序排序。设当前已经合并的区间为：

\\[
[currentStart, currentEnd]
\\]

下一个区间为：

\\[
[nextStart, nextEnd]
\\]

只有一种情况需要新建区间：

\\[
nextStart > currentEnd
\\]

否则二者重叠或端点相接，应当合并：

\\[
currentEnd = \\max(currentEnd, nextEnd)
\\]

## 三、解法一：排序 + 新建结果数组（标准扫描）

### 3.1 核心思想

输入区间可能是乱序的。如果直接比较相邻输入区间，就无法保证一次扫描能够完成合并。

因此先按区间起点从小到大排序。排序后，区间的左端点具有单调性，后续只需维护当前已经合并的最后一个区间：

- 如果新区间起点大于当前区间终点，说明两者分离，将新区域加入结果。
- 否则说明两者重叠或端点相接，扩展当前区间终点。

这个过程只需要从左向右扫描一次。

### 3.2 执行步骤

1. 按每个区间的起点升序排序。
2. 创建结果集合 `merged`。
3. 遍历排序后的每个区间 `[start, end]`。
4. 如果结果集合为空，或者 `start > merged.last.end`：
   - 当前区间与上一个合并区间不重叠；
   - 将当前区间加入结果。
5. 否则：
   - 当前区间与最后一个结果区间重叠或端点相接；
   - 将最后一个结果区间的终点更新为两者终点的最大值。
6. 遍历结束后返回结果集合。

### 3.3 手工推演

输入：`intervals = [[1,3],[2,6],[8,10],[15,18]]`。

排序后仍为：

```text
[1,3]  [2,6]  [8,10]  [15,18]
```

| 当前区间 | 结果集合最后一个区间 | 判断 | 操作 |
|---|---|---|---|
| `[1,3]` | 空 | 结果为空 | 加入 `[1,3]` |
| `[2,6]` | `[1,3]` | `2 <= 3` | 合并为 `[1,6]` |
| `[8,10]` | `[1,6]` | `8 > 6` | 新增 `[8,10]` |
| `[15,18]` | `[8,10]` | `15 > 10` | 新增 `[15,18]` |

最终结果：

```text
[[1,6],[8,10],[15,18]]
```

### 3.4 正确性依据

排序后，所有区间的起点非递减。扫描到某个区间时，结果集合中最后一个区间是此前所有已处理区间中最靠右的合并区间。

如果当前区间起点大于最后一个合并区间的终点，那么由于后续区间起点只会更大，当前区间与此前所有结果区间都不可能重叠，因此必须新建一个结果区间。

如果当前区间起点不大于最后一个合并区间的终点，那么二者重叠或端点相接，合并后的覆盖范围起点不变，终点取两者终点的最大值即可。

每次扫描都保持结果区间按起点排序、彼此不重叠，并且覆盖所有已经处理的输入区间。遍历结束后，所有输入区间都被恰好纳入某个合并结果，算法正确。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

static int compareIntervals(const void* a, const void* b) {
    const int* left = *(const int* const*)a;
    const int* right = *(const int* const*)b;

    // 使用关系比较而不是直接相减，避免比较器整数溢出
    if (left[0] < right[0]) return -1;
    if (left[0] > right[0]) return 1;
    if (left[1] < right[1]) return -1;
    if (left[1] > right[1]) return 1;
    return 0;
}

int** merge(int** intervals, int intervalsSize, int* intervalsColSize,
            int* returnSize, int** returnColumnSizes) {
    (void)intervalsColSize;

    *returnSize = 0;
    *returnColumnSizes = NULL;

    if (intervalsSize == 0) {
        return NULL;
    }

    // 先按起点升序排序，使区间可以从左向右合并
    qsort(intervals, intervalsSize, sizeof(int*), compareIntervals);

    int** answer = (int**)malloc(sizeof(int*) * intervalsSize);
    int* columnSizes = (int*)malloc(sizeof(int) * intervalsSize);
    if (answer == NULL || columnSizes == NULL) {
        free(answer);
        free(columnSizes);
        return NULL;
    }

    int size = 0;

    for (int i = 0; i < intervalsSize; i++) {
        int start = intervals[i][0];
        int end = intervals[i][1];

        // 当前区间与最后一个结果区间分离时，创建新的结果区间
        if (size == 0 || start > answer[size - 1][1]) {
            answer[size] = (int*)malloc(sizeof(int) * 2);
            if (answer[size] == NULL) {
                for (int j = 0; j < size; j++) free(answer[j]);
                free(answer);
                free(columnSizes);
                return NULL;
            }
            answer[size][0] = start;
            answer[size][1] = end;
            columnSizes[size] = 2;
            size++;
        } else {
            // 重叠或端点相接时，只需要扩展最后一个区间的右边界
            if (end > answer[size - 1][1]) {
                answer[size - 1][1] = end;
            }
        }
    }

    *returnSize = size;
    *returnColumnSizes = columnSizes;
    return answer;
}
```

```cpp
#include <algorithm>
#include <vector>
using namespace std;

class Solution {
public:
    vector<vector<int>> merge(vector<vector<int>>& intervals) {
        // 按区间起点升序排序，便于线性扫描
        sort(intervals.begin(), intervals.end(),
             [](const vector<int>& a, const vector<int>& b) {
                 return a[0] < b[0];
             });

        vector<vector<int>> merged;

        for (const auto& interval : intervals) {
            // 当前区间与结果末尾分离时，直接加入一个新区间
            if (merged.empty() || interval[0] > merged.back()[1]) {
                merged.push_back(interval);
            } else {
                // 重叠或端点相接时，更新最后一个区间的终点
                merged.back()[1] = max(merged.back()[1], interval[1]);
            }
        }

        return merged;
    }
};
```

```java
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

class Solution {
    public int[][] merge(int[][] intervals) {
        // 按照区间起点升序排序，保证后续可以从左到右扫描
        Arrays.sort(intervals, (a, b) -> Integer.compare(a[0], b[0]));

        List<int[]> merged = new ArrayList<>();

        for (int[] interval : intervals) {
            // 当前区间与结果中最后一个区间分离时，创建新区间
            if (merged.isEmpty() || interval[0] > merged.get(merged.size() - 1)[1]) {
                merged.add(new int[]{interval[0], interval[1]});
            } else {
                // 两个区间重叠或端点相接时，扩展最后一个区间的终点
                int[] last = merged.get(merged.size() - 1);
                last[1] = Math.max(last[1], interval[1]);
            }
        }

        return merged.toArray(new int[merged.size()][]);
    }
}
```

```python
from typing import List

class Solution:
    def merge(self, intervals: List[List[int]]) -> List[List[int]]:
        # 按照区间起点升序排序
        intervals.sort(key=lambda interval: interval[0])
        merged = []

        for start, end in intervals:
            # 当前区间与结果末尾分离时，加入一个新的合并区间
            if not merged or start > merged[-1][1]:
                merged.append([start, end])
            else:
                # 重叠或端点相接时，保留更大的右边界
                merged[-1][1] = max(merged[-1][1], end)

        return merged
```

```javascript
var merge = function(intervals) {
    // 按照区间起点升序排序，建立从左到右的扫描顺序
    intervals.sort((a, b) => a[0] - b[0]);

    const merged = [];

    for (const interval of intervals) {
        const start = interval[0];
        const end = interval[1];

        // 当前区间与最后一个结果区间分离时，创建新区间
        if (merged.length === 0 || start > merged[merged.length - 1][1]) {
            merged.push([start, end]);
        } else {
            // 区间重叠或端点相接时，更新最后一个区间的右边界
            const last = merged[merged.length - 1];
            last[1] = Math.max(last[1], end);
        }
    }

    return merged;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(n log n)`。排序需要 `O(n log n)`，排序后的扫描只需要 `O(n)`。
- **额外空间复杂度：** `O(n)`。结果集合最多保存 `n` 个区间；排序本身还可能使用与实现有关的辅助空间。
- **优点：** 思路清晰，输出结果独立于输入，适合常规业务代码。
- **注意：** 端点相接时必须合并，所以分离条件是 `start > lastEnd`，而不是 `start >= lastEnd`。

## 四、解法二：排序 + 原地写指针压缩

### 4.1 核心思想

解法一在排序后使用一个新的结果集合保存合并区间。

如果希望减少额外的结果存储，可以直接利用原数组：

- 排序后，使用 `write` 表示下一个合并结果应该写入的位置。
- 遍历下标 `i`，读取当前区间。
- 如果它与上一个结果区间分离，就把它写入 `intervals[write]`，再让 `write++`。
- 如果它与上一个结果区间重叠，就直接更新 `intervals[write-1][1]`。

因为 `write` 不会大于当前遍历下标 `i`，写入位置只会位于已经处理过的位置或当前位置，不会覆盖尚未读取的区间。

### 4.2 执行步骤

1. 按区间起点升序排序。
2. 初始化写指针 `write = 0`。
3. 从左到右遍历每个区间。
4. 如果 `write == 0`，或者当前区间起点大于 `intervals[write-1]` 的终点：
   - 将当前区间写入 `intervals[write]`；
   - `write++`。
5. 否则：
   - 当前区间与上一个结果区间重叠或端点相接；
   - 更新 `intervals[write-1][1]` 为两者终点的较大值。
6. 最后只保留前 `write` 个区间作为结果。

### 4.3 手工推演

输入：`[[1,3],[2,6],[8,10],[15,18]]`。

排序后：

```text
下标：  0       1        2         3
区间： [1,3]   [2,6]    [8,10]    [15,18]
```

| i | 当前区间 | write（处理前） | 操作 | 写入后的有效结果 |
|---:|---|---:|---|---|
| 0 | `[1,3]` | 0 | 写入 `intervals[0]`，write++ | `[[1,3]]` |
| 1 | `[2,6]` | 1 | 与末尾重叠，终点更新为 6 | `[[1,6]]` |
| 2 | `[8,10]` | 1 | 与末尾分离，写入位置 1 | `[[1,6],[8,10]]` |
| 3 | `[15,18]` | 2 | 与末尾分离，写入位置 2 | `[[1,6],[8,10],[15,18]]` |

最终有效结果位于数组的前 3 个位置。

### 4.4 正确性依据

排序后，写指针之前的有效区间始终按起点递增、彼此不重叠，并且完整覆盖已经处理的所有输入区间。

处理当前区间时：

- 若它与最后一个有效区间分离，则根据起点排序，当前区间不可能与更早的有效区间重叠，因此写入一个新结果是正确的。
- 若它与最后一个有效区间重叠或端点相接，则只需扩大最后一个区间的终点，合并后的覆盖范围仍然恰好等于两者覆盖范围的并集。

由于 `write <= i`，写入操作不会破坏尚未处理的输入区间。遍历完成后，前 `write` 个位置恰好保存全部合并结果，因此算法正确。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

static int compareIntervals(const void* a, const void* b) {
    const int* left = *(const int* const*)a;
    const int* right = *(const int* const*)b;

    // 先比较起点，再比较终点，避免通过相减实现比较
    if (left[0] < right[0]) return -1;
    if (left[0] > right[0]) return 1;
    if (left[1] < right[1]) return -1;
    if (left[1] > right[1]) return 1;
    return 0;
}

int** merge(int** intervals, int intervalsSize, int* intervalsColSize,
            int* returnSize, int** returnColumnSizes) {
    (void)intervalsColSize;

    *returnSize = 0;
    *returnColumnSizes = NULL;

    if (intervalsSize == 0) {
        return NULL;
    }

    // 排序后，所有后续区间的起点都不会小于当前区间
    qsort(intervals, intervalsSize, sizeof(int*), compareIntervals);

    int write = 0;

    for (int i = 0; i < intervalsSize; i++) {
        int start = intervals[i][0];
        int end = intervals[i][1];

        // 与最后一个结果区间分离时，写入下一个有效位置
        if (write == 0 || start > intervals[write - 1][1]) {
            intervals[write][0] = start;
            intervals[write][1] = end;
            write++;
        } else {
            // 重叠或端点相接时，原地扩展最后一个结果区间
            if (end > intervals[write - 1][1]) {
                intervals[write - 1][1] = end;
            }
        }
    }

    int** answer = (int**)malloc(sizeof(int*) * write);
    int* columnSizes = (int*)malloc(sizeof(int) * write);
    if (answer == NULL || columnSizes == NULL) {
        free(answer);
        free(columnSizes);
        return NULL;
    }

    // 仅复制前 write 个有效区间作为返回结果
    for (int i = 0; i < write; i++) {
        answer[i] = (int*)malloc(sizeof(int) * 2);
        if (answer[i] == NULL) {
            for (int j = 0; j < i; j++) free(answer[j]);
            free(answer);
            free(columnSizes);
            return NULL;
        }
        answer[i][0] = intervals[i][0];
        answer[i][1] = intervals[i][1];
        columnSizes[i] = 2;
    }

    *returnSize = write;
    *returnColumnSizes = columnSizes;
    return answer;
}
```

```cpp
#include <algorithm>
#include <vector>
using namespace std;

class Solution {
public:
    vector<vector<int>> merge(vector<vector<int>>& intervals) {
        // 按区间起点排序，为原地压缩建立顺序
        sort(intervals.begin(), intervals.end(),
             [](const vector<int>& a, const vector<int>& b) {
                 return a[0] < b[0];
             });

        int write = 0;

        for (int i = 0; i < (int)intervals.size(); i++) {
            // 与最后一个有效区间分离时，将当前区间写入有效区尾部
            if (write == 0 || intervals[i][0] > intervals[write - 1][1]) {
                intervals[write] = intervals[i];
                write++;
            } else {
                // 重叠时，只更新最后一个有效区间的右边界
                intervals[write - 1][1] =
                    max(intervals[write - 1][1], intervals[i][1]);
            }
        }

        // 截断无效尾部，只保留已经合并完成的区间
        intervals.resize(write);
        return intervals;
    }
};
```

```java
import java.util.Arrays;

class Solution {
    public int[][] merge(int[][] intervals) {
        // 按照起点升序排序，确保写指针不会越过当前读取位置
        Arrays.sort(intervals, (a, b) -> Integer.compare(a[0], b[0]));

        int write = 0;

        for (int i = 0; i < intervals.length; i++) {
            int start = intervals[i][0];
            int end = intervals[i][1];

            // 当前区间与最后一个有效区间分离时，写入有效区尾部
            if (write == 0 || start > intervals[write - 1][1]) {
                intervals[write][0] = start;
                intervals[write][1] = end;
                write++;
            } else {
                // 区间重叠时，只扩展最后一个有效区间的终点
                intervals[write - 1][1] =
                    Math.max(intervals[write - 1][1], end);
            }
        }

        // 返回数组前 write 个位置，忽略已经失效的尾部
        return Arrays.copyOf(intervals, write);
    }
}
```

```python
from typing import List

class Solution:
    def merge(self, intervals: List[List[int]]) -> List[List[int]]:
        # 按照区间起点升序排序
        intervals.sort(key=lambda interval: interval[0])
        write = 0

        for i in range(len(intervals)):
            start, end = intervals[i]

            # 当前区间与最后一个有效区间分离时，写入有效区尾部
            if write == 0 or start > intervals[write - 1][1]:
                intervals[write] = [start, end]
                write += 1
            else:
                # 重叠或端点相接时，更新最后一个有效区间的终点
                intervals[write - 1][1] = max(intervals[write - 1][1], end)

        # 只保留写指针之前的有效结果
        return intervals[:write]
```

```javascript
var merge = function(intervals) {
    // 按照区间起点升序排序
    intervals.sort((a, b) => a[0] - b[0]);
    let write = 0;

    for (let i = 0; i < intervals.length; i++) {
        const start = intervals[i][0];
        const end = intervals[i][1];

        // 当前区间与最后一个有效区间分离时，写入有效区尾部
        if (write === 0 || start > intervals[write - 1][1]) {
            intervals[write] = [start, end];
            write++;
        } else {
            // 重叠或端点相接时，扩展最后一个有效区间的终点
            intervals[write - 1][1] = Math.max(intervals[write - 1][1], end);
        }
    }

    // 返回写指针之前的有效区间
    return intervals.slice(0, write);
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n log n)`。排序占主导，压缩扫描为 `O(n)`。
- **额外工作空间复杂度：** 除排序实现本身可能使用的辅助空间外，写指针压缩只需要 `O(1)` 工作变量；返回结果仍需要存储合并后的区间。
- **优点：** 不需要额外建立一个完整的中间结果集合，适合可以修改输入数组的场景。
- **注意：** 该方法会修改输入数组。若业务代码需要保留原始区间，应先复制输入，或使用解法一。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 排序 + 新建结果数组 | 排序后维护结果集合的最后一个区间 | `O(n log n)` | `O(n)` | 代码直观，不破坏结果存储 | 需要额外结果空间 |
| 排序 + 原地写指针 | 排序后把合并结果压缩写回原数组 | `O(n log n)` | `O(1)` 工作空间（不计排序及返回存储） | 减少中间结果集合 | 会修改输入数组 |

**推荐选择：** 先掌握“排序 + 新建结果数组”的标准解法，再理解写指针为什么不会覆盖尚未处理的区间。企业开发中，如果输入不可变，优先选择新建结果；如果允许原地修改，可以考虑写指针压缩。

**题型识别信号：**

> 多个区间、要求合并重叠范围、输入可能无序——优先考虑按左端点排序，再线性扫描。

这道题真正训练的是：**先通过排序建立局部可判断性，再用一次扫描维护当前合并区间。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-189', 'LeetCode 189｜轮转数组：额外数组、循环替换与三次反转', '从下标映射公式 `new[(i+k)%n] = nums[i]` 出发，依次推导额外数组、循环置换和三次反转三种方法。重点解释 `k %= n`、循环数量与最大公约数的关系、暂存被覆盖元素，以及三次反转为何能够实现向右轮转。', '## 一、题目描述

**题目：** 轮转数组（Rotate Array）

**题目来源：** [LeetCode 189. 轮转数组](https://leetcode.cn/problems/rotate-array/)  
**题目难度：** 中等  
**所属专题：** 数组 / 双指针 / 原地操作

给定一个整数数组 `nums`，将数组中的元素向右轮转 `k` 个位置，其中 `k` 是非负数。

**输入：**

- `nums`：整数数组。
- `k`：向右轮转的步数。
- `1 <= nums.length <= 10^5`。
- `-2^31 <= nums[i] <= 2^31 - 1`。
- `0 <= k <= 10^5`。

**输出：** 不需要返回新数组，而是直接修改原数组，使其完成向右轮转。

**示例：**

```text
输入：nums = [1,2,3,4,5,6,7], k = 3
输出：[5,6,7,1,2,3,4]
解释：
向右轮转 1 步：[7,1,2,3,4,5,6]
向右轮转 2 步：[6,7,1,2,3,4,5]
向右轮转 3 步：[5,6,7,1,2,3,4]
```

```text
输入：nums = [-1,-100,3,99], k = 2
输出：[3,99,-1,-100]
```

**容易误解的地方：**

1. 题目要求原地修改数组，不能只返回一个新数组。
2. `k` 可能大于数组长度，因此必须先执行 `k %= n`。
3. 向右轮转 `k` 位，意味着原数组最后 `k` 个元素移动到数组最前面。
4. 当 `k = 0` 或 `k` 是数组长度的整数倍时，数组不需要变化。
5. 轮转数组不等于逐个元素向右移动一次；如果每次移动都遍历整个数组，复杂度会达到 `O(nk)`。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 `nums` | `k` | 期望输出 | 测试目的 |
|---|---|---:|---|---|
| B01 | `[1,2,3,4,5,6,7]` | 3 | `[5,6,7,1,2,3,4]` | 官方典型样例 |
| B02 | `[-1,-100,3,99]` | 2 | `[3,99,-1,-100]` | 负数与正数 |
| B03 | `[1,2,3]` | 0 | `[1,2,3]` | 不轮转 |
| B04 | `[1,2,3]` | 3 | `[1,2,3]` | 轮转长度的整数倍 |
| B05 | `[1,2,3]` | 4 | `[3,1,2]` | `k` 大于数组长度 |
| B06 | `[1]` | 10 | `[1]` | 单元素 |
| B07 | `[1,2]` | 1 | `[2,1]` | 最小长度的交换 |
| B08 | `[1,2,3,4,5,6]` | 2 | `[5,6,1,2,3,4]` | `gcd(n,k) > 1` 的循环置换 |
| B09 | `[1,2,3,4,5,6]` | 4 | `[3,4,5,6,1,2]` | 轮转步数大于一半 |
| B10 | `[0,-1,2]` | 5 | `[-1,2,0]` | 取模后轮转 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| `k = 0` | `[1,2,3]`, `k=0` | 数组保持不变 |
| `k = n` | `[1,2,3]`, `k=3` | 取模后 `k=0`，数组保持不变 |
| `k > n` | `[1,2,3]`, `k=4` | 先取模为 1 |
| 轮转位置映射 | `[1,2,3,4,5]`, `k=2` | 原下标 `i` 移动到 `(i+k)%n` |
| 循环置换分成多组 | `[1,2,3,4,5,6]`, `k=2` | 存在 `gcd(6,2)=2` 个循环 |
| 反转边界 | `[1,2,3,4,5,6,7]`, `k=3` | 反转整个数组、前 3 个、剩余部分 |
| 原地要求 | 任意非空数组 | 最终结果写回原数组，而不是只生成返回数组 |

### 2.3 下标映射公式

数组长度为 `n`，向右轮转 `k` 位，原下标 `i` 的元素最终移动到：

\\[
newIndex = (i+k)\\bmod n
\\]

因为轮转 `n` 次等于回到原位置，所以：

\\[
k = k \\bmod n
\\]

## 三、解法一：额外数组 + 下标映射

### 3.1 核心思想

先不考虑原地修改的要求，最直接的做法是创建一个长度相同的新数组。

原数组中的每个元素都能根据下标映射公式找到自己的新位置：

\\[
new[(i+k)\\bmod n] = nums[i]
\\]

把所有元素放到新数组的正确位置后，再把新数组复制回原数组。

### 3.2 执行步骤

1. 计算数组长度 `n`。
2. 将轮转次数缩小为 `k = k % n`。
3. 创建一个长度为 `n` 的临时数组 `copy`。
4. 遍历原数组下标 `i`。
5. 将 `nums[i]` 放到 `copy[(i+k)%n]`。
6. 将临时数组中的元素复制回原数组。
7. 完成原地修改。

### 3.3 手工推演

输入：`nums = [1,2,3,4,5,6,7]`，`k = 3`。

| 原下标 i | 原元素 | 新下标 `(i+3)%7` | 写入位置 |
|---:|---:|---:|---|
| 0 | 1 | 3 | `copy[3] = 1` |
| 1 | 2 | 4 | `copy[4] = 2` |
| 2 | 3 | 5 | `copy[5] = 3` |
| 3 | 4 | 6 | `copy[6] = 4` |
| 4 | 5 | 0 | `copy[0] = 5` |
| 5 | 6 | 1 | `copy[1] = 6` |
| 6 | 7 | 2 | `copy[2] = 7` |

临时数组：

```text
[5,6,7,1,2,3,4]
```

再将其复制回原数组即可。

### 3.4 正确性依据

轮转后的目标下标由公式 `(i+k)%n` 唯一确定。对于长度为 `n` 的数组，映射 `i → (i+k)%n` 是一个排列：每个原下标都映射到一个合法位置，且不会有两个不同原下标映射到同一个位置。

因此，把每个元素写入该位置后，临时数组恰好包含所有原始元素，并且顺序就是向右轮转 `k` 位后的顺序。最后复制回原数组，满足题目要求。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>
#include <string.h>

void rotate(int* nums, int numsSize, int k) {
    int n = numsSize;

    // 数组长度为 1 时，任何轮转都不会改变数组
    if (n <= 1) {
        return;
    }

    // 轮转 n 次等价于不轮转，先缩小实际轮转步数
    k %= n;
    if (k == 0) {
        return;
    }

    int* copy = (int*)malloc(sizeof(int) * n);
    if (copy == NULL) {
        return;
    }

    // 按照原下标到新下标的映射关系放置每个元素
    for (int i = 0; i < n; i++) {
        copy[(i + k) % n] = nums[i];
    }

    // 将轮转结果复制回原数组，满足原地修改接口要求
    memcpy(nums, copy, sizeof(int) * n);
    free(copy);
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    void rotate(vector<int>& nums, int k) {
        int n = (int)nums.size();

        // 单元素数组不需要进行轮转
        if (n <= 1) return;

        // 将轮转步数缩小到数组长度范围内
        k %= n;
        if (k == 0) return;

        vector<int> copy(n);

        // 根据下标映射公式将元素写入最终位置
        for (int i = 0; i < n; i++) {
            copy[(i + k) % n] = nums[i];
        }

        // 将临时数组的结果复制回原数组
        nums = copy;
    }
};
```

```java
class Solution {
    public void rotate(int[] nums, int k) {
        int n = nums.length;

        // 单元素数组无论轮转多少次都保持不变
        if (n <= 1) {
            return;
        }

        // 轮转 n 次等价于不轮转
        k %= n;
        if (k == 0) {
            return;
        }

        int[] copy = new int[n];

        // 按照下标映射关系把原元素放到新的位置
        for (int i = 0; i < n; i++) {
            copy[(i + k) % n] = nums[i];
        }

        // 将新数组的内容写回原数组，完成原地修改
        System.arraycopy(copy, 0, nums, 0, n);
    }
}
```

```python
from typing import List

class Solution:
    def rotate(self, nums: List[int], k: int) -> None:
        n = len(nums)

        # 单元素数组不需要进行轮转
        if n <= 1:
            return

        # 轮转 n 次与不轮转等价
        k %= n
        if k == 0:
            return

        copy = [0] * n

        # 根据原下标到新下标的映射关系填充临时数组
        for i, value in enumerate(nums):
            copy[(i + k) % n] = value

        # 使用切片赋值修改原列表，而不是只改变局部变量
        nums[:] = copy
```

```javascript
var rotate = function(nums, k) {
    const n = nums.length;

    // 单元素数组不需要进行轮转
    if (n <= 1) {
        return;
    }

    // 将轮转步数缩小到数组长度范围内
    k %= n;
    if (k === 0) {
        return;
    }

    const copy = new Array(n);

    // 根据下标映射公式将每个元素写入最终位置
    for (let i = 0; i < n; i++) {
        copy[(i + k) % n] = nums[i];
    }

    // 将临时数组内容写回原数组
    for (let i = 0; i < n; i++) {
        nums[i] = copy[i];
    }
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(n)`。遍历原数组一次，再复制回原数组一次。
- **额外空间复杂度：** `O(n)`。需要创建一个长度为 `n` 的临时数组。
- **优点：** 下标映射非常直观，不容易出现覆盖原元素的问题。
- **局限：** 需要额外数组，不满足 `O(1)` 额外空间的进阶要求。

## 四、解法二：循环替换（Cyclic Replacements）

### 4.1 核心思想

解法一使用额外数组，是为了避免在原数组中写入新值时覆盖尚未移动的旧值。

如果能够在覆盖之前暂存旧值，就可以直接在原数组中完成轮转。

根据映射公式：

\\[
i \\rightarrow (i+k)\\bmod n
\\]

元素会形成若干个循环置换。例如 `n=6, k=2`：

```text
0 → 2 → 4 → 0
1 → 3 → 5 → 1
```

这时存在两个独立循环。每个循环中，依次把当前元素放到下一个位置，并用临时变量保存被覆盖的元素，直到回到循环起点。

循环数量与 `gcd(n,k)` 有关，但实现时不必显式计算最大公约数：只要记录已经移动的元素数量，直到恰好移动 `n` 个元素即可。

### 4.2 执行步骤

1. 计算 `n`，将 `k` 缩小为 `k % n`。
2. 初始化已移动元素数量 `moved = 0`。
3. 从起点 `start = 0` 开始寻找尚未处理的循环。
4. 将起点元素暂存到 `prev`。
5. 计算下一个位置 `next = (current+k)%n`。
6. 暂存 `nums[next]`，再把 `prev` 写入 `nums[next]`。
7. 将被覆盖的旧值放入 `prev`，继续沿循环移动。
8. 当重新回到起点时，一个循环完成。
9. 如果 `moved < n`，从下一个起点开始处理下一组循环。
10. 所有元素都移动一次后结束。

### 4.3 手工推演

输入：`nums = [1,2,3,4,5,6]`，`k = 2`。

循环一：

```text
下标：0 → 2 → 4 → 0
元素：1 → 3 → 5 → 1
```

逐步移动：

| 当前下标 | 下一个下标 | 写入值 | 暂存的旧值 |
|---:|---:|---:|---:|
| 0 | 2 | 1 | 3 |
| 2 | 4 | 3 | 5 |
| 4 | 0 | 5 | 1 |

循环一完成后，相关位置变成：

```text
[5,2,1,4,3,6]
```

循环二：

```text
下标：1 → 3 → 5 → 1
元素：2 → 4 → 6 → 2
```

最终数组：

```text
[5,6,1,2,3,4]
```

### 4.4 正确性依据

下标映射 `next=(current+k)%n` 是一个排列，因此每个下标都属于且只属于一个循环。

在每次移动中，算法先保存目标位置原来的值，再用当前暂存值覆盖目标位置，随后把被覆盖的旧值作为下一轮待移动元素。这样不会丢失任何原始元素。

当当前下标回到本轮起点时，该循环中的所有元素恰好完成一次映射。算法继续选择下一个尚未处理的起点，直到 `moved == n`。由于每个下标只属于一个循环，最终每个元素都恰好移动到 `(i+k)%n`，因此结果正确。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
void rotate(int* nums, int numsSize, int k) {
    int n = numsSize;

    // 单元素数组不需要进行轮转
    if (n <= 1) {
        return;
    }

    // 将轮转步数缩小到数组长度范围内
    k %= n;
    if (k == 0) {
        return;
    }

    int moved = 0;

    // 每次从一个尚未处理的下标开始完成一个循环
    for (int start = 0; moved < n; start++) {
        int current = start;
        int prev = nums[start];

        do {
            int next = (current + k) % n;
            int temp = nums[next];

            // 当前暂存值移动到目标位置，旧值由 temp 保留
            nums[next] = prev;
            prev = temp;
            current = next;
            moved++;
        } while (current != start);
    }
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    void rotate(vector<int>& nums, int k) {
        int n = (int)nums.size();

        // 单元素数组不需要进行轮转
        if (n <= 1) return;

        // 将轮转步数缩小到数组长度范围内
        k %= n;
        if (k == 0) return;

        int moved = 0;

        // 每个循环从一个尚未处理的起点开始
        for (int start = 0; moved < n; start++) {
            int current = start;
            int prev = nums[start];

            do {
                int next = (current + k) % n;
                int temp = nums[next];

                // 把当前元素放到目标位置，并保存被覆盖的旧元素
                nums[next] = prev;
                prev = temp;
                current = next;
                moved++;
            } while (current != start);
        }
    }
};
```

```java
class Solution {
    public void rotate(int[] nums, int k) {
        int n = nums.length;

        // 单元素数组不需要进行轮转
        if (n <= 1) {
            return;
        }

        // 轮转 n 次等价于不轮转
        k %= n;
        if (k == 0) {
            return;
        }

        int moved = 0;

        // 每个起点负责完成一个独立的循环置换
        for (int start = 0; moved < n; start++) {
            int current = start;
            int prev = nums[start];

            do {
                int next = (current + k) % n;
                int temp = nums[next];

                // 当前元素写入目标位置，被覆盖的旧值交给下一轮
                nums[next] = prev;
                prev = temp;
                current = next;
                moved++;
            } while (current != start);
        }
    }
}
```

```python
from typing import List

class Solution:
    def rotate(self, nums: List[int], k: int) -> None:
        n = len(nums)

        # 单元素数组不需要进行轮转
        if n <= 1:
            return

        # 将轮转步数缩小到数组长度范围内
        k %= n
        if k == 0:
            return

        moved = 0

        # 从不同起点出发，逐个完成所有循环置换
        for start in range(n):
            if moved == n:
                break

            current = start
            prev = nums[start]

            while True:
                next_index = (current + k) % n
                temp = nums[next_index]

                # 把暂存元素放入目标位置，并保存被覆盖的元素
                nums[next_index] = prev
                prev = temp
                current = next_index
                moved += 1

                if current == start:
                    break
```

```javascript
var rotate = function(nums, k) {
    const n = nums.length;

    // 单元素数组不需要进行轮转
    if (n <= 1) {
        return;
    }

    // 将轮转步数缩小到数组长度范围内
    k %= n;
    if (k === 0) {
        return;
    }

    let moved = 0;

    // 每个起点负责完成一个独立的循环置换
    for (let start = 0; moved < n; start++) {
        let current = start;
        let prev = nums[start];

        do {
            const next = (current + k) % n;
            const temp = nums[next];

            // 当前元素移动到目标位置，被覆盖元素交给下一轮
            nums[next] = prev;
            prev = temp;
            current = next;
            moved++;
        } while (current !== start);
    }
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n)`。每个元素恰好移动一次。
- **额外空间复杂度：** `O(1)`。只使用少量下标、计数器和临时变量。
- **优点：** 在原数组上完成轮转，不需要额外数组。
- **局限：** 循环置换的过程不如反转法直观，需要理解映射关系和多个独立循环。

## 五、解法三：三次反转（Reverse Array）

### 5.1 核心思想

向右轮转 `k` 位，可以把原数组看成两段：

```text
原数组：A + B

A = 前 n-k 个元素
B = 最后 k 个元素

目标：B + A
```

例如：

```text
原数组：[1,2,3,4,5,6,7]

A：[1,2,3,4]
B：[5,6,7]

目标：[5,6,7,1,2,3,4]
```

观察反转操作：

1. 先反转整个数组：`reverse(A+B) = reverse(B) + reverse(A)`。
2. 再反转前 `k` 个元素：得到 `B + reverse(A)`。
3. 最后反转剩余 `n-k` 个元素：得到 `B + A`。

因此，只需要三次区间反转就能完成轮转。

### 5.2 执行步骤

1. 计算数组长度 `n`。
2. 将 `k` 缩小为 `k % n`。
3. 如果 `k == 0`，直接返回。
4. 反转整个数组 `[0, n-1]`。
5. 反转前 `k` 个元素 `[0, k-1]`。
6. 反转剩余元素 `[k, n-1]`。
7. 数组完成向右轮转。

### 5.3 手工推演

输入：`nums = [1,2,3,4,5,6,7]`，`k = 3`。

**第一步：反转整个数组**

```text
[1,2,3,4,5,6,7]
          ↓
[7,6,5,4,3,2,1]
```

**第二步：反转前 k=3 个元素**

```text
[7,6,5,4,3,2,1]
 ↓─────↓
[5,6,7,4,3,2,1]
```

**第三步：反转剩余元素**

```text
[5,6,7,4,3,2,1]
       ↓───────↓
[5,6,7,1,2,3,4]
```

最终得到：

```text
[5,6,7,1,2,3,4]
```

### 5.4 正确性依据

将原数组拆分为前半段 `A` 和后半段 `B`，目标结果是 `B+A`。

反转整个数组后，顺序变成 `reverse(B)+reverse(A)`。再分别反转前 `k` 个元素和后 `n-k` 个元素，就会分别恢复 `B` 与 `A` 内部的原始顺序，最终得到 `B+A`。

因此，三次反转后的数组与向右轮转 `k` 位的定义完全一致。每次反转只交换对应区间内部的元素，不需要额外数组，算法正确。

### 5.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
static void reverse(int* nums, int left, int right) {
    // 双指针从区间两端向中间移动并交换元素
    while (left < right) {
        int temp = nums[left];
        nums[left] = nums[right];
        nums[right] = temp;
        left++;
        right--;
    }
}

void rotate(int* nums, int numsSize, int k) {
    int n = numsSize;

    // 单元素数组不需要进行轮转
    if (n <= 1) {
        return;
    }

    // 轮转 n 次等价于不轮转
    k %= n;
    if (k == 0) {
        return;
    }

    // 先反转整个数组，交换两段的相对位置
    reverse(nums, 0, n - 1);

    // 反转前 k 个元素，恢复原后半段内部顺序
    reverse(nums, 0, k - 1);

    // 反转剩余元素，恢复原前半段内部顺序
    reverse(nums, k, n - 1);
}
```

```cpp
#include <algorithm>
#include <vector>
using namespace std;

class Solution {
private:
    void reverseRange(vector<int>& nums, int left, int right) {
        // 使用双指针交换区间两端元素，直到指针相遇
        while (left < right) {
            swap(nums[left], nums[right]);
            left++;
            right--;
        }
    }

public:
    void rotate(vector<int>& nums, int k) {
        int n = (int)nums.size();

        // 单元素数组不需要进行轮转
        if (n <= 1) return;

        // 将轮转步数缩小到数组长度范围内
        k %= n;
        if (k == 0) return;

        // 反转整个数组，先把原后半段移动到前面
        reverseRange(nums, 0, n - 1);

        // 反转前 k 个元素，恢复原后半段内部顺序
        reverseRange(nums, 0, k - 1);

        // 反转剩余元素，恢复原前半段内部顺序
        reverseRange(nums, k, n - 1);
    }
};
```

```java
class Solution {
    private void reverse(int[] nums, int left, int right) {
        // 双指针从区间两端向中间交换元素
        while (left < right) {
            int temp = nums[left];
            nums[left] = nums[right];
            nums[right] = temp;
            left++;
            right--;
        }
    }

    public void rotate(int[] nums, int k) {
        int n = nums.length;

        // 单元素数组不需要进行轮转
        if (n <= 1) {
            return;
        }

        // 将轮转步数缩小到数组长度范围内
        k %= n;
        if (k == 0) {
            return;
        }

        // 反转整个数组，让原后半段先移动到数组前面
        reverse(nums, 0, n - 1);

        // 反转前 k 个元素，恢复它们原本的内部顺序
        reverse(nums, 0, k - 1);

        // 反转剩余元素，恢复原前半段的内部顺序
        reverse(nums, k, n - 1);
    }
}
```

```python
from typing import List

class Solution:
    def rotate(self, nums: List[int], k: int) -> None:
        def reverse(left: int, right: int) -> None:
            # 双指针从区间两端向中间交换元素
            while left < right:
                nums[left], nums[right] = nums[right], nums[left]
                left += 1
                right -= 1

        n = len(nums)

        # 单元素数组不需要进行轮转
        if n <= 1:
            return

        # 将轮转步数缩小到数组长度范围内
        k %= n
        if k == 0:
            return

        # 反转整个数组，先交换两段的相对位置
        reverse(0, n - 1)

        # 反转前 k 个元素，恢复原后半段内部顺序
        reverse(0, k - 1)

        # 反转剩余元素，恢复原前半段内部顺序
        reverse(k, n - 1)
```

```javascript
var rotate = function(nums, k) {
    const reverse = (left, right) => {
        // 双指针从区间两端向中间交换元素
        while (left < right) {
            const temp = nums[left];
            nums[left] = nums[right];
            nums[right] = temp;
            left++;
            right--;
        }
    };

    const n = nums.length;

    // 单元素数组不需要进行轮转
    if (n <= 1) {
        return;
    }

    // 将轮转步数缩小到数组长度范围内
    k %= n;
    if (k === 0) {
        return;
    }

    // 反转整个数组，让原后半段移动到数组前面
    reverse(0, n - 1);

    // 反转前 k 个元素，恢复原后半段内部顺序
    reverse(0, k - 1);

    // 反转剩余元素，恢复原前半段内部顺序
    reverse(k, n - 1);
};
```

:::

### 5.6 复杂度分析

- **时间复杂度：** `O(n)`。整个数组、前 `k` 个元素、剩余 `n-k` 个元素分别反转，总交换次数为线性级别。
- **额外空间复杂度：** `O(1)`。只使用双指针和临时变量。
- **优点：** 思路简洁、容易手写，满足原地修改和常数额外空间要求。
- **注意：** 一定要先执行 `k %= n`，否则反转区间可能越界。

## 六、总结：三种解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 额外数组 + 下标映射 | `new[(i+k)%n] = nums[i]` | `O(n)` | `O(n)` | 最直观，容易理解 | 需要额外数组 |
| 循环替换 | 按下标映射的循环置换逐个移动元素 | `O(n)` | `O(1)` | 原地移动，每个元素只移动一次 | 循环结构不够直观 |
| 三次反转 | 整体反转，再分别反转两个部分 | `O(n)` | `O(1)` | 实现简洁，适合面试手写 | 需要理解区间反转的顺序 |

**推荐选择：** 先通过额外数组理解下标映射，再了解循环置换为什么会形成多个独立环，最后重点掌握三次反转。面试中，三次反转通常是最容易解释和手写的 `O(1)` 额外空间方案。

**题型识别信号：**

> 数组整体向左或向右移动固定步数，且要求原地修改——先考虑 `k % n`，再考虑循环置换或三次反转。

这道题真正训练的是：**把数组位置变化抽象成数学映射，再利用置换循环或反转操作完成原地重排。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-238', 'LeetCode 238｜除了自身以外数组的乘积：前后缀分解与 O(1) 空间优化', '从逐位置暴力枚举出发，推导前缀积、后缀积的定义与递推，再将前缀结果写入返回数组、用滚动变量维护后缀积，实现 O(n) 时间与 O(1) 额外空间。重点解释零、负数、空前缀和空后缀的处理。', '## 一、题目描述

**题目：** 除了自身以外数组的乘积（Product of Array Except Self）

**题目来源：** [LeetCode 238. 除了自身以外数组的乘积](https://leetcode.cn/problems/product-of-array-except-self/)  
**题目难度：** 中等  
**所属专题：** 数组 / 前缀积 / 后缀积 / 空间优化

给你一个整数数组 `nums`，请你返回一个数组 `answer`，其中 `answer[i]` 等于 `nums` 中除 `nums[i]` 之外其余各元素的乘积。

题目要求：

- 不允许使用除法。
- 必须在 `O(n)` 时间复杂度内完成。
- 进阶要求：额外空间复杂度为 `O(1)`，返回结果数组不计入额外空间。

**输入：**

- `nums`：整数数组。
- `2 <= nums.length <= 10^5`。
- `-30 <= nums[i] <= 30`。
- 题目保证任意位置的答案，以及相关前缀积、后缀积均在 32 位整数范围内。

**输出：** 返回长度与 `nums` 相同的数组 `answer`。

**示例：**

```text
输入：nums = [1,2,3,4]
输出：[24,12,8,6]
解释：
answer[0] = 2 × 3 × 4 = 24
answer[1] = 1 × 3 × 4 = 12
answer[2] = 1 × 2 × 4 = 8
answer[3] = 1 × 2 × 3 = 6
```

```text
输入：nums = [-1,1,0,-3,3]
输出：[0,0,9,0,0]
解释：数组中有一个 0，只有排除这个 0 的位置才能得到非零乘积。
```

**容易误解的地方：**

1. 题目明确禁止除法，因此不能先计算总乘积，再除以当前元素。
2. 数组可能包含 0，也可能包含多个 0，不能依赖除法处理。
3. `answer[i]` 由当前位置左边所有元素与右边所有元素共同决定。
4. 前缀积和后缀积都不包含当前位置的元素。
5. 进阶空间复杂度中的返回数组不计入额外空间，但额外创建的前缀数组、后缀数组仍然计入。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 `nums` | 期望输出 | 测试目的 |
|---|---|---|---|
| B01 | `[1,2,3,4]` | `[24,12,8,6]` | 官方典型样例 |
| B02 | `[-1,1,0,-3,3]` | `[0,0,9,0,0]` | 一个零 |
| B03 | `[1,2]` | `[2,1]` | 最小长度 |
| B04 | `[0,0]` | `[0,0]` | 两个零 |
| B05 | `[0,1,2,3]` | `[6,0,0,0]` | 零位于开头 |
| B06 | `[1,2,3,0]` | `[0,0,0,6]` | 零位于末尾 |
| B07 | `[2,-3,4]` | `[-12,8,-6]` | 负数与正数混合 |
| B08 | `[-1,-2,-3]` | `[6,3,2]` | 多个负数 |
| B09 | `[1,0,2,0,4]` | `[0,0,0,0,0]` | 多个零 |
| B10 | `[2,3,5,7,11]` | `[1155,770,462,330,210]` | 多元素乘积 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 左侧没有元素 | `[1,2,3]` 的下标 0 | 左侧乘积应初始化为 1 |
| 右侧没有元素 | `[1,2,3]` 的最后一个下标 | 右侧乘积应初始化为 1 |
| 左右两侧均有元素 | `[1,2,3,4]` 的下标 2 | 结果为左侧 `1×2` 乘以右侧 `4` |
| 存在一个零 | `[1,2,0,4]` | 只有零所在位置可能得到非零乘积 |
| 存在两个零 | `[1,0,2,0]` | 每个位置排除自身后仍至少包含一个零 |
| 负数改变乘积符号 | `[-1,2,-3]` | 乘积符号必须正确 |
| `k=0` 式边界初始化 | 任意数组的首尾位置 | 空前缀、空后缀的乘积都应为 1 |

### 2.3 前缀积与后缀积定义

定义：

\\[
prefix[i] = nums[0] \\times nums[1] \\times \\cdots \\times nums[i-1]
\\]

即 `prefix[i]` 表示 `i` 左侧所有元素的乘积，不包含 `nums[i]`。

定义：

\\[
suffix[i] = nums[i+1] \\times nums[i+2] \\times \\cdots \\times nums[n-1]
\\]

即 `suffix[i]` 表示 `i` 右侧所有元素的乘积，不包含 `nums[i]`。

于是：

\\[
answer[i] = prefix[i] \\times suffix[i]
\\]

空前缀和空后缀的乘积按照乘法单位元定义为 1。

## 三、解法一：双层枚举 + 逐位置计算（暴力基准）

### 3.1 核心思想

最直接的思路是：对于每一个下标 `i`，重新遍历整个数组，把所有 `j != i` 的元素乘起来。

例如：

```text
nums = [1,2,3,4]

i = 0：2 × 3 × 4 = 24
i = 1：1 × 3 × 4 = 12
i = 2：1 × 2 × 4 = 8
i = 3：1 × 2 × 3 = 6
```

每个位置都独立计算，不需要理解前缀积或后缀积，因此适合作为问题基准。

为了避免在乘到后续 0 之前产生不必要的中间乘积，先检查当前答案对应的其他位置是否存在 0；若存在，当前答案直接为 0。若不存在 0，题目保证最终乘积在 32 位整数范围内。

### 3.2 执行步骤

1. 创建长度为 `n` 的结果数组。
2. 枚举每一个需要计算答案的位置 `i`。
3. 检查 `i` 以外的位置是否存在 0。
4. 如果存在其他 0，则 `answer[i] = 0`。
5. 如果不存在其他 0，则重新遍历数组，将所有 `j != i` 的元素相乘。
6. 所有位置计算完毕后返回结果数组。

### 3.3 手工推演

输入：`nums = [1,2,3,4]`。

| i | 被排除的元素 | 参与乘积的元素 | answer[i] |
|---:|---:|---|---:|
| 0 | 1 | `2 × 3 × 4` | 24 |
| 1 | 2 | `1 × 3 × 4` | 12 |
| 2 | 3 | `1 × 2 × 4` | 8 |
| 3 | 4 | `1 × 2 × 3` | 6 |

最终结果为 `[24,12,8,6]`。

### 3.4 正确性依据

对于任意位置 `i`，算法只将所有满足 `j != i` 的元素纳入乘积，因此没有遗漏任何应该参与计算的元素，也没有把 `nums[i]` 本身乘入答案。

如果其他位置存在 0，那么排除 `nums[i]` 后的乘积必然包含 0，答案就是 0。否则，算法将所有其他元素相乘，得到题目定义的乘积。

因此每个 `answer[i]` 都符合题意，整体结果正确。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

int* productExceptSelf(int* nums, int numsSize, int* returnSize) {
    *returnSize = numsSize;
    int* answer = (int*)malloc(sizeof(int) * numsSize);

    for (int i = 0; i < numsSize; i++) {
        int hasOtherZero = 0;

        // 先检查排除当前位置后是否还存在零
        for (int j = 0; j < numsSize; j++) {
            if (j != i && nums[j] == 0) {
                hasOtherZero = 1;
                break;
            }
        }

        if (hasOtherZero) {
            answer[i] = 0;
            continue;
        }

        long long product = 1;

        // 只乘当前位置以外的元素，避免把自身纳入答案
        for (int j = 0; j < numsSize; j++) {
            if (j != i) {
                product *= nums[j];
            }
        }

        answer[i] = (int)product;
    }

    return answer;
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    vector<int> productExceptSelf(vector<int>& nums) {
        int n = (int)nums.size();
        vector<int> answer(n, 1);

        for (int i = 0; i < n; i++) {
            bool hasOtherZero = false;

            // 排除当前位置后，只要还有零，结果就一定为零
            for (int j = 0; j < n; j++) {
                if (j != i && nums[j] == 0) {
                    hasOtherZero = true;
                    break;
                }
            }

            if (hasOtherZero) {
                answer[i] = 0;
                continue;
            }

            long long product = 1;

            // 重新遍历并计算当前位置以外的乘积
            for (int j = 0; j < n; j++) {
                if (j != i) product *= nums[j];
            }

            answer[i] = (int)product;
        }

        return answer;
    }
};
```

```java
class Solution {
    public int[] productExceptSelf(int[] nums) {
        int n = nums.length;
        int[] answer = new int[n];

        for (int i = 0; i < n; i++) {
            boolean hasOtherZero = false;

            // 先判断排除当前位置后是否还存在零
            for (int j = 0; j < n; j++) {
                if (j != i && nums[j] == 0) {
                    hasOtherZero = true;
                    break;
                }
            }

            if (hasOtherZero) {
                answer[i] = 0;
                continue;
            }

            long product = 1;

            // 只计算其他位置的元素乘积
            for (int j = 0; j < n; j++) {
                if (j != i) {
                    product *= nums[j];
                }
            }

            answer[i] = (int) product;
        }

        return answer;
    }
}
```

```python
from typing import List

class Solution:
    def productExceptSelf(self, nums: List[int]) -> List[int]:
        n = len(nums)
        answer = [0] * n

        for i in range(n):
            # 排除当前位置后若仍存在零，当前答案必然为零
            has_other_zero = any(j != i and nums[j] == 0 for j in range(n))
            if has_other_zero:
                continue

            product = 1

            # 重新遍历数组，只乘当前位置以外的元素
            for j in range(n):
                if j != i:
                    product *= nums[j]

            answer[i] = product

        return answer
```

```javascript
var productExceptSelf = function(nums) {
    const n = nums.length;
    const answer = new Array(n).fill(0);

    for (let i = 0; i < n; i++) {
        // 排除当前位置后若仍有零，乘积必然为零
        const hasOtherZero = nums.some((value, j) => j !== i && value === 0);
        if (hasOtherZero) {
            continue;
        }

        let product = 1;

        // 重新遍历数组，只计算其他位置的元素乘积
        for (let j = 0; j < n; j++) {
            if (j !== i) {
                product *= nums[j];
            }
        }

        answer[i] = product;
    }

    return answer;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(n²)`。每个位置都需要扫描数组，零检查和乘积计算最多各扫描一次。
- **额外空间复杂度：** `O(n)`。需要保存返回数组；若按题目进阶口径不计返回数组，工作空间为 `O(1)`。
- **优点：** 最容易从题意直接推导，适合作为正确性基准。
- **局限：** 重复扫描数组，无法满足题目要求的 `O(n)` 时间复杂度。

## 四、解法二：前缀积数组 + 后缀积数组

### 4.1 核心思想

暴力解法的瓶颈是：每个位置都重复计算左边和右边的乘积。

观察 `answer[i]` 的定义：

```text
answer[i] = 左侧所有元素的乘积 × 右侧所有元素的乘积
```

如果提前计算每个位置的前缀积和后缀积，最终只需要一次乘法就能得到答案。

前缀积：

\\[
prefix[0]=1
\\]

\\[
prefix[i]=prefix[i-1]\\times nums[i-1]
\\]

后缀积：

\\[
suffix[n-1]=1
\\]

\\[
suffix[i]=suffix[i+1]\\times nums[i+1]
\\]

最后：

\\[
answer[i]=prefix[i]\\times suffix[i]
\\]

这里没有使用除法，因此 0 和负数都能自然参与计算。

### 4.2 执行步骤

1. 创建 `prefix`、`suffix` 和 `answer` 三个数组。
2. 将 `prefix[0]` 初始化为 1，从左向右计算每个位置左侧的乘积。
3. 将 `suffix[n-1]` 初始化为 1，从右向左计算每个位置右侧的乘积。
4. 遍历每个位置，将 `prefix[i] * suffix[i]` 写入答案。
5. 返回 `answer`。

### 4.3 手工推演

输入：`nums = [1,2,3,4]`。

| 下标 i | nums[i] | prefix[i]（左侧乘积） | suffix[i]（右侧乘积） | answer[i] |
|---:|---:|---:|---:|---:|
| 0 | 1 | 1 | 24 | 24 |
| 1 | 2 | 1 | 12 | 12 |
| 2 | 3 | 2 | 4 | 8 |
| 3 | 4 | 6 | 1 | 6 |

三个数组分别为：

```text
nums   = [1, 2, 3, 4]
prefix = [1, 1, 2, 6]
suffix = [24, 12, 4, 1]
answer = [24, 12, 8, 6]
```

### 4.4 正确性依据

根据定义，`prefix[i]` 恰好包含下标小于 `i` 的所有元素，`suffix[i]` 恰好包含下标大于 `i` 的所有元素。

这两个集合互不相交，合并后恰好是原数组中除 `nums[i]` 之外的全部元素。因此二者相乘就等于 `answer[i]`。

前缀和后缀的递推分别从数组两端逐步扩展，每个元素都恰好参与对应位置的累计，故所有结果均正确。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

int* productExceptSelf(int* nums, int numsSize, int* returnSize) {
    int n = numsSize;
    *returnSize = n;

    int* answer = (int*)malloc(sizeof(int) * n);
    int* prefix = (int*)malloc(sizeof(int) * n);
    int* suffix = (int*)malloc(sizeof(int) * n);

    // 空前缀的乘积定义为 1
    prefix[0] = 1;

    // 从左向右保存每个位置左侧所有元素的乘积
    for (int i = 1; i < n; i++) {
        prefix[i] = prefix[i - 1] * nums[i - 1];
    }

    // 空后缀的乘积定义为 1
    suffix[n - 1] = 1;

    // 从右向左保存每个位置右侧所有元素的乘积
    for (int i = n - 2; i >= 0; i--) {
        suffix[i] = suffix[i + 1] * nums[i + 1];
    }

    // 左侧乘积与右侧乘积相乘得到最终答案
    for (int i = 0; i < n; i++) {
        answer[i] = prefix[i] * suffix[i];
    }

    free(prefix);
    free(suffix);
    return answer;
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    vector<int> productExceptSelf(vector<int>& nums) {
        int n = (int)nums.size();
        vector<int> prefix(n, 1);
        vector<int> suffix(n, 1);
        vector<int> answer(n);

        // prefix[i] 只保存 nums[i] 左侧元素的乘积
        for (int i = 1; i < n; i++) {
            prefix[i] = prefix[i - 1] * nums[i - 1];
        }

        // suffix[i] 只保存 nums[i] 右侧元素的乘积
        for (int i = n - 2; i >= 0; i--) {
            suffix[i] = suffix[i + 1] * nums[i + 1];
        }

        // 两侧乘积合并，得到不包含自身的乘积
        for (int i = 0; i < n; i++) {
            answer[i] = prefix[i] * suffix[i];
        }

        return answer;
    }
};
```

```java
class Solution {
    public int[] productExceptSelf(int[] nums) {
        int n = nums.length;
        int[] prefix = new int[n];
        int[] suffix = new int[n];
        int[] answer = new int[n];

        // prefix[i] 表示 i 左侧所有元素的乘积
        prefix[0] = 1;
        for (int i = 1; i < n; i++) {
            prefix[i] = prefix[i - 1] * nums[i - 1];
        }

        // suffix[i] 表示 i 右侧所有元素的乘积
        suffix[n - 1] = 1;
        for (int i = n - 2; i >= 0; i--) {
            suffix[i] = suffix[i + 1] * nums[i + 1];
        }

        // 将当前位置左右两侧的乘积合并
        for (int i = 0; i < n; i++) {
            answer[i] = prefix[i] * suffix[i];
        }

        return answer;
    }
}
```

```python
from typing import List

class Solution:
    def productExceptSelf(self, nums: List[int]) -> List[int]:
        n = len(nums)
        prefix = [1] * n
        suffix = [1] * n

        # prefix[i] 保存当前位置左侧所有元素的乘积
        for i in range(1, n):
            prefix[i] = prefix[i - 1] * nums[i - 1]

        # suffix[i] 保存当前位置右侧所有元素的乘积
        for i in range(n - 2, -1, -1):
            suffix[i] = suffix[i + 1] * nums[i + 1]

        # 左右两侧相乘，排除当前位置自身
        answer = [prefix[i] * suffix[i] for i in range(n)]
        return answer
```

```javascript
var productExceptSelf = function(nums) {
    const n = nums.length;
    const prefix = new Array(n).fill(1);
    const suffix = new Array(n).fill(1);
    const answer = new Array(n);

    // prefix[i] 保存 nums[i] 左侧所有元素的乘积
    for (let i = 1; i < n; i++) {
        prefix[i] = prefix[i - 1] * nums[i - 1];
    }

    // suffix[i] 保存 nums[i] 右侧所有元素的乘积
    for (let i = n - 2; i >= 0; i--) {
        suffix[i] = suffix[i + 1] * nums[i + 1];
    }

    // 合并左右两侧乘积得到最终结果
    for (let i = 0; i < n; i++) {
        const product = prefix[i] * suffix[i];
        answer[i] = product === 0 ? 0 : product;
    }

    return answer;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n)`。计算前缀积、后缀积和最终答案各遍历一次数组。
- **额外空间复杂度：** `O(n)`。前缀数组和后缀数组各需要 `O(n)` 空间；返回数组不计入额外空间。
- **优点：** 定义清晰，容易验证正确性，适合第一次理解前后缀分解。
- **局限：** 前缀积和后缀积数组都只使用一次，存在进一步压缩空间的机会。

## 五、解法三：结果数组保存前缀积 + 变量维护后缀积

### 5.1 核心思想

解法二已经把时间复杂度优化到了 `O(n)`，但它额外创建了两个长度为 `n` 的数组。

进一步观察：

- `prefix[i]` 最终只需要与 `suffix[i]` 相乘一次。
- 我们可以直接把 `prefix[i]` 写入最终结果数组。
- 后缀积不必提前保存整个数组，只需要一个变量从右向左滚动维护。

于是：

**第一遍：** 从左向右，将当前位置左侧乘积写入 `answer[i]`。

**第二遍：** 从右向左，用变量 `suffix` 保存当前位置右侧乘积，并将它乘到 `answer[i]` 上。

这样只使用返回数组和一个乘积变量，就能完成计算。

### 5.2 执行步骤

1. 创建长度为 `n` 的结果数组 `answer`。
2. 初始化 `prefix = 1`。
3. 从左向右遍历：
   - `answer[i] = prefix`；
   - `prefix *= nums[i]`。
4. 初始化 `suffix = 1`。
5. 从右向左遍历：
   - `answer[i] *= suffix`；
   - `suffix *= nums[i]`。
6. 返回结果数组。

### 5.3 手工推演

输入：`nums = [1,2,3,4]`。

第一遍：从左向右写入前缀积。

| i | prefix（写入前） | answer[i] | prefix 更新后 |
|---:|---:|---:|---:|
| 0 | 1 | 1 | 1 |
| 1 | 1 | 1 | 2 |
| 2 | 2 | 2 | 6 |
| 3 | 6 | 6 | 24 |

此时：

```text
answer = [1,1,2,6]
```

第二遍：从右向左乘入后缀积。

| i | suffix（写入前） | answer[i] 更新 | suffix 更新后 |
|---:|---:|---:|---:|
| 3 | 1 | 6 × 1 = 6 | 4 |
| 2 | 4 | 2 × 4 = 8 | 12 |
| 1 | 12 | 1 × 12 = 12 | 24 |
| 0 | 24 | 1 × 24 = 24 | 24 |

最终：

```text
answer = [24,12,8,6]
```

### 5.4 正确性依据

第一遍遍历结束时，`answer[i]` 已经保存了 `nums[i]` 左侧所有元素的乘积。

第二遍从右向左扫描。在处理位置 `i` 时，变量 `suffix` 尚未乘入 `nums[i]`，因此它恰好等于 `nums[i]` 右侧所有元素的乘积。

将两者相乘后：

\\[
answer[i]=prefix[i]\\times suffix[i]
\\]

这与题目定义完全一致。每个位置都在第二遍中得到正确答案，故算法正确。

### 5.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

int* productExceptSelf(int* nums, int numsSize, int* returnSize) {
    int n = numsSize;
    *returnSize = n;
    int* answer = (int*)malloc(sizeof(int) * n);
    int prefix = 1;

    // 第一遍将每个位置左侧的乘积直接写入结果数组
    for (int i = 0; i < n; i++) {
        answer[i] = prefix;
        prefix *= nums[i];
    }

    int suffix = 1;

    // 第二遍从右向左乘入右侧乘积，不需要 suffix 数组
    for (int i = n - 1; i >= 0; i--) {
        answer[i] *= suffix;
        suffix *= nums[i];
    }

    return answer;
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    vector<int> productExceptSelf(vector<int>& nums) {
        int n = (int)nums.size();
        vector<int> answer(n, 1);
        int prefix = 1;

        // 从左向右，把当前位置左侧乘积写入答案
        for (int i = 0; i < n; i++) {
            answer[i] = prefix;
            prefix *= nums[i];
        }

        int suffix = 1;

        // 从右向左滚动维护后缀积，并合并到答案
        for (int i = n - 1; i >= 0; i--) {
            answer[i] *= suffix;
            suffix *= nums[i];
        }

        return answer;
    }
};
```

```java
class Solution {
    public int[] productExceptSelf(int[] nums) {
        int n = nums.length;
        int[] answer = new int[n];
        int prefix = 1;

        // 第一遍只保存当前位置左侧的乘积
        for (int i = 0; i < n; i++) {
            answer[i] = prefix;
            prefix *= nums[i];
        }

        int suffix = 1;

        // 第二遍从右向左，将后缀积乘入结果数组
        for (int i = n - 1; i >= 0; i--) {
            answer[i] *= suffix;
            suffix *= nums[i];
        }

        return answer;
    }
}
```

```python
from typing import List

class Solution:
    def productExceptSelf(self, nums: List[int]) -> List[int]:
        n = len(nums)
        answer = [1] * n
        prefix = 1

        # 第一遍将当前位置左侧的乘积写入结果数组
        for i in range(n):
            answer[i] = prefix
            prefix *= nums[i]

        suffix = 1

        # 第二遍从右向左，将后缀积合并到结果中
        for i in range(n - 1, -1, -1):
            answer[i] *= suffix
            suffix *= nums[i]

        return answer
```

```javascript
var productExceptSelf = function(nums) {
    const n = nums.length;
    const answer = new Array(n);
    let prefix = 1;

    // 第一遍从左向右，将左侧乘积写入结果数组
    for (let i = 0; i < n; i++) {
        answer[i] = prefix;
        prefix *= nums[i];
    }

    let suffix = 1;

    // 第二遍从右向左，滚动计算后缀积并更新答案
    for (let i = n - 1; i >= 0; i--) {
        const product = answer[i] * suffix;
        answer[i] = product === 0 ? 0 : product;
        suffix *= nums[i];
    }

    return answer;
};
```

:::

### 5.6 复杂度分析

- **时间复杂度：** `O(n)`。只进行两次线性遍历。
- **额外空间复杂度：** `O(1)`。除返回数组外，只使用 `prefix` 和 `suffix` 两个变量。
- **优点：** 满足题目进阶要求，不使用除法，也不创建前缀数组和后缀数组。
- **注意：** 这里的 `O(1)` 是按照题目约定，不把返回数组计入额外空间。

## 六、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 双层枚举 | 每个位置重新计算其他元素乘积 | `O(n²)` | `O(1)` 工作空间 | 直观，适合作为基准 | 时间复杂度不满足要求 |
| 前缀积 + 后缀积数组 | 预处理左右乘积，再逐位相乘 | `O(n)` | `O(n)` | 定义清晰，容易推导 | 需要两个辅助数组 |
| 结果数组 + 滚动后缀积 | 结果数组保存前缀积，变量维护后缀积 | `O(n)` | `O(1)` | 满足进阶空间要求 | 需要准确理解两遍遍历的状态 |

**推荐选择：** 先理解前缀积数组和后缀积数组的定义，再掌握第二遍如何用一个变量代替整个后缀数组。面试中应优先写出第三种方案。

**题型识别信号：**

> 每个位置的答案由其左侧与右侧全部元素共同决定，而且不能使用除法——考虑前后缀分解。

这道题真正训练的是：**把重复计算的区间信息预处理出来，再通过滚动状态压缩辅助空间。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-41', 'LeetCode 41｜缺失的第一个正数：原地哈希与循环交换', '从辅助标记数组理解候选范围 `[1,n+1]`，再利用数字 x 与下标 x-1 的映射关系，把原数组改造成隐式哈希表。重点解释循环交换、重复值终止条件，以及为什么整体交换次数为 O(n)。', '## 一、题目描述

**题目：** 缺失的第一个正数（First Missing Positive）

**题目来源：** [LeetCode 41. 缺失的第一个正数](https://leetcode.cn/problems/first-missing-positive/)  
**题目难度：** 困难  
**所属专题：** 数组 / 原地哈希 / 索引映射 / 循环置换

给你一个未排序的整数数组 `nums`，请你找出其中没有出现的最小正整数。

**输入：**

- `nums`：未排序整数数组。
- `1 <= nums.length <= 10^5`。
- `-2^31 <= nums[i] <= 2^31 - 1`。

**输出：** 返回数组中缺失的最小正整数。

**要求：**

- 时间复杂度为 `O(n)`。
- 额外空间复杂度为 `O(1)`。

**示例：**

```text
输入：nums = [1,2,0]
输出：3
解释：正整数 1 和 2 都出现了，因此最小缺失正整数是 3。
```

```text
输入：nums = [3,4,-1,1]
输出：2
解释：1 出现了，但 2 没有出现。
```

```text
输入：nums = [7,8,9,11,12]
输出：1
解释：从 1 开始就缺失，因此答案是 1。
```

**容易误解的地方：**

1. 题目寻找的是最小的正整数，不是数组中缺失的任意整数。
2. 负数、0 和大于 `n` 的数都不可能成为 `[1,n]` 范围内的答案候选。
3. 长度为 `n` 的数组，其最小缺失正整数一定在 `[1,n+1]`。
4. 排序虽然能解决问题，但 `O(n log n)` 不满足题目要求的线性时间。
5. 原地哈希不是建立真正的 `HashMap`，而是利用数组下标与数值之间的对应关系存储存在性。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 `nums` | 期望输出 | 测试目的 |
|---|---|---:|---|
| B01 | `[1,2,0]` | `3` | 官方样例一 |
| B02 | `[3,4,-1,1]` | `2` | 官方样例二 |
| B03 | `[7,8,9,11,12]` | `1` | 官方样例三 |
| B04 | `[1]` | `2` | 单元素且包含 1 |
| B05 | `[2]` | `1` | 单元素且缺少 1 |
| B06 | `[1,1]` | `2` | 重复元素 |
| B07 | `[2,2,2,2]` | `1` | 多个重复值 |
| B08 | `[-1,-2,0]` | `1` | 全部非正数 |
| B09 | `[1,2,3,4]` | `5` | 连续正整数全部存在 |
| B10 | `[2,3,4,5,6]` | `1` | 缺失值位于最小端 |
| B11 | `[3,1,2,5]` | `4` | 中间位置缺失 |
| B12 | `[100000,-100000,1,2]` | `3` | 超出有效范围的数 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 数值位于有效范围 | `[3,1,2]` | 数值 `x` 应尝试放到下标 `x-1` |
| 数值小于等于 0 | `[-1,0,2]` | 负数和 0 不参与位置映射 |
| 数值大于 n | `[1,2,9]` | 超出范围的数直接忽略 |
| 存在重复元素 | `[1,1,2]` | 目标位置已经存有相同值时停止交换 |
| 所有 1 到 n 都存在 | `[3,1,2]` | 最终返回 `n+1` |
| 最小正数就是 1 | `[2,3,4]` | 下标 0 不匹配，返回 1 |
| 中间某个数缺失 | `[3,4,-1,1]` | 首个位置不匹配处就是答案 |

### 2.3 数值与下标的对应关系

对于长度为 `n` 的数组，我们只关心：

\\[
1 \\le x \\le n
\\]

因为：

- 负数和 0 不是正整数答案；
- 大于 `n` 的数不可能影响 `[1,n]` 中最小缺失正整数；
- 如果 `1` 到 `n` 全部出现，答案必然是 `n+1`。

因此可以建立映射：

\\[
数字\\ x \\longleftrightarrow 下标\\ x-1
\\]

理想状态：

```text
下标：  0  1  2  3
数值：  1  2  3  4
```

遍历结束后，第一个满足 `nums[i] != i + 1` 的位置，其对应的正整数 `i+1` 就是缺失值。

## 三、解法一：辅助标记数组（空间换时间）

### 3.1 核心思想

先不考虑 `O(1)` 额外空间的要求。

由于长度为 `n` 的数组，答案一定在 `[1,n+1]`，我们可以创建一个长度为 `n+2` 的布尔标记数组：

- `present[x] = true` 表示正整数 `x` 在原数组中出现过；
- 只记录 `1 <= x <= n+1` 的数；
- 从 1 开始寻找第一个没有被标记的正整数。

这相当于用一个额外数组充当简化版哈希表。

### 3.2 执行步骤

1. 计算数组长度 `n`。
2. 创建长度为 `n+2` 的标记数组 `present`。
3. 遍历原数组，只记录 `[1,n+1]` 范围内的正整数。
4. 从 1 开始检查 `present`。
5. 遇到第一个未标记的数字就返回。
6. 如果 1 到 n 全部存在，则返回 `n+1`。

### 3.3 手工推演

输入：`nums = [3,4,-1,1]`，`n=4`。

创建标记数组，关注数字 1 到 5：

| 原数组元素 | 是否在 `[1,5]` | 标记操作 |
|---:|---|---|
| 3 | 是 | `present[3] = true` |
| 4 | 是 | `present[4] = true` |
| -1 | 否 | 忽略 |
| 1 | 是 | `present[1] = true` |

此时：

```text
数字：     1      2      3      4      5
present： true   false  true   true   false
```

从 1 开始检查：

- 1 已存在；
- 2 不存在。

因此返回 2。

### 3.4 正确性依据

长度为 `n` 的数组最多包含 `n` 个不同元素，因此 `[1,n+1]` 中至少有一个正整数没有出现。

标记数组准确记录了每个候选正整数是否在原数组中出现。按从小到大的顺序检查时，第一个未标记的数字就是最小缺失正整数。

因此算法结果正确。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>
#include <string.h>

int firstMissingPositive(int* nums, int numsSize) {
    int n = numsSize;
    int* present = (int*)calloc(n + 2, sizeof(int));

    // 只记录可能成为答案候选的正整数
    for (int i = 0; i < n; i++) {
        if (nums[i] >= 1 && nums[i] <= n + 1) {
            present[nums[i]] = 1;
        }
    }

    // 从 1 开始寻找第一个没有出现的正整数
    for (int x = 1; x <= n + 1; x++) {
        if (!present[x]) {
            free(present);
            return x;
        }
    }

    free(present);
    return n + 1;
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    int firstMissingPositive(vector<int>& nums) {
        int n = (int)nums.size();
        vector<bool> present(n + 2, false);

        // 将范围内的正整数映射到标记数组
        for (int x : nums) {
            if (x >= 1 && x <= n + 1) {
                present[x] = true;
            }
        }

        // 第一个未标记的正整数就是答案
        for (int x = 1; x <= n + 1; x++) {
            if (!present[x]) {
                return x;
            }
        }

        return n + 1;
    }
};
```

```java
class Solution {
    public int firstMissingPositive(int[] nums) {
        int n = nums.length;
        boolean[] present = new boolean[n + 2];

        // 只记录 1 到 n+1 范围内的正整数
        for (int x : nums) {
            if (x >= 1 && x <= n + 1) {
                present[x] = true;
            }
        }

        // 从小到大检查，首个未标记的数就是答案
        for (int x = 1; x <= n + 1; x++) {
            if (!present[x]) {
                return x;
            }
        }

        return n + 1;
    }
}
```

```python
from typing import List

class Solution:
    def firstMissingPositive(self, nums: List[int]) -> int:
        n = len(nums)
        present = [False] * (n + 2)

        # 将有效范围内的正整数记录到标记数组
        for x in nums:
            if 1 <= x <= n + 1:
                present[x] = True

        # 按照从小到大的顺序寻找第一个缺失值
        for x in range(1, n + 2):
            if not present[x]:
                return x

        return n + 1
```

```javascript
var firstMissingPositive = function(nums) {
    const n = nums.length;
    const present = new Uint8Array(n + 2);

    // 只标记可能影响答案的正整数
    for (const x of nums) {
        if (x >= 1 && x <= n + 1) {
            present[x] = 1;
        }
    }

    // 第一个未被标记的正整数就是最小缺失值
    for (let x = 1; x <= n + 1; x++) {
        if (present[x] === 0) {
            return x;
        }
    }

    return n + 1;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(n)`。标记数组最多遍历一次，最后寻找答案最多再遍历一次。
- **额外空间复杂度：** `O(n)`。需要长度为 `n+2` 的标记数组。
- **优点：** 逻辑简单，容易验证正确性。
- **局限：** 不满足题目要求的 `O(1)` 额外空间。

## 四、解法二：原地哈希 + 循环交换（In-place Hashing）

### 4.1 核心思想

辅助标记数组的本质是：为数字 `x` 找一个固定位置，记录它是否存在。

但原数组本身就有 `n` 个位置，可以直接用它存储这些信息。

建立映射：

\\[
x \\rightarrow nums[x-1]
\\]

我们的目标是尽可能让：

```text
nums[0] = 1
nums[1] = 2
nums[2] = 3
...
nums[n-1] = n
```

遍历每个位置 `i`：

- 如果 `nums[i]` 在 `[1,n]` 范围内；
- 并且它还没有出现在自己的正确位置；
- 就把它交换到下标 `nums[i]-1`。

交换后继续检查当前位置，因为换过来的新元素也可能放错了位置。

注意重复值：如果目标位置已经保存了相同的数字，就不能继续交换，否则会在两个相同值之间无限循环。

### 4.2 执行步骤

1. 计算数组长度 `n`。
2. 从下标 0 开始遍历。
3. 对当前元素 `x = nums[i]`，判断：
   - `1 <= x <= n`；
   - `nums[x-1] != x`。
4. 两个条件同时满足时，将 `nums[i]` 与 `nums[x-1]` 交换。
5. 交换后不立即增加 `i`，继续检查当前位置的新元素。
6. 当前元素无法继续归位时，才移动到下一个下标。
7. 第二次遍历数组，寻找第一个 `nums[i] != i+1` 的位置。
8. 返回 `i+1`；如果所有位置都匹配，返回 `n+1`。

### 4.3 手工推演

输入：`nums = [3,4,-1,1]`。

初始数组：

```text
下标：  0   1   2   3
数值：  3   4  -1   1
```

**第一步：处理下标 0，当前值为 3。**

数字 3 应该放到下标 2，因此交换：

```text
[3,4,-1,1]
    ↓
[-1,4,3,1]
```

当前位置变成 -1，超出有效范围，结束当前下标处理。

**第二步：处理下标 1，当前值为 4。**

数字 4 应该放到下标 3，交换：

```text
[-1,4,3,1]
       ↓
[-1,1,3,4]
```

当前位置变成 1，数字 1 应该放到下标 0，再交换：

```text
[-1,1,3,4]
    ↓
[1,-1,3,4]
```

此时下标 1 的值为 -1，结束当前下标处理。

最终数组：

```text
[1,-1,3,4]
```

**第二遍：检查位置与数字是否匹配。**

| 下标 i | 期望值 i+1 | 实际 nums[i] | 是否匹配 |
|---:|---:|---:|---|
| 0 | 1 | 1 | 是 |
| 1 | 2 | -1 | 否 |

第一个不匹配的位置是下标 1，因此答案为 2。

### 4.4 正确性依据

交换过程始终保持一个不变量：如果某个数字 `x` 满足 `1 <= x <= n` 且它被成功放入下标 `x-1`，那么该位置就保存了正确值 `x`。

每次交换都会让当前待处理数字进入它的目标位置，或者把目标位置已有的数字换到当前位置继续处理。由于目标位置已经等于 `x` 时会停止，因此重复值不会造成无限交换。

每个有效数字最多被放入自己的目标位置一次，整体交换次数为线性级别。完成归位后：

- 若下标 `i` 的值不是 `i+1`，则正整数 `i+1` 一定缺失；
- 若所有位置都匹配，则 `1` 到 `n` 全部存在，答案为 `n+1`。

因此，第一次出现不匹配的位置所对应的正整数，就是最小缺失正整数。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
int firstMissingPositive(int* nums, int numsSize) {
    int n = numsSize;

    // 将每个有效数字 x 尽量放到下标 x-1
    for (int i = 0; i < n; i++) {
        while (nums[i] >= 1 && nums[i] <= n &&
               nums[nums[i] - 1] != nums[i]) {
            int target = nums[i] - 1;
            int temp = nums[target];

            // 交换当前数字与它应该占据的位置上的数字
            nums[target] = nums[i];
            nums[i] = temp;
        }
    }

    // 第一个位置不匹配的下标对应最小缺失正整数
    for (int i = 0; i < n; i++) {
        if (nums[i] != i + 1) {
            return i + 1;
        }
    }

    return n + 1;
}
```

```cpp
#include <vector>
#include <algorithm>
using namespace std;

class Solution {
public:
    int firstMissingPositive(vector<int>& nums) {
        int n = (int)nums.size();

        // 将数字 x 放到它对应的下标 x-1
        for (int i = 0; i < n; i++) {
            while (nums[i] >= 1 && nums[i] <= n &&
                   nums[nums[i] - 1] != nums[i]) {
                int target = nums[i] - 1;

                // 交换当前元素与目标位置的元素
                swap(nums[i], nums[target]);
            }
        }

        // 找到第一个没有放入正确数字的位置
        for (int i = 0; i < n; i++) {
            if (nums[i] != i + 1) {
                return i + 1;
            }
        }

        return n + 1;
    }
};
```

```java
class Solution {
    public int firstMissingPositive(int[] nums) {
        int n = nums.length;

        // 将有效数字 x 放到数组下标 x-1
        for (int i = 0; i < n; i++) {
            while (nums[i] >= 1 && nums[i] <= n &&
                   nums[nums[i] - 1] != nums[i]) {
                int target = nums[i] - 1;
                int temp = nums[target];

                // 交换当前数字与它对应的目标位置
                nums[target] = nums[i];
                nums[i] = temp;
            }
        }

        // 第一个不满足 nums[i] == i+1 的位置就是答案
        for (int i = 0; i < n; i++) {
            if (nums[i] != i + 1) {
                return i + 1;
            }
        }

        return n + 1;
    }
}
```

```python
from typing import List

class Solution:
    def firstMissingPositive(self, nums: List[int]) -> int:
        n = len(nums)

        # 将有效数字 x 放到它应该对应的下标 x-1
        for i in range(n):
            while 1 <= nums[i] <= n and nums[nums[i] - 1] != nums[i]:
                target = nums[i] - 1

                # 交换当前数字与目标位置上的数字
                nums[i], nums[target] = nums[target], nums[i]

        # 第一个位置与期望值不一致时，返回对应正整数
        for i in range(n):
            if nums[i] != i + 1:
                return i + 1

        return n + 1
```

```javascript
var firstMissingPositive = function(nums) {
    const n = nums.length;

    // 将有效数字 x 放到下标 x-1 对应的位置
    for (let i = 0; i < n; i++) {
        while (nums[i] >= 1 && nums[i] <= n &&
               nums[nums[i] - 1] !== nums[i]) {
            const target = nums[i] - 1;

            // 交换当前数字与目标位置上的数字
            [nums[i], nums[target]] = [nums[target], nums[i]];
        }
    }

    // 第一个不匹配的位置对应最小缺失正整数
    for (let i = 0; i < n; i++) {
        if (nums[i] !== i + 1) {
            return i + 1;
        }
    }

    return n + 1;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n)`。虽然存在嵌套 `while`，但每次有效交换都会把一个数字放入正确位置，每个位置最多被正确填充一次，因此总交换次数为 `O(n)`。
- **额外空间复杂度：** `O(1)`。只使用下标、目标位置和临时变量。
- **优点：** 同时满足线性时间与常数额外空间要求。
- **注意：** `nums[nums[i]-1] != nums[i]` 是防止重复值导致死循环的关键条件；交换后必须继续检查当前位置。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 辅助标记数组 | 用额外空间记录每个正整数是否出现 | `O(n)` | `O(n)` | 逻辑直观，易验证 | 不满足空间要求 |
| 原地哈希 + 循环交换 | 数字 x 放到下标 x-1 | `O(n)` | `O(1)` | 满足题目全部要求 | 需要仔细处理重复值和循环交换 |

**推荐选择：** 先通过标记数组理解“只需要关心 1 到 n+1”，再把标记数组的索引映射思想转移到原数组，理解为什么可以原地交换。

**题型识别信号：**

> 数组长度为 n，要求在 O(n) 时间、O(1) 额外空间内处理数值范围与下标有关的问题——考虑原地哈希、循环排序或索引映射。

这道题真正训练的是：**把数组下标当作隐式哈希表，用原数组空间保存元素的存在性信息。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-73', 'LeetCode 73｜矩阵置零：行列标记与 O(1) 空间状态压缩', '从行标记数组和列标记数组的直观方案出发，解释为什么不能边扫描边立即清零，再推导复用矩阵第一行、第一列保存标记的常数空间解法。重点分析首行首列原始状态、执行顺序与矩形矩阵边界。', '## 一、题目描述

**题目：** 矩阵置零（Set Matrix Zeroes）

**题目来源：** [LeetCode 73. 矩阵置零](https://leetcode.cn/problems/set-matrix-zeroes/)  
**题目难度：** 中等  
**所属专题：** 数组 / 二维矩阵 / 原地标记 / 空间优化

给定一个 `m x n` 的矩阵，如果一个元素为 0，则将其所在行和列的所有元素都设为 0。请使用原地算法。

**输入：**

- `matrix`：一个 `m x n` 的整数矩阵。
- `m == matrix.length`。
- `n == matrix[i].length`。
- `1 <= m,n <= 200`。
- `-2^31 <= matrix[i][j] <= 2^31 - 1`。

**输出：** 直接修改原矩阵，不需要返回新矩阵。

**示例：**

```text
输入：
matrix = [
  [1,1,1],
  [1,0,1],
  [1,1,1]
]

输出：
[
  [1,0,1],
  [0,0,0],
  [1,0,1]
]
```

```text
输入：
matrix = [
  [0,1,2,0],
  [3,4,5,2],
  [1,3,1,5]
]

输出：
[
  [0,0,0,0],
  [0,4,5,0],
  [0,3,1,0]
]
```

**容易误解的地方：**

1. 发现一个 0 后，必须将它所在的整行和整列全部置零。
2. 不能一边扫描一边立即把整行整列清零，否则新产生的 0 会被误认为原始 0。
3. 题目要求原地修改，但不代表不能使用任何辅助变量。
4. 使用第一行和第一列作为标记时，必须额外记录第一行、第一列原本是否存在 0。
5. 矩阵可能不是正方形，行数 `m` 与列数 `n` 必须分开处理。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 `matrix` | 期望输出 | 测试目的 |
|---|---|---|---|
| B01 | `[[1,1,1],[1,0,1],[1,1,1]]` | `[[1,0,1],[0,0,0],[1,0,1]]` | 官方典型样例 |
| B02 | `[[0,1,2,0],[3,4,5,2],[1,3,1,5]]` | `[[0,0,0,0],[0,4,5,0],[0,3,1,0]]` | 第一行有零 |
| B03 | `[[1,2,3],[4,5,6]]` | 原矩阵不变 | 没有零 |
| B04 | `[[0]]` | `[[0]]` | 单元素零 |
| B05 | `[[1]]` | `[[1]]` | 单元素非零 |
| B06 | `[[1,0,3]]` | `[[0,0,0]]` | 单行矩阵 |
| B07 | `[[1],[0],[3]]` | `[[0],[0],[0]]` | 单列矩阵 |
| B08 | `[[0,1],[1,1]]` | `[[0,0],[0,1]]` | 第一列有零 |
| B09 | `[[1,2,0],[4,5,6],[7,8,9]]` | `[[0,0,0],[4,5,0],[7,8,0]]` | 第一行以外的列标记 |
| B10 | `[[1,0,3],[4,5,6],[7,8,9]]` | `[[0,0,0],[4,0,6],[7,0,9]]` | 中间列置零 |
| B11 | `[[0,0],[0,0]]` | `[[0,0],[0,0]]` | 全零矩阵 |
| B12 | `[[1,2,3,4],[5,0,7,8]]` | `[[1,0,3,4],[0,0,0,0]]` | 矩形矩阵与多个标记 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 第一行原本有零 | `[[0,1],[2,3]]` | 最后必须将第一行全部置零 |
| 第一列原本有零 | `[[1,2],[0,4]]` | 最后必须将第一列全部置零 |
| 内部元素为零 | `[[1,2,3],[4,0,6],[7,8,9]]` | 使用第一行、第一列记录标记 |
| 多个零位于同一行 | `[[1,0,3,0],[4,5,6,7]]` | 同一行只需要置零一次 |
| 多个零位于同一列 | `[[1,2],[0,4],[0,6]]` | 同一列只需要置零一次 |
| 没有零 | `[[1,2],[3,4]]` | 标记扫描不能误置零 |
| 只有第一行或第一列有零 | `[[1,0],[2,3]]`、`[[1,2],[0,3]]` | 两个首行首列标志必须独立保存 |

### 2.3 为什么不能扫描时立即清零？

例如：

```text
原矩阵：
[1, 1, 1]
[1, 0, 1]
[1, 1, 1]
```

如果扫描到中间的 0 后立即清零整行整列：

```text
[1, 0, 1]
[0, 0, 0]
[1, 0, 1]
```

后续遍历又会遇到刚刚产生的 0，把它们误认为原始 0，导致不必要的行列被清零。

因此必须先记录“哪些行、哪些列需要清零”，再统一执行修改。

## 三、解法一：行标记数组 + 列标记数组

### 3.1 核心思想

最直观的方法是额外创建两个布尔数组：

- `zeroRows[i]`：第 `i` 行是否需要置零；
- `zeroCols[j]`：第 `j` 列是否需要置零。

先完整扫描原矩阵，只记录原始 0 所在的行和列。记录完成后，再扫描矩阵，根据两个标记数组统一修改元素。

这样就把“发现 0”与“执行置零”分成两个阶段，避免新产生的 0 干扰判断。

### 3.2 执行步骤

1. 获取矩阵行数 `m` 和列数 `n`。
2. 创建长度为 `m` 的 `zeroRows` 和长度为 `n` 的 `zeroCols`。
3. 第一次遍历矩阵，遇到 0 就标记对应行和列。
4. 第二次遍历矩阵：
   - 如果当前行被标记；
   - 或者当前列被标记；
   - 就将当前元素置为 0。
5. 遍历结束，矩阵完成原地修改。

### 3.3 手工推演

输入：

```text
[
  [1,2,3],
  [4,0,6],
  [7,8,9]
]
```

第一次扫描，发现下标 `(1,1)` 为 0：

```text
zeroRows = [false, true, false]
zeroCols = [false, true, false]
```

第二次扫描：

| 单元格 | 行是否标记 | 列是否标记 | 是否置零 |
|---|---|---|---|
| `(0,0)` | 否 | 否 | 否 |
| `(0,1)` | 否 | 是 | 是 |
| `(1,0)` | 是 | 否 | 是 |
| `(1,1)` | 是 | 是 | 是 |
| `(1,2)` | 是 | 否 | 是 |
| `(2,1)` | 否 | 是 | 是 |

最终矩阵：

```text
[
  [1,0,3],
  [0,0,0],
  [7,0,9]
]
```

### 3.4 正确性依据

第一次扫描只读取原始矩阵，不修改任何元素，因此记录到的行和列恰好是原矩阵中所有 0 所在的行列。

第二次扫描时，一个单元格需要置零，当且仅当它所在的行或列在第一次扫描中被标记。这与题目要求完全一致。

由于标记信息在修改前已经完整保存，后续写入的 0 不会影响判断，因此算法正确。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

void setZeroes(int** matrix, int matrixSize, int* matrixColSize) {
    int m = matrixSize;
    int n = matrixColSize[0];
    int* zeroRows = (int*)calloc(m, sizeof(int));
    int* zeroCols = (int*)calloc(n, sizeof(int));

    // 第一遍只记录原始零所在的行和列，不修改矩阵
    for (int i = 0; i < m; i++) {
        for (int j = 0; j < n; j++) {
            if (matrix[i][j] == 0) {
                zeroRows[i] = 1;
                zeroCols[j] = 1;
            }
        }
    }

    // 第二遍根据记录统一将目标行和列置零
    for (int i = 0; i < m; i++) {
        for (int j = 0; j < n; j++) {
            if (zeroRows[i] || zeroCols[j]) {
                matrix[i][j] = 0;
            }
        }
    }

    free(zeroRows);
    free(zeroCols);
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    void setZeroes(vector<vector<int>>& matrix) {
        int m = (int)matrix.size();
        int n = (int)matrix[0].size();
        vector<bool> zeroRows(m, false);
        vector<bool> zeroCols(n, false);

        // 第一遍扫描只记录原始零所在的行与列
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                if (matrix[i][j] == 0) {
                    zeroRows[i] = true;
                    zeroCols[j] = true;
                }
            }
        }

        // 第二遍根据标记统一修改矩阵
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                if (zeroRows[i] || zeroCols[j]) {
                    matrix[i][j] = 0;
                }
            }
        }
    }
};
```

```java
class Solution {
    public void setZeroes(int[][] matrix) {
        int m = matrix.length;
        int n = matrix[0].length;
        boolean[] zeroRows = new boolean[m];
        boolean[] zeroCols = new boolean[n];

        // 第一遍扫描记录所有原始零所在的行和列
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                if (matrix[i][j] == 0) {
                    zeroRows[i] = true;
                    zeroCols[j] = true;
                }
            }
        }

        // 第二遍根据行列标记执行置零操作
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                if (zeroRows[i] || zeroCols[j]) {
                    matrix[i][j] = 0;
                }
            }
        }
    }
}
```

```python
from typing import List

class Solution:
    def setZeroes(self, matrix: List[List[int]]) -> None:
        m = len(matrix)
        n = len(matrix[0])
        zero_rows = [False] * m
        zero_cols = [False] * n

        # 第一遍只记录原始零所在的行和列
        for i in range(m):
            for j in range(n):
                if matrix[i][j] == 0:
                    zero_rows[i] = True
                    zero_cols[j] = True

        # 第二遍根据记录统一修改矩阵
        for i in range(m):
            for j in range(n):
                if zero_rows[i] or zero_cols[j]:
                    matrix[i][j] = 0
```

```javascript
var setZeroes = function(matrix) {
    const m = matrix.length;
    const n = matrix[0].length;
    const zeroRows = new Array(m).fill(false);
    const zeroCols = new Array(n).fill(false);

    // 第一遍扫描记录原始零所在的行和列
    for (let i = 0; i < m; i++) {
        for (let j = 0; j < n; j++) {
            if (matrix[i][j] === 0) {
                zeroRows[i] = true;
                zeroCols[j] = true;
            }
        }
    }

    // 第二遍根据标记统一执行置零
    for (let i = 0; i < m; i++) {
        for (let j = 0; j < n; j++) {
            if (zeroRows[i] || zeroCols[j]) {
                matrix[i][j] = 0;
            }
        }
    }
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(mn)`。需要完整扫描矩阵两次。
- **额外空间复杂度：** `O(m+n)`。行标记数组需要 `O(m)`，列标记数组需要 `O(n)`。
- **优点：** 逻辑清晰，状态与矩阵数据分离，不容易写错。
- **局限：** 仍然需要与矩阵行列规模相关的辅助空间。

## 四、解法二：使用第一行和第一列作为标记（常数空间）

### 4.1 核心思想

解法一使用两个数组记录行和列是否需要置零。

但观察矩阵本身：

- 第一行有 `n` 个位置，可以用来记录每一列是否需要置零；
- 第一列有 `m` 个位置，可以用来记录每一行是否需要置零。

因此不需要额外创建 `zeroRows` 和 `zeroCols`。

不过第一行和第一列本身也可能包含原始 0。为了避免标记覆盖原始信息，需要先使用两个布尔变量记录：

- `firstRowZero`：第一行原本是否存在 0；
- `firstColZero`：第一列原本是否存在 0。

随后只使用内部区域（从下标 1 开始）记录行列标记。

### 4.2 执行步骤

1. 获取矩阵行数 `m` 和列数 `n`。
2. 单独扫描第一行，记录 `firstRowZero`。
3. 单独扫描第一列，记录 `firstColZero`。
4. 扫描内部区域 `[1,m-1] × [1,n-1]`：
   - 如果 `matrix[i][j] == 0`；
   - 将 `matrix[i][0]` 置为 0，标记第 `i` 行；
   - 将 `matrix[0][j]` 置为 0，标记第 `j` 列。
5. 根据第一列标记，将需要置零的内部行清零。
6. 根据第一行标记，将需要置零的内部列清零。
7. 如果 `firstRowZero` 为 true，将第一行全部置零。
8. 如果 `firstColZero` 为 true，将第一列全部置零。

### 4.3 手工推演

输入：

```text
[
  [1,2,3],
  [4,0,6],
  [7,8,9]
]
```

第一行和第一列原本都没有 0：

```text
firstRowZero = false
firstColZero = false
```

扫描内部区域，发现 `(1,1)` 为 0：

```text
matrix[1][0] = 0
matrix[0][1] = 0
```

此时矩阵变为：

```text
[
  [1,0,3],
  [0,0,6],
  [7,8,9]
]
```

第一列标记告诉我们第 1 行需要清零；第一行标记告诉我们第 1 列需要清零。

处理后：

```text
[
  [1,0,3],
  [0,0,0],
  [7,0,9]
]
```

最终第一行、第一列的原始标记状态均为 false，不需要额外清零。

### 4.4 正确性依据

第一行和第一列的两个布尔变量在任何标记写入之前就已记录，因此能够保留它们原始是否含零的信息。

内部区域的原始 0 会将其所在行的第一列单元格和所在列的第一行单元格置零。由于内部区域扫描完成后才执行清零，标记信息不会被提前破坏。

随后，第一列中的标记准确指出需要清零的行，第一行中的标记准确指出需要清零的列。最后根据两个独立布尔变量处理第一行和第一列。

因此，所有应该置零的行列都会被清零，且没有额外清零不相关行列，算法正确。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
void setZeroes(int** matrix, int matrixSize, int* matrixColSize) {
    int m = matrixSize;
    int n = matrixColSize[0];
    int firstRowZero = 0;
    int firstColZero = 0;

    // 先保存第一行原本是否存在零
    for (int j = 0; j < n; j++) {
        if (matrix[0][j] == 0) {
            firstRowZero = 1;
            break;
        }
    }

    // 再保存第一列原本是否存在零
    for (int i = 0; i < m; i++) {
        if (matrix[i][0] == 0) {
            firstColZero = 1;
            break;
        }
    }

    // 使用第一行和第一列记录内部区域的零标记
    for (int i = 1; i < m; i++) {
        for (int j = 1; j < n; j++) {
            if (matrix[i][j] == 0) {
                matrix[i][0] = 0;
                matrix[0][j] = 0;
            }
        }
    }

    // 根据第一列标记将对应的内部行置零
    for (int i = 1; i < m; i++) {
        if (matrix[i][0] == 0) {
            for (int j = 1; j < n; j++) matrix[i][j] = 0;
        }
    }

    // 根据第一行标记将对应的内部列置零
    for (int j = 1; j < n; j++) {
        if (matrix[0][j] == 0) {
            for (int i = 1; i < m; i++) matrix[i][j] = 0;
        }
    }

    // 最后根据原始标志决定是否清零第一行和第一列
    if (firstRowZero) {
        for (int j = 0; j < n; j++) matrix[0][j] = 0;
    }
    if (firstColZero) {
        for (int i = 0; i < m; i++) matrix[i][0] = 0;
    }
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    void setZeroes(vector<vector<int>>& matrix) {
        int m = (int)matrix.size();
        int n = (int)matrix[0].size();

        // 记录第一行和第一列原本是否存在零
        bool firstRowZero = false;
        bool firstColZero = false;

        for (int j = 0; j < n; j++) {
            if (matrix[0][j] == 0) firstRowZero = true;
        }
        for (int i = 0; i < m; i++) {
            if (matrix[i][0] == 0) firstColZero = true;
        }

        // 利用第一行和第一列保存内部区域的行列标记
        for (int i = 1; i < m; i++) {
            for (int j = 1; j < n; j++) {
                if (matrix[i][j] == 0) {
                    matrix[i][0] = 0;
                    matrix[0][j] = 0;
                }
            }
        }

        // 根据第一列标记清零对应的内部行
        for (int i = 1; i < m; i++) {
            if (matrix[i][0] == 0) {
                for (int j = 1; j < n; j++) matrix[i][j] = 0;
            }
        }

        // 根据第一行标记清零对应的内部列
        for (int j = 1; j < n; j++) {
            if (matrix[0][j] == 0) {
                for (int i = 1; i < m; i++) matrix[i][j] = 0;
            }
        }

        // 最后处理原本含零的第一行和第一列
        if (firstRowZero) {
            for (int j = 0; j < n; j++) matrix[0][j] = 0;
        }
        if (firstColZero) {
            for (int i = 0; i < m; i++) matrix[i][0] = 0;
        }
    }
};
```

```java
class Solution {
    public void setZeroes(int[][] matrix) {
        int m = matrix.length;
        int n = matrix[0].length;

        // 保存第一行与第一列原本是否含有零
        boolean firstRowZero = false;
        boolean firstColZero = false;

        for (int j = 0; j < n; j++) {
            if (matrix[0][j] == 0) firstRowZero = true;
        }
        for (int i = 0; i < m; i++) {
            if (matrix[i][0] == 0) firstColZero = true;
        }

        // 使用第一行和第一列记录内部区域的置零标记
        for (int i = 1; i < m; i++) {
            for (int j = 1; j < n; j++) {
                if (matrix[i][j] == 0) {
                    matrix[i][0] = 0;
                    matrix[0][j] = 0;
                }
            }
        }

        // 根据第一列中的标记清零对应的内部行
        for (int i = 1; i < m; i++) {
            if (matrix[i][0] == 0) {
                for (int j = 1; j < n; j++) matrix[i][j] = 0;
            }
        }

        // 根据第一行中的标记清零对应的内部列
        for (int j = 1; j < n; j++) {
            if (matrix[0][j] == 0) {
                for (int i = 1; i < m; i++) matrix[i][j] = 0;
            }
        }

        // 根据原始标志最后处理第一行和第一列
        if (firstRowZero) {
            for (int j = 0; j < n; j++) matrix[0][j] = 0;
        }
        if (firstColZero) {
            for (int i = 0; i < m; i++) matrix[i][0] = 0;
        }
    }
}
```

```python
from typing import List

class Solution:
    def setZeroes(self, matrix: List[List[int]]) -> None:
        m = len(matrix)
        n = len(matrix[0])

        # 先记录第一行和第一列原本是否存在零
        first_row_zero = any(matrix[0][j] == 0 for j in range(n))
        first_col_zero = any(matrix[i][0] == 0 for i in range(m))

        # 利用第一行和第一列标记内部区域需要清零的行与列
        for i in range(1, m):
            for j in range(1, n):
                if matrix[i][j] == 0:
                    matrix[i][0] = 0
                    matrix[0][j] = 0

        # 根据第一列标记清零对应的内部行
        for i in range(1, m):
            if matrix[i][0] == 0:
                for j in range(1, n):
                    matrix[i][j] = 0

        # 根据第一行标记清零对应的内部列
        for j in range(1, n):
            if matrix[0][j] == 0:
                for i in range(1, m):
                    matrix[i][j] = 0

        # 最后根据原始标志处理第一行和第一列
        if first_row_zero:
            matrix[0] = [0] * n
        if first_col_zero:
            for i in range(m):
                matrix[i][0] = 0
```

```javascript
var setZeroes = function(matrix) {
    const m = matrix.length;
    const n = matrix[0].length;

    // 保存第一行和第一列原本是否存在零
    let firstRowZero = false;
    let firstColZero = false;

    for (let j = 0; j < n; j++) {
        if (matrix[0][j] === 0) firstRowZero = true;
    }
    for (let i = 0; i < m; i++) {
        if (matrix[i][0] === 0) firstColZero = true;
    }

    // 使用第一行和第一列记录内部区域的行列标记
    for (let i = 1; i < m; i++) {
        for (let j = 1; j < n; j++) {
            if (matrix[i][j] === 0) {
                matrix[i][0] = 0;
                matrix[0][j] = 0;
            }
        }
    }

    // 根据第一列标记清零对应的内部行
    for (let i = 1; i < m; i++) {
        if (matrix[i][0] === 0) {
            for (let j = 1; j < n; j++) matrix[i][j] = 0;
        }
    }

    // 根据第一行标记清零对应的内部列
    for (let j = 1; j < n; j++) {
        if (matrix[0][j] === 0) {
            for (let i = 1; i < m; i++) matrix[i][j] = 0;
        }
    }

    // 最后处理原本含零的第一行和第一列
    if (firstRowZero) {
        matrix[0].fill(0);
    }
    if (firstColZero) {
        for (let i = 0; i < m; i++) matrix[i][0] = 0;
    }
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(mn)`。需要扫描内部区域并根据标记清零，整体仍为矩阵规模的线性时间。
- **额外空间复杂度：** `O(1)`。只使用两个布尔标志和少量循环变量。
- **优点：** 不创建行标记数组、列标记数组，满足常数额外空间要求。
- **注意：** 必须先保存第一行、第一列的原始状态；内部标记完成后再执行清零，顺序不能随意调换。

## 五、总结：不同解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 行标记数组 + 列标记数组 | 先记录原始零所在行列，再统一置零 | `O(mn)` | `O(m+n)` | 逻辑清楚，容易实现 | 需要额外数组 |
| 第一行 + 第一列标记 | 复用矩阵自身存储行列状态 | `O(mn)` | `O(1)` | 满足原地与常数空间要求 | 需要处理首行首列的原始状态 |

**推荐选择：** 先掌握两个标记数组的方案，确保理解“先记录、后修改”。然后再把标记数组压缩到矩阵第一行和第一列，重点掌握两个布尔变量为什么不可省略。

**题型识别信号：**

> 矩阵中某个元素会影响整行、整列，且要求原地修改——先考虑行列标记；如果要求 O(1) 额外空间，考虑复用第一行和第一列。

这道题真正训练的是：**把原本需要额外空间保存的状态，编码进输入矩阵自身，并严格安排标记与修改的执行顺序。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-54', 'LeetCode 54｜螺旋矩阵：四边界模拟与方向状态机', '从顺时针逐层遍历的直觉出发，使用 top、bottom、left、right 四个边界收缩未访问区域；再比较方向数组与 visited 标记方案。重点处理单行、单列、中心层和边界交错，证明每个元素恰好访问一次。', '## 一、题目描述

**题目：** 螺旋矩阵（Spiral Matrix）

**题目来源：** [LeetCode 54. 螺旋矩阵](https://leetcode.cn/problems/spiral-matrix/)  
**题目难度：** 中等  
**所属专题：** 数组 / 二维矩阵 / 边界模拟

给定一个 `m x n` 的矩阵 `matrix`，请按照顺时针螺旋顺序，返回矩阵中的所有元素。

**输入：**

- `matrix`：一个 `m x n` 的整数矩阵。
- `m == matrix.length`。
- `n == matrix[i].length`。
- `1 <= m,n <= 10`。
- `-100 <= matrix[i][j] <= 100`。

**输出：** 一个一维数组，保存矩阵元素的顺时针螺旋遍历结果。

**示例一：**

```text
输入：
matrix = [
  [1,2,3],
  [4,5,6],
  [7,8,9]
]

输出：[1,2,3,6,9,8,7,4,5]
```

**示例二：**

```text
输入：
matrix = [
  [1,2,3,4],
  [5,6,7,8],
  [9,10,11,12]
]

输出：[1,2,3,4,8,12,11,10,9,5,6,7]
```

**容易误解的地方：**

1. 螺旋遍历不是简单地按行或按列扫描，而是每走完一条边就改变方向。
2. 矩阵可能是长方形，不一定是正方形；必须分别维护行边界和列边界。
3. 最后一层可能只剩一行或一列，必须防止重复访问。
4. 每个矩阵元素必须恰好访问一次，不能遗漏，也不能重复。
5. 结果数组长度应当恰好为 `m * n`。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 `matrix` | 期望输出 | 测试目的 |
|---|---|---|---|
| B01 | `[[1,2,3],[4,5,6],[7,8,9]]` | `[1,2,3,6,9,8,7,4,5]` | 官方 3×3 样例 |
| B02 | `[[1,2,3,4],[5,6,7,8],[9,10,11,12]]` | `[1,2,3,4,8,12,11,10,9,5,6,7]` | 官方 3×4 样例 |
| B03 | `[[1]]` | `[1]` | 单元素矩阵 |
| B04 | `[[1,2,3,4]]` | `[1,2,3,4]` | 只有一行 |
| B05 | `[[1],[2],[3],[4]]` | `[1,2,3,4]` | 只有一列 |
| B06 | `[[1,2],[3,4]]` | `[1,2,4,3]` | 2×2 矩阵 |
| B07 | `[[1,2,3],[4,5,6]]` | `[1,2,3,6,5,4]` | 2×3 矩阵 |
| B08 | `[[1,2],[3,4],[5,6]]` | `[1,2,4,6,5,3]` | 3×2 矩阵 |
| B09 | `[[1,2,3,4,5]]` | `[1,2,3,4,5]` | 单行长矩阵 |
| B10 | `[[1],[2],[3],[4],[5]]` | `[1,2,3,4,5]` | 单列长矩阵 |
| B11 | `[[1,2,3,4],[5,6,7,8],[9,10,11,12],[13,14,15,16]]` | `[1,2,3,4,8,12,16,15,14,13,9,5,6,7,11,10]` | 偶数阶方阵 |
| B12 | `[[1,2,3],[4,5,6],[7,8,9],[10,11,12]]` | `[1,2,3,6,9,12,11,10,7,4,5,8]` | 4×3 矩阵 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 只有一行 | `[[1,2,3]]` | 只执行第一条边，不再重复遍历底边 |
| 只有一列 | `[[1],[2],[3]]` | 只执行一列，不重复访问左边界 |
| 只有一个元素 | `[[1]]` | 结果只包含一次 1 |
| 内层只剩一行 | `[[1,2,3],[4,5,6],[7,8,9]]` | 内层遍历不能重复读取中心行 |
| 内层只剩一列 | `[[1,2],[3,4],[5,6]]` | 收缩边界后不能重复读取中心列 |
| 偶数阶矩阵 | 4×4 矩阵 | 内层可能剩下 2×2，需要完整遍历 |
| 四条边界收缩 | 3×4 矩阵 | 上、右、下、左边界更新顺序正确 |
| 访问数量 | 任意合法矩阵 | 最终结果数量必须等于 `m*n` |

### 2.3 四个边界的定义

使用四个变量描述尚未访问的矩阵区域：

- `top`：当前最上方未访问行；
- `bottom`：当前最下方未访问行；
- `left`：当前最左侧未访问列；
- `right`：当前最右侧未访问列。

初始状态：

```text
top = 0
bottom = m - 1
left = 0
right = n - 1
```

每完成一条边，就将对应边界向内收缩：

```text
从左向右：遍历 top 行，然后 top++

从上向下：遍历 right 列，然后 right--

从右向左：若 top <= bottom，遍历 bottom 行，然后 bottom--

从下向上：若 left <= right，遍历 left 列，然后 left++
```

**核心不变量：** 四个边界始终围成尚未访问的矩形区域；每轮结束后，外层一圈被完整移除。

## 三、解法一：四边界模拟（Boundary Simulation）

### 3.1 核心思想

螺旋矩阵最自然的解决方式就是模拟。

想象我们从矩阵左上角出发：

1. 向右走到最右侧；
2. 向下走到最下方；
3. 向左走到最左侧；
4. 向上走回最上方；
5. 将外层走过的区域收缩掉，再重复。

关键不是记录每个元素是否访问过，而是维护一个不断缩小的矩形范围。

例如：

```text
1 → 2 → 3
        ↓
4 ← 5   6
↑       ↓
7 ← 8 ← 9
```

每一轮处理一圈，四个边界分别向内移动。

### 3.2 执行步骤

1. 获取矩阵行数 `m` 和列数 `n`。
2. 初始化四个边界：`top=0`、`bottom=m-1`、`left=0`、`right=n-1`。
3. 当 `top <= bottom` 且 `left <= right` 时，继续遍历。
4. 从左向右遍历 `top` 行，然后 `top++`。
5. 从上向下遍历 `right` 列，然后 `right--`。
6. 如果 `top <= bottom`，从右向左遍历 `bottom` 行，然后 `bottom--`。
7. 如果 `left <= right`，从下向上遍历 `left` 列，然后 `left++`。
8. 返回收集到的结果。

### 3.3 手工推演

输入：

```text
[
  [1,2,3,4],
  [5,6,7,8],
  [9,10,11,12]
]
```

初始边界：

```text
top = 0, bottom = 2
left = 0, right = 3
```

**第一圈：**

| 方向 | 访问位置 | 访问结果 | 边界变化 |
|---|---|---|---|
| 向右 | 第 0 行，列 0→3 | 1,2,3,4 | `top = 1` |
| 向下 | 第 3 列，行 1→2 | 8,12 | `right = 2` |
| 向左 | 第 2 行，列 2→0 | 11,10,9 | `bottom = 1` |
| 向上 | 第 0 列，行 1→1 | 5 | `left = 1` |

当前结果：

```text
[1,2,3,4,8,12,11,10,9,5]
```

剩余区域：

```text
[6,7]
```

**第二圈：**

```text
向右：6,7
```

最终结果：

```text
[1,2,3,4,8,12,11,10,9,5,6,7]
```

### 3.4 正确性依据

初始时，四个边界覆盖整个矩阵，且没有任何元素被访问。

每一轮按照顺时针方向依次遍历当前区域的上边、右边、下边和左边。遍历完成后，分别收缩对应边界，因此刚刚访问过的外层区域不会再次进入后续循环。

下边和左边在遍历前额外检查边界是否仍然有效，是为了处理只剩一行或一列的情况，避免重复访问。

当边界交错时，所有元素都已经被访问。由于每次只遍历当前未访问区域的边缘，且边界只向内移动，因此没有遗漏，也没有重复访问。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

int* spiralOrder(int** matrix, int matrixSize, int* matrixColSize, int* returnSize) {
    int m = matrixSize;
    int n = matrixColSize[0];
    int* result = (int*)malloc(sizeof(int) * m * n);
    int count = 0;

    // 四个边界共同描述尚未访问的矩形区域
    int top = 0, bottom = m - 1;
    int left = 0, right = n - 1;

    while (top <= bottom && left <= right) {
        // 第一条边：从左向右遍历当前最上方的行
        for (int j = left; j <= right; j++) result[count++] = matrix[top][j];
        top++;

        // 第二条边：从上向下遍历当前最右侧的列
        for (int i = top; i <= bottom; i++) result[count++] = matrix[i][right];
        right--;

        // 只有仍存在有效行时，才从右向左遍历底边
        if (top <= bottom) {
            for (int j = right; j >= left; j--) result[count++] = matrix[bottom][j];
            bottom--;
        }

        // 只有仍存在有效列时，才从下向上遍历左边
        if (left <= right) {
            for (int i = bottom; i >= top; i--) result[count++] = matrix[i][left];
            left++;
        }
    }

    *returnSize = count;
    return result;
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    vector<int> spiralOrder(vector<vector<int>>& matrix) {
        int m = (int)matrix.size();
        int n = (int)matrix[0].size();
        vector<int> result;
        result.reserve(m * n);

        // 四个边界表示当前尚未访问的矩形范围
        int top = 0, bottom = m - 1;
        int left = 0, right = n - 1;

        while (top <= bottom && left <= right) {
            // 从左向右读取当前最上方的一行
            for (int j = left; j <= right; j++) result.push_back(matrix[top][j]);
            top++;

            // 从上向下读取当前最右侧的一列
            for (int i = top; i <= bottom; i++) result.push_back(matrix[i][right]);
            right--;

            // 检查剩余行是否有效，避免重复访问
            if (top <= bottom) {
                for (int j = right; j >= left; j--) result.push_back(matrix[bottom][j]);
                bottom--;
            }

            // 检查剩余列是否有效，避免重复访问
            if (left <= right) {
                for (int i = bottom; i >= top; i--) result.push_back(matrix[i][left]);
                left++;
            }
        }

        return result;
    }
};
```

```java
import java.util.ArrayList;
import java.util.List;

class Solution {
    public List<Integer> spiralOrder(int[][] matrix) {
        int m = matrix.length;
        int n = matrix[0].length;
        List<Integer> result = new ArrayList<>(m * n);

        // 四个边界共同维护尚未访问的矩形区域
        int top = 0, bottom = m - 1;
        int left = 0, right = n - 1;

        while (top <= bottom && left <= right) {
            // 第一条边：从左向右遍历当前最上方的行
            for (int j = left; j <= right; j++) result.add(matrix[top][j]);
            top++;

            // 第二条边：从上向下遍历当前最右侧的列
            for (int i = top; i <= bottom; i++) result.add(matrix[i][right]);
            right--;

            // 仍存在有效行时，才遍历当前最下方的行
            if (top <= bottom) {
                for (int j = right; j >= left; j--) result.add(matrix[bottom][j]);
                bottom--;
            }

            // 仍存在有效列时，才遍历当前最左侧的列
            if (left <= right) {
                for (int i = bottom; i >= top; i--) result.add(matrix[i][left]);
                left++;
            }
        }

        return result;
    }
}
```

```python
from typing import List

class Solution:
    def spiralOrder(self, matrix: List[List[int]]) -> List[int]:
        m, n = len(matrix), len(matrix[0])
        result = []

        # 四个边界描述当前尚未访问的矩形区域
        top, bottom = 0, m - 1
        left, right = 0, n - 1

        while top <= bottom and left <= right:
            # 第一条边：从左向右遍历当前最上方的行
            for j in range(left, right + 1):
                result.append(matrix[top][j])
            top += 1

            # 第二条边：从上向下遍历当前最右侧的列
            for i in range(top, bottom + 1):
                result.append(matrix[i][right])
            right -= 1

            # 仍有有效行时，才从右向左遍历底边
            if top <= bottom:
                for j in range(right, left - 1, -1):
                    result.append(matrix[bottom][j])
                bottom -= 1

            # 仍有有效列时，才从下向上遍历左边
            if left <= right:
                for i in range(bottom, top - 1, -1):
                    result.append(matrix[i][left])
                left += 1

        return result
```

```javascript
var spiralOrder = function(matrix) {
    const m = matrix.length;
    const n = matrix[0].length;
    const result = [];

    // 四个边界共同维护尚未访问的矩形范围
    let top = 0, bottom = m - 1;
    let left = 0, right = n - 1;

    while (top <= bottom && left <= right) {
        // 第一条边：从左向右遍历当前最上方的行
        for (let j = left; j <= right; j++) result.push(matrix[top][j]);
        top++;

        // 第二条边：从上向下遍历当前最右侧的列
        for (let i = top; i <= bottom; i++) result.push(matrix[i][right]);
        right--;

        // 仍有有效行时，才从右向左遍历底边
        if (top <= bottom) {
            for (let j = right; j >= left; j--) result.push(matrix[bottom][j]);
            bottom--;
        }

        // 仍有有效列时，才从下向上遍历左边
        if (left <= right) {
            for (let i = bottom; i >= top; i--) result.push(matrix[i][left]);
            left++;
        }
    }

    return result;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(mn)`。每个矩阵元素恰好访问一次。
- **额外空间复杂度：** `O(1)`，不计返回结果数组。算法只使用四个边界和循环变量。
- **优点：** 不需要访问标记数组，空间开销小，直接利用矩阵几何边界。
- **关键风险：** 底边和左边必须先判断是否仍然存在，否则在单行、单列或中心区域可能重复访问。

## 四、解法二：方向数组 + visited 访问标记

### 4.1 核心思想

另一种思路是不主动收缩矩形边界，而是模拟一个“行走机器人”。

机器人从 `(0,0)` 出发，初始方向向右。每走一步：

1. 访问当前格子；
2. 尝试沿当前方向前进一步；
3. 如果下一格越界，或者已经访问过，就顺时针转向；
4. 继续前进，直到访问完 `m*n` 个元素。

用四个方向表示移动：

```text
右：(0, 1)
下：(1, 0)
左：(0,-1)
上：(-1,0)
```

使用 `visited[i][j]` 记录是否访问过当前格子。

### 4.2 执行步骤

1. 获取矩阵行数 `m`、列数 `n`。
2. 创建 `visited` 二维布尔数组。
3. 定义方向数组：右、下、左、上。
4. 初始化当前位置 `(row,col)=(0,0)`，方向编号 `dir=0`。
5. 重复 `m*n` 次：
   - 收集 `matrix[row][col]`；
   - 标记当前位置已访问；
   - 计算下一格坐标；
   - 如果下一格越界或已访问，方向顺时针旋转一次；
   - 根据新方向移动。
6. 返回结果。

### 4.3 手工推演

输入：

```text
[
  [1,2,3],
  [4,5,6],
  [7,8,9]
]
```

初始位置 `(0,0)`，方向为右。

| 步骤 | 当前坐标 | 当前值 | 下一步行为 |
|---:|---|---:|---|
| 1 | `(0,0)` | 1 | 向右 |
| 2 | `(0,1)` | 2 | 向右 |
| 3 | `(0,2)` | 3 | 右侧越界，转向下 |
| 4 | `(1,2)` | 6 | 向下 |
| 5 | `(2,2)` | 9 | 下方越界，转向左 |
| 6 | `(2,1)` | 8 | 向左 |
| 7 | `(2,0)` | 7 | 左侧越界，转向上 |
| 8 | `(1,0)` | 4 | 上方已访问，转向右 |
| 9 | `(1,1)` | 5 | 完成 |

最终结果：

```text
[1,2,3,6,9,8,7,4,5]
```

### 4.4 正确性依据

算法每一步只访问一个尚未访问的合法格子，并立即将其标记为已访问。

当下一步越界或进入已访问格子时，算法顺时针切换方向，因此不会离开矩阵，也不会重复进入已经访问过的格子。

矩阵共有 `m*n` 个元素，算法恰好执行 `m*n` 次访问；每次访问都发生在一个此前未访问的合法格子上。因此所有元素恰好访问一次，顺序由右、下、左、上的方向规则保证为顺时针螺旋顺序。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

int* spiralOrder(int** matrix, int matrixSize, int* matrixColSize, int* returnSize) {
    int m = matrixSize, n = matrixColSize[0];
    int total = m * n, count = 0;
    int* result = (int*)malloc(sizeof(int) * total);
    char* visited = (char*)calloc(total, sizeof(char));
    int dr[4] = {0, 1, 0, -1};
    int dc[4] = {1, 0, -1, 0};
    int row = 0, col = 0, dir = 0;

    for (int step = 0; step < total; step++) {
        // 收集当前格子，并记录该位置已经访问
        result[count++] = matrix[row][col];
        visited[row * n + col] = 1;

        int nextRow = row + dr[dir];
        int nextCol = col + dc[dir];

        // 下一格越界或已访问时，顺时针改变方向
        if (nextRow < 0 || nextRow >= m || nextCol < 0 || nextCol >= n ||
            visited[nextRow * n + nextCol]) {
            dir = (dir + 1) % 4;
        }

        // 沿着当前方向移动到下一格
        row += dr[dir];
        col += dc[dir];
    }

    free(visited);
    *returnSize = count;
    return result;
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    vector<int> spiralOrder(vector<vector<int>>& matrix) {
        int m = (int)matrix.size(), n = (int)matrix[0].size();
        vector<vector<bool>> visited(m, vector<bool>(n, false));
        vector<int> result;
        result.reserve(m * n);

        // 方向依次为右、下、左、上
        int dr[4] = {0, 1, 0, -1};
        int dc[4] = {1, 0, -1, 0};
        int row = 0, col = 0, dir = 0;

        for (int step = 0; step < m * n; step++) {
            // 访问当前格子并记录访问状态
            result.push_back(matrix[row][col]);
            visited[row][col] = true;

            int nextRow = row + dr[dir];
            int nextCol = col + dc[dir];

            // 越界或即将走进访问过的格子时，顺时针转向
            if (nextRow < 0 || nextRow >= m || nextCol < 0 || nextCol >= n ||
                visited[nextRow][nextCol]) {
                dir = (dir + 1) % 4;
            }

            // 按照更新后的方向前进一格
            row += dr[dir];
            col += dc[dir];
        }

        return result;
    }
};
```

```java
import java.util.ArrayList;
import java.util.List;

class Solution {
    public List<Integer> spiralOrder(int[][] matrix) {
        int m = matrix.length, n = matrix[0].length;
        boolean[][] visited = new boolean[m][n];
        List<Integer> result = new ArrayList<>(m * n);

        // 方向依次表示右、下、左、上
        int[] dr = {0, 1, 0, -1};
        int[] dc = {1, 0, -1, 0};
        int row = 0, col = 0, dir = 0;

        for (int step = 0; step < m * n; step++) {
            // 访问当前格子，并将它标记为已访问
            result.add(matrix[row][col]);
            visited[row][col] = true;

            int nextRow = row + dr[dir];
            int nextCol = col + dc[dir];

            // 越界或下一格已经访问时，顺时针旋转方向
            if (nextRow < 0 || nextRow >= m || nextCol < 0 || nextCol >= n ||
                visited[nextRow][nextCol]) {
                dir = (dir + 1) % 4;
            }

            // 按照当前方向移动到下一格
            row += dr[dir];
            col += dc[dir];
        }

        return result;
    }
}
```

```python
from typing import List

class Solution:
    def spiralOrder(self, matrix: List[List[int]]) -> List[int]:
        m, n = len(matrix), len(matrix[0])
        visited = [[False] * n for _ in range(m)]
        result = []

        # 方向依次表示右、下、左、上
        dr = [0, 1, 0, -1]
        dc = [1, 0, -1, 0]
        row, col, direction = 0, 0, 0

        for _ in range(m * n):
            # 收集当前元素，并记录当前位置已经访问
            result.append(matrix[row][col])
            visited[row][col] = True

            next_row = row + dr[direction]
            next_col = col + dc[direction]

            # 下一格越界或已访问时，顺时针切换方向
            if (next_row < 0 or next_row >= m or
                next_col < 0 or next_col >= n or
                visited[next_row][next_col]):
                direction = (direction + 1) % 4

            # 根据更新后的方向继续前进
            row += dr[direction]
            col += dc[direction]

        return result
```

```javascript
var spiralOrder = function(matrix) {
    const m = matrix.length, n = matrix[0].length;
    const visited = Array.from({ length: m }, () => Array(n).fill(false));
    const result = [];

    // 方向依次表示右、下、左、上
    const dr = [0, 1, 0, -1];
    const dc = [1, 0, -1, 0];
    let row = 0, col = 0, dir = 0;

    for (let step = 0; step < m * n; step++) {
        // 访问当前格子，并记录它已经被访问
        result.push(matrix[row][col]);
        visited[row][col] = true;

        const nextRow = row + dr[dir];
        const nextCol = col + dc[dir];

        // 越界或下一格已经访问时，顺时针旋转方向
        if (nextRow < 0 || nextRow >= m || nextCol < 0 || nextCol >= n ||
            visited[nextRow][nextCol]) {
            dir = (dir + 1) % 4;
        }

        // 沿更新后的方向移动
        row += dr[dir];
        col += dc[dir];
    }

    return result;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(mn)`。每个元素访问一次，每次只进行常数次边界判断。
- **额外空间复杂度：** `O(mn)`。需要 `visited` 二维访问标记；返回数组不计入额外空间。
- **优点：** 思路直观，容易扩展到其他方向移动、网格遍历问题。
- **局限：** 访问标记占用额外空间；本题使用四边界模拟更节省空间。

## 五、总结：两种解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 |
|---|---|---:|---:|---|---|
| 四边界模拟 | 每走完一条边就收缩对应边界 | `O(mn)` | `O(1)` | 空间最优，符合矩阵逐层结构 | 边界更新与条件判断必须严谨 |
| 方向数组 + visited | 按右下左上的方向移动，遇阻转向 | `O(mn)` | `O(mn)` | 过程直观，适合通用网格模拟 | 需要访问标记，空间开销更大 |

**推荐选择：** 面试优先使用四边界模拟。方向数组方案适合建立“状态 + 方向 + 访问标记”的网格遍历直觉。

**题型识别信号：**

> 按照指定方向逐层访问矩阵、边界不断向内收缩——考虑四边界模拟。

这道题真正训练的是：**把二维遍历过程转化为四个边界变量的状态变化，并通过不变量保证不重不漏。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-48', 'LeetCode 48｜旋转图像：坐标变换、矩阵转置与原地四元素交换', '从顺时针旋转 90 度的坐标映射 `(i,j) → (j,n-1-i)` 出发，比较辅助矩阵、转置后逐行反转、分层四元素循环交换三种方案。明确区分辅助矩阵基准方案与题目要求的原地解法。', '## 一、题目描述

**题目：** 旋转图像（Rotate Image）

**题目来源：** [LeetCode 48. 旋转图像](https://leetcode.cn/problems/rotate-image/)  
**题目难度：** 中等  
**所属专题：** 数组 / 二维矩阵 / 坐标变换 / 原地操作

给定一个 `n x n` 的二维矩阵 `matrix` 表示一幅图像，请将图像顺时针旋转 90 度。

**要求：**

- 必须在原地旋转图像；
- 直接修改输入矩阵；
- 不要使用另一个矩阵来旋转。

**输入：**

- `matrix`：一个 `n x n` 的整数矩阵。
- `n == matrix.length == matrix[i].length`。
- `1 <= n <= 20`。
- `-1000 <= matrix[i][j] <= 1000`。

**输出：** 不需要返回新矩阵，直接修改原矩阵。

**示例一：**

```text
输入：
matrix = [
  [1,2,3],
  [4,5,6],
  [7,8,9]
]

输出：
[
  [7,4,1],
  [8,5,2],
  [9,6,3]
]
```

**示例二：**

```text
输入：
matrix = [
  [5,1,9,11],
  [2,4,8,10],
  [13,3,6,7],
  [15,14,12,16]
]

输出：
[
  [15,13,2,5],
  [14,3,4,1],
  [12,6,8,9],
  [16,7,10,11]
]
```

**容易误解的地方：**

1. 题目要求原地修改，因此额外矩阵方案只能作为理解坐标变化的基准，不能作为最终符合约束的提交方案。
2. 旋转方向是顺时针 90 度，不是逆时针。
3. 矩阵是正方形，所以旋转前后行列数相同。
4. 中心元素在奇数阶矩阵中保持不动。
5. 原地四元素交换时，必须先保存一个临时值，否则覆盖后会丢失原始数据。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入 `matrix` | 期望输出 | 测试目的 |
|---|---|---|---|
| B01 | `[[1,2,3],[4,5,6],[7,8,9]]` | `[[7,4,1],[8,5,2],[9,6,3]]` | 官方 3×3 样例 |
| B02 | `[[5,1,9,11],[2,4,8,10],[13,3,6,7],[15,14,12,16]]` | `[[15,13,2,5],[14,3,4,1],[12,6,8,9],[16,7,10,11]]` | 官方 4×4 样例 |
| B03 | `[[1]]` | `[[1]]` | 单元素矩阵 |
| B04 | `[[1,2],[3,4]]` | `[[3,1],[4,2]]` | 最小非平凡矩阵 |
| B05 | `[[1,2,3],[4,5,6],[7,8,9]]` | `[[7,4,1],[8,5,2],[9,6,3]]` | 奇数阶矩阵 |
| B06 | `[[1,2,3,4],[5,6,7,8],[9,10,11,12],[13,14,15,16]]` | `[[13,9,5,1],[14,10,6,2],[15,11,7,3],[16,12,8,4]]` | 偶数阶矩阵 |
| B07 | `[[1,2,3],[4,5,6],[7,8,9]]` | 旋转后中心仍为 5 | 中心元素不移动 |
| B08 | `[[-1,2],[3,-4]]` | `[[3,-1],[-4,2]]` | 负数 |
| B09 | `[[0,1,2],[3,4,5],[6,7,8]]` | `[[6,3,0],[7,4,1],[8,5,2]]` | 包含零 |
| B10 | `[[1,2,3,4,5],[6,7,8,9,10],[11,12,13,14,15],[16,17,18,19,20],[21,22,23,24,25]]` | `[[21,16,11,6,1],[22,17,12,7,2],[23,18,13,8,3],[24,19,14,9,4],[25,20,15,10,5]]` | 5×5 多层旋转 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 单元素 | 1×1 矩阵 | 无需交换，矩阵不变 |
| 奇数阶中心 | 3×3、5×5 | 中心元素保持原位 |
| 偶数阶 | 2×2、4×4 | 不存在单独中心元素 |
| 主对角线 | 转置操作 | 对角线元素保持不动 |
| 非对角线 | 转置操作 | `(i,j)` 与 `(j,i)` 交换一次 |
| 每行反转 | 转置后 | 第一列与最后一列交换，依次向中间靠拢 |
| 四元素轮换 | 4×4 或 5×5 | 一次交换完成四个位置的循环移动 |
| 原地要求 | 任意矩阵 | 不创建与输入矩阵同规模的辅助矩阵 |

### 2.3 坐标变换公式

对于一个 `n x n` 矩阵，顺时针旋转 90 度时：

原位置：

\\[
(i,j)
\\]

新位置：

\\[
(i,j)\\rightarrow(j,n-1-i)
\\]

例如，3×3 矩阵：

```text
原坐标          新坐标

(0,0) → (0,2)
(0,1) → (1,2)
(0,2) → (2,2)

(1,0) → (0,1)
(1,1) → (1,1)
(1,2) → (2,1)

(2,0) → (0,0)
(2,1) → (1,0)
(2,2) → (2,0)
```

还可以把顺时针旋转拆解为两个简单操作：

1. 沿主对角线转置（Transpose）；
2. 将每一行反转（Reverse Each Row）。

例如：

```text
原矩阵：
1 2 3
4 5 6
7 8 9

转置：
1 4 7
2 5 8
3 6 9

每一行反转：
7 4 1
8 5 2
9 6 3
```

## 三、解法一：额外矩阵 + 坐标映射（理解基准，不满足原地要求）

### 3.1 核心思想

先忽略题目要求的原地修改约束。

根据坐标映射：

\\[
(i,j)\\rightarrow(j,n-1-i)
\\]

创建一个新的 `n x n` 矩阵 `copy`，将原矩阵每个位置的值直接写入旋转后的目标坐标。

最后再把 `copy` 复制回原矩阵。

这个方案最容易理解旋转的数学本质，但它需要 `O(n²)` 的额外空间，因此**不能作为本题最终提交方案**。

### 3.2 执行步骤

1. 获取矩阵大小 `n`。
2. 创建一个 `n x n` 的辅助矩阵 `copy`。
3. 遍历原矩阵的每个位置 `(i,j)`。
4. 将 `matrix[i][j]` 写入 `copy[j][n-1-i]`。
5. 遍历辅助矩阵，将元素复制回原矩阵。
6. 完成旋转。

### 3.3 手工推演

输入：

```text
1 2 3
4 5 6
7 8 9
```

逐行映射：

| 原坐标 | 原元素 | 目标坐标 | 写入 |
|---|---:|---|---|
| `(0,0)` | 1 | `(0,2)` | `copy[0][2] = 1` |
| `(0,1)` | 2 | `(1,2)` | `copy[1][2] = 2` |
| `(0,2)` | 3 | `(2,2)` | `copy[2][2] = 3` |
| `(1,0)` | 4 | `(0,1)` | `copy[0][1] = 4` |
| `(1,1)` | 5 | `(1,1)` | `copy[1][1] = 5` |
| `(1,2)` | 6 | `(2,1)` | `copy[2][1] = 6` |
| `(2,0)` | 7 | `(0,0)` | `copy[0][0] = 7` |
| `(2,1)` | 8 | `(1,0)` | `copy[1][0] = 8` |
| `(2,2)` | 9 | `(2,0)` | `copy[2][0] = 9` |

辅助矩阵：

```text
7 4 1
8 5 2
9 6 3
```

再复制回原矩阵即可。

### 3.4 正确性依据

坐标映射 `(i,j) → (j,n-1-i)` 是一个一一对应的坐标变换：原矩阵中每个位置都会映射到新矩阵中唯一的合法位置，且所有新位置都能被覆盖。

该映射恰好将原矩阵的上边移动到新矩阵的右边、右边移动到底边，因此对应顺时针旋转 90 度。

所有元素写入辅助矩阵后，再完整复制回原矩阵，得到题目要求的旋转结果。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

void rotate(int** matrix, int matrixSize, int* matrixColSize) {
    (void)matrixColSize;
    int n = matrixSize;
    int** copy = (int**)malloc(sizeof(int*) * n);

    // 创建辅助矩阵，用于保存旋转后的完整结果
    for (int i = 0; i < n; i++) {
        copy[i] = (int*)malloc(sizeof(int) * n);
    }

    // 原坐标 (i,j) 映射到顺时针旋转后的 (j,n-1-i)
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            copy[j][n - 1 - i] = matrix[i][j];
        }
    }

    // 将辅助矩阵复制回输入矩阵，完成修改
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) matrix[i][j] = copy[i][j];
        free(copy[i]);
    }
    free(copy);
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    void rotate(vector<vector<int>>& matrix) {
        int n = (int)matrix.size();
        vector<vector<int>> copy(n, vector<int>(n));

        // 根据坐标映射将原元素写入旋转后的目标位置
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                copy[j][n - 1 - i] = matrix[i][j];
            }
        }

        // 将辅助矩阵中的旋转结果写回原矩阵
        matrix = copy;
    }
};
```

```java
class Solution {
    public void rotate(int[][] matrix) {
        int n = matrix.length;
        int[][] copy = new int[n][n];

        // 按照 (i,j) -> (j,n-1-i) 的映射放置元素
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                copy[j][n - 1 - i] = matrix[i][j];
            }
        }

        // 将辅助矩阵的结果复制回原矩阵
        for (int i = 0; i < n; i++) {
            System.arraycopy(copy[i], 0, matrix[i], 0, n);
        }
    }
}
```

```python
from typing import List

class Solution:
    def rotate(self, matrix: List[List[int]]) -> None:
        n = len(matrix)
        copy = [[0] * n for _ in range(n)]

        # 根据坐标映射把元素写入旋转后的目标位置
        for i in range(n):
            for j in range(n):
                copy[j][n - 1 - i] = matrix[i][j]

        # 将辅助矩阵复制回输入矩阵
        for i in range(n):
            matrix[i][:] = copy[i]
```

```javascript
var rotate = function(matrix) {
    const n = matrix.length;
    const copy = Array.from({ length: n }, () => Array(n).fill(0));

    // 按照顺时针坐标映射放置原矩阵元素
    for (let i = 0; i < n; i++) {
        for (let j = 0; j < n; j++) {
            copy[j][n - 1 - i] = matrix[i][j];
        }
    }

    // 将辅助矩阵逐行复制回输入矩阵
    for (let i = 0; i < n; i++) {
        matrix[i] = copy[i].slice();
    }
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(n²)`。需要遍历原矩阵写入辅助矩阵，再遍历一次复制回去。
- **额外空间复杂度：** `O(n²)`。需要一个完整的辅助矩阵。
- **优点：** 坐标映射直接、容易理解，适合验证旋转方向。
- **局限：** 违反题目“不使用另一个矩阵”的要求，只能作为推导基准。

## 四、解法二：矩阵转置 + 每行反转（Transpose + Reverse）

### 4.1 核心思想

直接使用坐标映射虽然正确，但如果不允许创建新矩阵，就必须在原矩阵中完成位置变化。

观察顺时针旋转的结果，可以拆成两个操作：

**第一步：矩阵转置。**

沿主对角线交换：

\\[
matrix[i][j]\\leftrightarrow matrix[j][i]
\\]

转置后，原来的行变成列。

**第二步：每一行反转。**

把每一行的左右顺序反过来，就能得到顺时针旋转 90 度的结果。

整个过程不需要额外矩阵，只使用临时变量交换元素。

### 4.2 执行步骤

1. 获取矩阵大小 `n`。
2. 遍历矩阵上三角区域（`j > i`）。
3. 交换 `matrix[i][j]` 与 `matrix[j][i]`，完成转置。
4. 对每一行使用左右双指针。
5. 当 `left < right` 时，交换两端元素。
6. 左指针右移，右指针左移。
7. 所有行反转完成，矩阵即为顺时针旋转 90 度。

### 4.3 手工推演

输入：

```text
1 2 3
4 5 6
7 8 9
```

**第一步：沿主对角线转置。**

```text
1 2 3       1 4 7
4 5 6  →    2 5 8
7 8 9       3 6 9
```

交换过程：

```text
matrix[0][1] ↔ matrix[1][0]
matrix[0][2] ↔ matrix[2][0]
matrix[1][2] ↔ matrix[2][1]
```

**第二步：逐行反转。**

```text
1 4 7       7 4 1
2 5 8  →    8 5 2
3 6 9       9 6 3
```

最终得到：

```text
7 4 1
8 5 2
9 6 3
```

### 4.4 正确性依据

转置将原位置 `(i,j)` 变为 `(j,i)`。

随后每一行反转，将新位置 `(j,i)` 变为 `(j,n-1-i)`。

合并两个变换：

\\[
(i,j)\\rightarrow(j,i)\\rightarrow(j,n-1-i)
\\]

这恰好等于顺时针旋转 90 度的坐标映射。因此，两个原地操作组合后与题目要求完全一致。

转置只交换主对角线一侧的元素，避免同一对元素交换两次；行反转也只交换左右对应位置，因此不会重复操作。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
void rotate(int** matrix, int matrixSize, int* matrixColSize) {
    (void)matrixColSize;
    int n = matrixSize;

    // 第一步：只遍历主对角线右上方，完成原地转置
    for (int i = 0; i < n; i++) {
        for (int j = i + 1; j < n; j++) {
            int temp = matrix[i][j];
            matrix[i][j] = matrix[j][i];
            matrix[j][i] = temp;
        }
    }

    // 第二步：使用左右指针反转每一行
    for (int i = 0; i < n; i++) {
        int left = 0, right = n - 1;
        while (left < right) {
            int temp = matrix[i][left];
            matrix[i][left] = matrix[i][right];
            matrix[i][right] = temp;
            left++;
            right--;
        }
    }
}
```

```cpp
#include <vector>
#include <algorithm>
using namespace std;

class Solution {
public:
    void rotate(vector<vector<int>>& matrix) {
        int n = (int)matrix.size();

        // 第一步：沿主对角线交换元素，完成矩阵转置
        for (int i = 0; i < n; i++) {
            for (int j = i + 1; j < n; j++) {
                swap(matrix[i][j], matrix[j][i]);
            }
        }

        // 第二步：逐行反转，将转置结果变为顺时针旋转
        for (int i = 0; i < n; i++) {
            reverse(matrix[i].begin(), matrix[i].end());
        }
    }
};
```

```java
class Solution {
    public void rotate(int[][] matrix) {
        int n = matrix.length;

        // 第一步：遍历主对角线右上方，完成原地转置
        for (int i = 0; i < n; i++) {
            for (int j = i + 1; j < n; j++) {
                int temp = matrix[i][j];
                matrix[i][j] = matrix[j][i];
                matrix[j][i] = temp;
            }
        }

        // 第二步：使用左右双指针反转每一行
        for (int i = 0; i < n; i++) {
            int left = 0, right = n - 1;
            while (left < right) {
                int temp = matrix[i][left];
                matrix[i][left] = matrix[i][right];
                matrix[i][right] = temp;
                left++;
                right--;
            }
        }
    }
}
```

```python
from typing import List

class Solution:
    def rotate(self, matrix: List[List[int]]) -> None:
        n = len(matrix)

        # 第一步：沿主对角线交换，完成矩阵转置
        for i in range(n):
            for j in range(i + 1, n):
                matrix[i][j], matrix[j][i] = matrix[j][i], matrix[i][j]

        # 第二步：逐行反转，得到顺时针旋转结果
        for row in matrix:
            row.reverse()
```

```javascript
var rotate = function(matrix) {
    const n = matrix.length;

    // 第一步：只交换主对角线右上方的元素，完成转置
    for (let i = 0; i < n; i++) {
        for (let j = i + 1; j < n; j++) {
            [matrix[i][j], matrix[j][i]] = [matrix[j][i], matrix[i][j]];
        }
    }

    // 第二步：使用左右双指针原地反转每一行
    for (let i = 0; i < n; i++) {
        let left = 0, right = n - 1;
        while (left < right) {
            [matrix[i][left], matrix[i][right]] = [matrix[i][right], matrix[i][left]];
            left++;
            right--;
        }
    }
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n²)`。转置遍历矩阵的一半非对角元素，逐行反转遍历所有行，总体为平方级。
- **额外空间复杂度：** `O(1)`。只使用临时变量和循环变量，不创建新矩阵。
- **优点：** 代码简洁、容易证明正确，满足题目原地要求。
- **推荐程度：** 面试首选方案。

## 五、解法三：分层四元素循环交换（Layer-by-Layer Rotation）

### 5.1 核心思想

除了“转置 + 反转”，还可以直接把每一层的四条边进行循环交换。

把矩阵看成一层一层的正方形边框：

- 最外层；
- 次外层；
- 继续向内；
- 直到中心。

对每一层，取四个对应位置：

```text
上 → 右
右 → 下
下 → 左
左 → 上
```

每次只需要一个临时变量，就能完成四个元素的循环移动。

### 5.2 执行步骤

1. 获取矩阵大小 `n`。
2. 外层循环遍历每一层：`layer = 0` 到 `n/2 - 1`。
3. 计算当前层的 `first = layer`、`last = n-1-layer`。
4. 遍历当前层上边，从 `first` 到 `last-1`。
5. 计算当前位置相对于当前层的偏移量 `offset = i-first`。
6. 保存上边元素 `top`。
7. 将左边元素移到上边。
8. 将下边元素移到左边。
9. 将右边元素移到下边。
10. 将保存的 `top` 放到右边。
11. 完成当前层所有位置的轮换。

### 5.3 手工推演

输入：

```text
1 2 3
4 5 6
7 8 9
```

只有一层需要旋转：

```text
layer = 0
first = 0
last = 2
```

处理上边位置 `(0,0)`：

```text
上：(0,0) = 1
右：(0,2) = 3
下：(2,2) = 9
左：(2,0) = 7
```

顺时针移动：

```text
上 ← 左：1 的位置放入 7
左 ← 下：7 的位置放入 9
下 ← 右：9 的位置放入 3
右 ← 上：3 的位置放入 1
```

得到：

```text
7 2 1
4 5 6
9 8 3
```

继续处理上边位置 `(0,1)`，对应四个位置为：

```text
上：(0,1) = 2
右：(1,2) = 6
下：(2,1) = 8
左：(1,0) = 4
```

轮换后：

```text
7 4 1
8 5 2
9 6 3
```

最终得到顺时针旋转 90 度的矩阵。

### 5.4 正确性依据

对于当前层上边的每一个位置 `(first,i)`，通过 `offset=i-first` 可以找到与之对应的右、下、左三个位置。

四个位置沿着当前层的正方形边框依次相邻，按照“左到上、上到右、右到底、下到左”的赋值顺序，恰好完成一次顺时针循环置换。

每一层只处理上边中不包含右上角的元素，避免角点被重复处理。所有层互不重叠，奇数阶矩阵中心元素不属于任何需要轮换的四元组，因此保持不变。

所有外层到内层的四元组都完成轮换后，矩阵整体恰好顺时针旋转 90 度。

### 5.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
void rotate(int** matrix, int matrixSize, int* matrixColSize) {
    (void)matrixColSize;
    int n = matrixSize;

    // 每次处理一层正方形边框，中心元素不需要轮换
    for (int layer = 0; layer < n / 2; layer++) {
        int first = layer;
        int last = n - 1 - layer;

        // 逐个处理当前层上边的元素，完成四位置循环交换
        for (int i = first; i < last; i++) {
            int offset = i - first;
            int top = matrix[first][i];

            // 左边移到上边，下边移到左边
            matrix[first][i] = matrix[last - offset][first];
            matrix[last - offset][first] = matrix[last][last - offset];

            // 右边移到下边，保存的上边元素移到右边
            matrix[last][last - offset] = matrix[i][last];
            matrix[i][last] = top;
        }
    }
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    void rotate(vector<vector<int>>& matrix) {
        int n = (int)matrix.size();

        // 从外层向内层处理，每层是一圈正方形边框
        for (int layer = 0; layer < n / 2; layer++) {
            int first = layer;
            int last = n - 1 - layer;

            // 当前层上边的每个位置都对应四个待轮换元素
            for (int i = first; i < last; i++) {
                int offset = i - first;
                int top = matrix[first][i];

                // 左边进入上边，下边进入左边
                matrix[first][i] = matrix[last - offset][first];
                matrix[last - offset][first] = matrix[last][last - offset];

                // 右边进入下边，原上边元素进入右边
                matrix[last][last - offset] = matrix[i][last];
                matrix[i][last] = top;
            }
        }
    }
};
```

```java
class Solution {
    public void rotate(int[][] matrix) {
        int n = matrix.length;

        // 每次处理一层边框，奇数阶矩阵的中心保持不动
        for (int layer = 0; layer < n / 2; layer++) {
            int first = layer;
            int last = n - 1 - layer;

            // 沿当前层上边逐个完成四个位置的循环交换
            for (int i = first; i < last; i++) {
                int offset = i - first;
                int top = matrix[first][i];

                // 左边元素移动到上边，下边元素移动到左边
                matrix[first][i] = matrix[last - offset][first];
                matrix[last - offset][first] = matrix[last][last - offset];

                // 右边元素移动到底边，原上边元素移动到右边
                matrix[last][last - offset] = matrix[i][last];
                matrix[i][last] = top;
            }
        }
    }
}
```

```python
from typing import List

class Solution:
    def rotate(self, matrix: List[List[int]]) -> None:
        n = len(matrix)

        # 从最外层向内层处理，中心位置不需要参与交换
        for layer in range(n // 2):
            first = layer
            last = n - 1 - layer

            # 当前层上边的每个位置对应一个四元素循环
            for i in range(first, last):
                offset = i - first
                top = matrix[first][i]

                # 左边移动到上边，下边移动到左边
                matrix[first][i] = matrix[last - offset][first]
                matrix[last - offset][first] = matrix[last][last - offset]

                # 右边移动到底边，原上边元素移动到右边
                matrix[last][last - offset] = matrix[i][last]
                matrix[i][last] = top
```

```javascript
var rotate = function(matrix) {
    const n = matrix.length;

    // 从外层向内层逐圈处理，中心元素不需要交换
    for (let layer = 0; layer < Math.floor(n / 2); layer++) {
        const first = layer;
        const last = n - 1 - layer;

        // 当前层上边的每个位置对应四个需要轮换的元素
        for (let i = first; i < last; i++) {
            const offset = i - first;
            const top = matrix[first][i];

            // 左边进入上边，下边进入左边
            matrix[first][i] = matrix[last - offset][first];
            matrix[last - offset][first] = matrix[last][last - offset];

            // 右边进入下边，原上边元素进入右边
            matrix[last][last - offset] = matrix[i][last];
            matrix[i][last] = top;
        }
    }
};
```

:::

### 5.6 复杂度分析

- **时间复杂度：** `O(n²)`。每个元素最多参与一次四元素轮换，整体处理矩阵中的常数比例元素。
- **额外空间复杂度：** `O(1)`。只使用 `layer`、`offset` 和临时变量 `top`。
- **优点：** 直接体现四个位置之间的旋转关系，满足原地要求。
- **局限：** 下标关系比转置 + 反转更复杂，手写时更容易把旋转方向或赋值顺序写反。

## 六、总结：三种解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 是否满足原地要求 | 推荐程度 |
|---|---|---:|---:|---|---|
| 辅助矩阵 + 坐标映射 | `(i,j)` 写入 `(j,n-1-i)` | `O(n²)` | `O(n²)` | 否 | 理解基准 |
| 转置 + 每行反转 | 两个简单原地操作组合 | `O(n²)` | `O(1)` | 是 | 面试首选 |
| 分层四元素交换 | 每层执行四位置循环置换 | `O(n²)` | `O(1)` | 是 | 进阶掌握 |

**推荐选择：** 先记住坐标变换公式，再理解为什么“转置 + 每行反转”能够得到同一个坐标映射。面试中优先写第二种方案，代码短、正确性容易解释。

**题型识别信号：**

> 二维矩阵要求原地旋转或翻转——先尝试坐标变换，再考虑转置、行反转、列反转或分层交换。

这道题真正训练的是：**将复杂的二维位置变化拆解成可组合的基础变换，并在原地操作中控制数据覆盖顺序。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-240', 'LeetCode 240｜搜索二维矩阵 II：逐行二分与右上角阶梯搜索', '从暴力扫描建立正确性基准，再利用每行升序进行逐行二分；最后利用行列同时有序的性质，从右上角出发，每一步排除一整行或一整列，实现 O(m+n) 时间与 O(1) 额外空间。', '## 一、题目描述

**题目：** 搜索二维矩阵 II（Search a 2D Matrix II）

**题目来源：** [LeetCode 240. 搜索二维矩阵 II](https://leetcode.cn/problems/search-a-2d-matrix-ii/)  
**题目难度：** 中等  
**所属专题：** 数组 / 二维矩阵 / 二分查找 / 单调性搜索

编写一个高效算法，在一个 `m x n` 矩阵 `matrix` 中搜索目标值 `target`。

矩阵具有以下性质：

- 每行的元素从左到右升序排列；
- 每列的元素从上到下升序排列。

如果目标值存在于矩阵中，返回 `true`；否则返回 `false`。

**输入：**

- `matrix`：一个 `m x n` 的整数矩阵。
- `target`：需要查找的目标值。
- `1 <= m,n <= 300`。
- `-10^9 <= matrix[i][j] <= 10^9`。
- `-10^9 <= target <= 10^9`。

**输出：** 布尔值，表示目标值是否存在。

**示例一：**

```text
输入：
matrix = [
  [1,4,7,11,15],
  [2,5,8,12,19],
  [3,6,9,16,22],
  [10,13,14,17,24],
  [18,21,23,26,30]
]
target = 5

输出：true
```

**示例二：**

```text
输入：
matrix = [
  [1,4,7,11,15],
  [2,5,8,12,19],
  [3,6,9,16,22],
  [10,13,14,17,24],
  [18,21,23,26,30]
]
target = 20

输出：false
```

**容易误解的地方：**

1. 每一行有序、每一列有序，但不代表把矩阵按行展开后仍然整体有序。
2. 不能直接把二维矩阵当作一个完整升序的一维数组做一次二分。
3. 从左上角开始搜索时，右边和下边都更大，无法只排除一个方向。
4. 从右上角开始时，向左变小、向下变大，可以根据比较结果排除一整行或一整列。
5. 矩阵中的值可能达到 `10^9`，Java `int` 可以安全保存，但不要把矩阵元素相加来判断大小。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入矩阵 | target | 期望输出 | 测试目的 |
|---|---|---:|---|---|
| B01 | 官方 5×5 矩阵 | 5 | `true` | 官方存在样例 |
| B02 | 官方 5×5 矩阵 | 20 | `false` | 官方不存在样例 |
| B03 | `[[1]]` | 1 | `true` | 单元素命中 |
| B04 | `[[1]]` | 2 | `false` | 单元素未命中 |
| B05 | `[[1,2,3,4]]` | 3 | `true` | 单行命中 |
| B06 | `[[1,2,3,4]]` | 5 | `false` | 单行未命中 |
| B07 | `[[1],[2],[3],[4]]` | 3 | `true` | 单列命中 |
| B08 | `[[1],[2],[3],[4]]` | 5 | `false` | 单列未命中 |
| B09 | `[[1,4,7],[2,5,8],[3,6,9]]` | 6 | `true` | 右下区域命中 |
| B10 | `[[1,4,7],[2,5,8],[3,6,9]]` | 0 | `false` | 小于矩阵最小值 |
| B11 | `[[1,4,7],[2,5,8],[3,6,9]]` | 10 | `false` | 大于矩阵最大值 |
| B12 | `[[-5,-2,0],[ -3,1,4],[2,3,8]]` | -3 | `true` | 负数与零 |
| B13 | `[[1,2,4],[2,3,5],[3,5,8]]` | 2 | `true` | 存在重复值 |
| B14 | `[[-1000000000,0],[1,1000000000]]` | 1000000000 | `true` | 整数范围边界 |

### 2.2 白盒测试

| 关键分支或状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 当前值等于目标值 | `[[1,3],[2,4]]`, target=3 | 立即返回 true |
| 当前值大于目标值 | 从右上角开始 | 当前列及其下方均不可能更小，排除当前列 |
| 当前值小于目标值 | 从右上角开始 | 当前行左侧均不可能更大，排除当前行 |
| 目标小于矩阵最小值 | target 小于左上角 | 最终返回 false |
| 目标大于矩阵最大值 | target 大于右下角 | 最终返回 false |
| 只有一行 | 1×n 矩阵 | 退化为有序数组搜索 |
| 只有一列 | m×1 矩阵 | 退化为有序数组搜索 |
| 行列均有序但整体不连续 | `[[1,4],[2,5]]` | 不能按普通一维有序数组处理 |
| 多个位置含相同值 | 行列非严格递增矩阵 | 只需找到任意一个即可返回 true |

### 2.3 为什么不能直接对整个矩阵做一次二分？

普通二分查找要求整个搜索区间具有全局有序性。

例如：

```text
1   4   7
2   5   8
3   6   9
```

每一行、每一列都升序，但是按行展开：

```text
1,4,7,2,5,8,3,6,9
```

并不是整体升序。

因此不能直接把二维矩阵映射成一个有序的一维数组进行普通二分。

不过，行内有序意味着可以对每一行分别二分；同时，行列同时有序还提供了更强的单调性，可以设计从右上角开始的阶梯搜索。

## 三、解法一：暴力遍历（Brute Force）

### 3.1 核心思想

最直接的方法是检查矩阵中的每一个元素：

- 如果当前元素等于 `target`，立即返回 `true`；
- 如果遍历完整个矩阵仍然没有找到，返回 `false`。

该方法不利用矩阵有序的性质，但它是最简单的正确性基准。

### 3.2 执行步骤

1. 获取矩阵行数 `m` 和列数 `n`。
2. 使用两层循环遍历所有单元格。
3. 比较 `matrix[i][j]` 与 `target`。
4. 相等时立即返回 `true`。
5. 遍历结束仍未命中，返回 `false`。

### 3.3 手工推演

输入：

```text
1 4 7
2 5 8
3 6 9

target = 6
```

按照行优先顺序检查：

| 访问顺序 | 坐标 | 当前值 | 与 target 比较 |
|---:|---|---:|---|
| 1 | `(0,0)` | 1 | 小于 6 |
| 2 | `(0,1)` | 4 | 小于 6 |
| 3 | `(0,2)` | 7 | 大于 6 |
| 4 | `(1,0)` | 2 | 小于 6 |
| 5 | `(1,1)` | 5 | 小于 6 |
| 6 | `(1,2)` | 8 | 大于 6 |
| 7 | `(2,0)` | 3 | 小于 6 |
| 8 | `(2,1)` | 6 | 命中 |

最终返回 `true`。

### 3.4 正确性依据

算法逐一检查矩阵中的每一个元素，没有跳过任何位置。

如果返回 `true`，则一定存在某个位置的值等于 `target`；如果完整遍历后仍未返回，则矩阵中不存在目标值。因此算法结果正确。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdbool.h>

bool searchMatrix(int** matrix, int matrixSize, int* matrixColSize, int target) {
    int m = matrixSize;
    int n = matrixColSize[0];

    // 逐行逐列检查矩阵中的每一个元素
    for (int i = 0; i < m; i++) {
        for (int j = 0; j < n; j++) {
            // 找到目标值后立即结束搜索
            if (matrix[i][j] == target) return true;
        }
    }

    return false;
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    bool searchMatrix(vector<vector<int>>& matrix, int target) {
        int m = (int)matrix.size();
        int n = (int)matrix[0].size();

        // 逐行扫描，检查当前行中的每个元素
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                // 当前元素等于目标值时即可返回
                if (matrix[i][j] == target) return true;
            }
        }

        return false;
    }
};
```

```java
class Solution {
    public boolean searchMatrix(int[][] matrix, int target) {
        int m = matrix.length;
        int n = matrix[0].length;

        // 两层循环完整检查矩阵中的所有位置
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                // 找到目标值后不需要继续遍历
                if (matrix[i][j] == target) return true;
            }
        }

        return false;
    }
}
```

```python
from typing import List

class Solution:
    def searchMatrix(self, matrix: List[List[int]], target: int) -> bool:
        m, n = len(matrix), len(matrix[0])

        # 逐行逐列检查矩阵中的每一个元素
        for i in range(m):
            for j in range(n):
                # 当前元素命中目标值时立即返回
                if matrix[i][j] == target:
                    return True

        return False
```

```javascript
var searchMatrix = function(matrix, target) {
    const m = matrix.length;
    const n = matrix[0].length;

    // 使用两层循环完整扫描二维矩阵
    for (let i = 0; i < m; i++) {
        for (let j = 0; j < n; j++) {
            // 找到目标值后立即结束搜索
            if (matrix[i][j] === target) return true;
        }
    }

    return false;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(mn)`。最坏情况下需要检查全部 `m*n` 个元素。
- **额外空间复杂度：** `O(1)`。只使用循环变量。
- **优点：** 最简单，容易实现，适合作为正确性基准。
- **局限：** 完全没有利用行列有序的性质，搜索效率不高。

## 四、解法二：逐行二分查找（Binary Search per Row）

### 4.1 核心思想

虽然整个矩阵按行展开后不一定有序，但每一行单独来看都是升序数组。

因此可以：

1. 固定一行；
2. 在这一行中执行标准二分查找；
3. 没找到就进入下一行；
4. 所有行都没有找到时返回 `false`。

这相当于把一个二维搜索问题拆成 `m` 个一维二分查找问题。

### 4.2 执行步骤

1. 获取矩阵行数 `m` 和列数 `n`。
2. 遍历每一行 `i`。
3. 对当前行初始化 `left=0`、`right=n-1`。
4. 当 `left <= right` 时，计算中点 `mid`。
5. 如果 `matrix[i][mid] == target`，返回 `true`。
6. 如果中点值小于目标值，搜索右半部分。
7. 如果中点值大于目标值，搜索左半部分。
8. 当前行没有找到时，继续下一行。
9. 所有行结束后返回 `false`。

### 4.3 手工推演

输入：

```text
1 4 7 11 15
2 5 8 12 19
3 6 9 16 22

target = 6
```

第一行 `[1,4,7,11,15]`：

```text
left=0, right=4
mid=2, value=7
7 > 6，搜索左半部分

left=0, right=1
mid=0, value=1
1 < 6，搜索右半部分

left=1, right=1
mid=1, value=4
4 < 6，left=2

left > right，第一行未找到
```

第二行 `[2,5,8,12,19]`：

```text
left=0, right=4
mid=2, value=8
8 > 6，搜索左半部分

left=0, right=1
mid=0, value=2
2 < 6，搜索右半部分

left=1, right=1
mid=1, value=5
5 < 6，搜索右半部分

left > right，第二行未找到
```

第三行 `[3,6,9,16,22]`：

```text
left=0, right=4
mid=2, value=9
9 > 6，搜索左半部分

left=0, right=1
mid=0, value=3
3 < 6，搜索右半部分

left=1, right=1
mid=1, value=6
命中
```

返回 `true`。

### 4.4 正确性依据

每一行都按照从左到右升序排列，因此标准二分查找能够正确判断目标值是否存在于当前行。

算法依次检查所有行，没有跳过任何一行。如果目标值存在于矩阵中，它必然位于某一行，而该行的二分查找一定能够找到它。

如果所有行的二分查找都失败，则目标值不在矩阵中。因此算法正确。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdbool.h>

bool searchMatrix(int** matrix, int matrixSize, int* matrixColSize, int target) {
    int m = matrixSize;
    int n = matrixColSize[0];

    // 每一行单独执行一次二分查找
    for (int i = 0; i < m; i++) {
        int left = 0, right = n - 1;

        while (left <= right) {
            int mid = left + (right - left) / 2;
            int value = matrix[i][mid];

            // 当前行命中目标值时立即返回
            if (value == target) return true;

            // 根据当前行的升序性质缩小搜索区间
            if (value < target) left = mid + 1;
            else right = mid - 1;
        }
    }

    return false;
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    bool searchMatrix(vector<vector<int>>& matrix, int target) {
        int m = (int)matrix.size();
        int n = (int)matrix[0].size();

        // 逐行处理，每一行都是独立的有序数组
        for (int i = 0; i < m; i++) {
            int left = 0, right = n - 1;

            while (left <= right) {
                int mid = left + (right - left) / 2;
                int value = matrix[i][mid];

                // 当前行找到目标值即可结束
                if (value == target) return true;

                // 利用当前行升序性质排除一半区间
                if (value < target) left = mid + 1;
                else right = mid - 1;
            }
        }

        return false;
    }
};
```

```java
class Solution {
    public boolean searchMatrix(int[][] matrix, int target) {
        int m = matrix.length;
        int n = matrix[0].length;

        // 每一行单独执行标准二分查找
        for (int i = 0; i < m; i++) {
            int left = 0, right = n - 1;

            while (left <= right) {
                int mid = left + (right - left) / 2;
                int value = matrix[i][mid];

                // 当前行命中目标值时立即返回
                if (value == target) return true;

                // 根据比较结果保留可能包含目标值的一半
                if (value < target) {
                    left = mid + 1;
                } else {
                    right = mid - 1;
                }
            }
        }

        return false;
    }
}
```

```python
from typing import List

class Solution:
    def searchMatrix(self, matrix: List[List[int]], target: int) -> bool:
        m, n = len(matrix), len(matrix[0])

        # 每一行都是有序数组，可以单独进行二分查找
        for i in range(m):
            left, right = 0, n - 1

            while left <= right:
                mid = left + (right - left) // 2
                value = matrix[i][mid]

                # 当前行找到目标值后立即返回
                if value == target:
                    return True

                # 利用升序性质排除不可能的半边区间
                if value < target:
                    left = mid + 1
                else:
                    right = mid - 1

        return False
```

```javascript
var searchMatrix = function(matrix, target) {
    const m = matrix.length;
    const n = matrix[0].length;

    // 逐行执行二分查找，行与行之间互不影响
    for (let i = 0; i < m; i++) {
        let left = 0, right = n - 1;

        while (left <= right) {
            const mid = left + Math.floor((right - left) / 2);
            const value = matrix[i][mid];

            // 当前行命中目标值时立即返回
            if (value === target) return true;

            // 根据行内升序关系缩小搜索范围
            if (value < target) left = mid + 1;
            else right = mid - 1;
        }
    }

    return false;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(m log n)`。最多对 `m` 行分别进行一次 `O(log n)` 的二分查找。
- **额外空间复杂度：** `O(1)`。只使用二分查找的边界变量。
- **优点：** 直接复用标准二分查找模板，容易理解和编码。
- **局限：** 只利用每行有序，没有充分利用列也有序这一信息。

## 五、解法三：右上角阶梯搜索（Staircase Search）

### 5.1 核心思想

题目不仅告诉我们每一行升序，还告诉我们每一列升序。

因此可以选择一个特殊起点：**右上角**。

对于当前位置 `(row,col)`：

- 它是当前行最大的元素；
- 它是当前列最小的元素。

于是比较当前值与 `target`：

**情况一：当前值大于目标值。**

```text
matrix[row][col] > target
```

因为当前值是这一列从上到下的最小值，下面的元素只会更大，所以当前列全部不可能等于目标值。

因此可以排除当前列：

```text
col--
```

**情况二：当前值小于目标值。**

```text
matrix[row][col] < target
```

因为当前值是这一行从左到右的最大值，左边的元素只会更小，所以当前行全部不可能等于目标值。

因此可以排除当前行：

```text
row++
```

**情况三：当前值等于目标值。**

直接返回 `true`。

每一步都能排除一整行或一整列，因此最多走 `m+n` 步。

### 5.2 执行步骤

1. 获取矩阵行数 `m` 和列数 `n`。
2. 从右上角开始：`row=0`、`col=n-1`。
3. 当 `row < m` 且 `col >= 0` 时循环。
4. 读取 `value = matrix[row][col]`。
5. 如果 `value == target`，返回 `true`。
6. 如果 `value > target`，左移一列：`col--`。
7. 如果 `value < target`，下移一行：`row++`。
8. 如果搜索区域被排除完毕，返回 `false`。

### 5.3 手工推演

输入：

```text
1   4   7  11  15
2   5   8  12  19
3   6   9  16  22
10 13  14  17  24
18 21  23  26  30

target = 5
```

从右上角 `(0,4)` 开始：

| 步骤 | 坐标 | 当前值 | 与目标比较 | 下一步 |
|---:|---|---:|---|---|
| 1 | `(0,4)` | 15 | 15 > 5 | 排除第 4 列，左移 |
| 2 | `(0,3)` | 11 | 11 > 5 | 排除第 3 列，左移 |
| 3 | `(0,2)` | 7 | 7 > 5 | 排除第 2 列，左移 |
| 4 | `(0,1)` | 4 | 4 < 5 | 排除第 0 行，下移 |
| 5 | `(1,1)` | 5 | 5 = 5 | 命中 |

返回 `true`。

再看不存在的目标值 `20`：

```text
从右上角开始：
15 < 20 → 下移
19 < 20 → 下移
22 > 20 → 左移
16 < 20 → 下移
17 < 20 → 下移
26 > 20 → 左移
23 > 20 → 左移
21 > 20 → 左移
18 < 20 → 下移越界
```

最终搜索区域被排除完毕，返回 `false`。

### 5.4 正确性依据

在每一步中，当前位置都位于当前未排除子矩阵的右上角。

若当前值大于目标值，因为它是当前列最小值，所以该列所有元素都大于目标值，可以安全排除整列。

若当前值小于目标值，因为它是当前行最大值，所以该行所有元素都小于目标值，可以安全排除整行。

因此，每一步删除的行或列都不可能包含目标值。若目标值存在，它不会被排除，最终必然会被访问并命中；若所有行列均被排除仍未命中，则目标值不存在。

所以算法正确。

### 5.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdbool.h>

bool searchMatrix(int** matrix, int matrixSize, int* matrixColSize, int target) {
    int m = matrixSize;
    int n = matrixColSize[0];
    int row = 0;
    int col = n - 1;

    // 从右上角开始，该位置同时是当前行最大值和当前列最小值
    while (row < m && col >= 0) {
        int value = matrix[row][col];

        // 当前值命中目标时，搜索成功
        if (value == target) return true;

        // 当前值过大时，整列都不可能包含目标值
        if (value > target) col--;
        else row++;
    }

    return false;
}
```

```cpp
#include <vector>
using namespace std;

class Solution {
public:
    bool searchMatrix(vector<vector<int>>& matrix, int target) {
        int m = (int)matrix.size();
        int n = (int)matrix[0].size();
        int row = 0, col = n - 1;

        // 从右上角出发，利用行列双向有序的性质
        while (row < m && col >= 0) {
            int value = matrix[row][col];

            // 找到目标值后立即结束
            if (value == target) return true;

            // 大于目标值排除当前列，小于目标值排除当前行
            if (value > target) col--;
            else row++;
        }

        return false;
    }
};
```

```java
class Solution {
    public boolean searchMatrix(int[][] matrix, int target) {
        int m = matrix.length;
        int n = matrix[0].length;
        int row = 0, col = n - 1;

        // 右上角同时具有当前行最大、当前列最小的性质
        while (row < m && col >= 0) {
            int value = matrix[row][col];

            // 当前元素等于目标值时，搜索成功
            if (value == target) {
                return true;
            }

            // 当前值过大就排除整列，过小就排除整行
            if (value > target) {
                col--;
            } else {
                row++;
            }
        }

        return false;
    }
}
```

```python
from typing import List

class Solution:
    def searchMatrix(self, matrix: List[List[int]], target: int) -> bool:
        m, n = len(matrix), len(matrix[0])
        row, col = 0, n - 1

        # 从右上角开始，当前值可以帮助排除一整行或一整列
        while row < m and col >= 0:
            value = matrix[row][col]

            # 当前元素等于目标值时，直接返回成功
            if value == target:
                return True

            # 大于目标值排除当前列，小于目标值排除当前行
            if value > target:
                col -= 1
            else:
                row += 1

        return False
```

```javascript
var searchMatrix = function(matrix, target) {
    const m = matrix.length;
    const n = matrix[0].length;
    let row = 0, col = n - 1;

    // 从右上角开始，利用行列同时升序的性质
    while (row < m && col >= 0) {
        const value = matrix[row][col];

        // 当前值命中目标时立即返回
        if (value === target) return true;

        // 当前值过大排除整列，过小排除整行
        if (value > target) col--;
        else row++;
    }

    return false;
};
```

:::

### 5.6 复杂度分析

- **时间复杂度：** `O(m+n)`。每次循环只会让 `row` 增加或 `col` 减少，最多向下移动 `m` 次、向左移动 `n` 次。
- **额外空间复杂度：** `O(1)`。只使用两个坐标变量和一个当前值变量。
- **优点：** 同时利用行和列的有序性，线性时间、常数空间。
- **推荐程度：** 本题最推荐的面试解法。

## 六、总结：三种解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 利用的性质 | 推荐程度 |
|---|---|---:|---:|---|---|
| 暴力遍历 | 检查所有元素 | `O(mn)` | `O(1)` | 不利用有序性 | 正确性基准 |
| 逐行二分 | 每一行独立二分 | `O(m log n)` | `O(1)` | 每行升序 | 次优方案 |
| 右上角阶梯搜索 | 大则左移，小则下移 | `O(m+n)` | `O(1)` | 行、列同时升序 | 面试首选 |

**推荐选择：** 先理解逐行二分为什么成立，再重点掌握右上角阶梯搜索。它不是普通二分，但本质仍然是利用有序性不断排除不可能区域。

**题型识别信号：**

> 二维矩阵的每一行、每一列都具有单调性——考虑从右上角或左下角出发的阶梯搜索。

这道题真正训练的是：**寻找一个能够同时利用两个维度单调性的起点，每一步排除一整行或一整列。**', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-160', 'LeetCode 160. 相交链表：长度差对齐与双指针切换', '两条链表“相交”并不是节点值相等，而是它们引用了同一个节点对象。本文从双重遍历基准方案出发，推导长度差对齐与双指针切换两种线性时间、常量空间解法，并重点解释 Java 对象引用比较、公共后缀结构和输入链表保持不变的原因。', '## 一、题目描述

**题目：** 相交链表（Intersection of Two Linked Lists）

**题目来源：** [LeetCode 160. 相交链表](https://leetcode.cn/problems/intersection-of-two-linked-lists/)  
**题目难度：** 简单  
**所属专题：** 链表 / 双指针 / 节点身份 / 路径对齐

给定两个单链表的头节点 `headA` 和 `headB`，找出并返回两个链表相交的起始节点。如果两个链表没有相交节点，返回 `null`。

这里的“相交”不是两个节点的数值相等，而是两个链表从某个位置开始**引用同一个节点对象**。一旦两个单链表共享某个节点，之后的 `next` 链路也必然完全相同，因此相交部分是公共后缀。

**输入：** 两个单链表头节点 `headA`、`headB`。设两条链表的节点数分别为 `m`、`n`，满足 `1 <= m, n <= 3 * 10^4`；节点值范围为 `1 <= Node.val <= 10^5`。

**输出：** 第一个公共节点的引用；若不存在公共节点，返回 `null`。

**官方示例一：**

```text
输入：
intersectVal = 8
listA = [4,1,8,4,5]
listB = [5,6,1,8,4,5]
skipA = 2
skipB = 3

输出：Intersected at ''8''
解释：A 从头节点到交点前有 2 个节点，B 有 3 个节点。
A 与 B 中值为 1 的节点不是同一个对象；值为 8 的节点才是共享节点。
```

**官方示例二：**

```text
输入：
intersectVal = 2
listA = [1,9,1,2,4]
listB = [3,2,4]
skipA = 3
skipB = 1

输出：Intersected at ''2''
解释：两条链表从节点 2 开始共享后缀 2 → 4。
```

**官方示例三：**

```text
输入：
intersectVal = 0
listA = [2,6,4]
listB = [1,5]
skipA = 3
skipB = 2

输出：No intersection
解释：两条链表没有共享节点，函数返回 null。
```

**自定义评测参数：** `intersectVal`、`listA`、`listB`、`skipA`、`skipB` 只用于评测系统构造链表，不会传入 `getIntersectionNode`。题目保证整个链式结构不存在环，并要求函数返回后保持原始链表结构。

**容易误解的地方：**

1. `A` 中值为 `1` 的节点与 `B` 中值为 `1` 的节点可能是两个不同对象；不能用 `a.val == b.val` 判断相交。
2. 真正的交点是节点引用相同，即 Java 中 `a == b`、Python 中 `a is b`、JavaScript 中 `a === b`。
3. 如果两个链表相交，它们从交点开始共享整个后缀，不可能在后面再次分叉。
4. 题目要求保持原链表结构，不能通过改写 `next` 来临时拼接两条链表。
5. 空链表不属于本题给定的官方长度约束，但下面实现对 `null` 头节点也能正确处理。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入结构 | 期望输出 | 测试目的 |
|---|---|---|---|
| B01 | `A: 4→1→8→4→5`，`B: 5→6→1→8→4→5`，共享节点 8 | 原节点 8 | 官方示例一 |
| B02 | `A: 1→9→1→2→4`，`B: 3→2→4`，共享节点 2 | 原节点 2 | 官方示例二，长度不同 |
| B03 | `A: 2→6→4`，`B: 1→5` | `null` | 官方无交点示例 |
| B04 | 两个头指针直接指向同一节点 | `headA` | 交点就是两个头节点 |
| B05 | 两条链表各只有一个节点，节点值相同但对象不同 | `null` | 不能按值判断 |
| B06 | A 长、B 短，二者共享尾部 | 第一个公共节点 | A 前缀较长 |
| B07 | B 长、A 短，二者共享尾部 | 第一个公共节点 | B 前缀较长 |
| B08 | 两条链表长度相同但不相交 | `null` | 等长无交点 |
| B09 | 两条链表共享最后一个节点 | 该最后节点 | 公共后缀长度为 1 |
| B10 | `A: 1A→2A`，`B: 1B→2B`；对应节点值相同但对象完全独立 | `null` | 多节点情况下仍不能按值判断相交 |

### 2.2 白盒测试

| 关键状态 / 分支 | 触发输入 | 应观察的行为 |
|---|---|---|
| 长度相等 | 两条链表长度相同 | 长度对齐阶段不移动任何一方 |
| A 更长 | `m > n` | A 指针先走 `m-n` 步 |
| B 更长 | `n > m` | B 指针先走 `n-m` 步 |
| 对齐后相遇 | 存在公共后缀 | 两指针在同一个节点对象处停止 |
| 对齐后不相交 | 无公共节点 | 两指针同步到 `null` |
| 路径切换 | 使用双指针切换法 | A 指针走完 A 后切换到 B，B 指针反之 |
| 身份比较 | 不同节点具有相同 `val` | 不能提前返回该节点 |
| 结构保持 | 任意输入 | 算法前后所有原节点的 `next` 引用不变 |

### 2.3 链表结构模型

设两条链表分别由独立前缀和公共后缀组成：

```text
headA → A1 → A2 ─┐
                 ├→ C1 → C2 → C3 → null
headB → B1 ──────┘
```

如果存在交点，公共部分一定是一个后缀。记：

- `a`：A 的独立前缀长度；
- `b`：B 的独立前缀长度；
- `c`：公共后缀长度。

则：

\\[
m=a+c,\\qquad n=b+c
\\]

交点是公共后缀的第一个节点，而不是“两个节点值相等的第一个位置”。

## 三、解法一：双重遍历（Brute Force）

### 3.1 核心思想

最直接的方法是：先固定链表 A 中的一个节点，再从链表 B 的头节点开始遍历，检查 B 中是否存在与它**完全相同的节点对象**。

如果找到了，就说明这个节点是公共节点。A 按顺序从头开始枚举，所以第一个被找到的公共节点就是相交起始节点。如果 A 的所有节点都没有在 B 中找到相同对象，则两条链表不相交。

这是最自然的基准解法，逻辑简单，适合帮助我们明确“节点身份”的含义，但重复遍历会产生较高时间开销。

### 3.2 执行步骤

1. 使用指针 `a` 从 `headA` 开始，逐个枚举 A 的节点。
2. 对当前 `a`，使用指针 `b` 从 `headB` 开始重新遍历 B。
3. 每次比较 `a` 和 `b` 是否为同一个节点对象。
4. 若相同，立即返回 `a`，因为 A 是按从头到尾的顺序枚举的。
5. 若 B 遍历结束仍未找到，则让 `a = a.next`，继续检查 A 的下一个节点。
6. 如果 A 也遍历结束，返回 `null`。

### 3.3 手工推演

以官方示例一为例：

```text
A：4 → 1 → 8 → 4 → 5
B：5 → 6 → 1 → 8 → 4 → 5
```

| 外层当前节点 | B 内层扫描过程 | 是否找到同一对象 |
|---|---|---|
| A 的 4 | B 的 5、6、1、8、4、5 | 否 |
| A 的 1 | B 的 5、6、1、8、4、5 | 否（两个值为 1 的节点不是同一对象） |
| A 的 8 | B 的 5、6、1、8 | 是 |

返回 A 中的原节点 8。注意：在比较到值为 1 的节点时，虽然数值相等，但对象地址不同，所以不能返回。

### 3.4 正确性依据

A 的外层遍历按节点顺序覆盖 A 的全部节点。对于每个 A 节点，内层遍历又覆盖 B 的全部节点，因此不会漏掉任何可能的公共节点。

如果两条链表存在交点，那么公共后缀的第一个节点必然是 A 中第一个同时出现在 B 中的节点，算法会在枚举到它时返回。若不存在交点，所有节点对都比较完成仍不会出现引用相等，算法返回 `null`。

因此，该方法能返回正确的相交起始节点。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stddef.h>

struct ListNode {
    int val;
    struct ListNode* next;
};

struct ListNode* getIntersectionNode(struct ListNode* headA, struct ListNode* headB) {
    for (struct ListNode* a = headA; a != NULL; a = a->next) {
        // 外层固定 A 的一个节点，内层从 B 头部重新扫描。
        for (struct ListNode* b = headB; b != NULL; b = b->next) {
            // 比较地址而不是 val，只有同一个节点对象才算相交。
            if (a == b) return a;
        }
    }
    return NULL;
}
```

```cpp
struct ListNode {
    int val;
    ListNode* next;
    ListNode(int x) : val(x), next(nullptr) {}
};

class Solution {
public:
    ListNode* getIntersectionNode(ListNode* headA, ListNode* headB) {
        for (ListNode* a = headA; a != nullptr; a = a->next) {
            // 对 A 的每个节点，都完整扫描一次 B。
            for (ListNode* b = headB; b != nullptr; b = b->next) {
                // 相交由对象地址决定，不能用节点值相等代替。
                if (a == b) return a;
            }
        }
        return nullptr;
    }
};
```

```java
class ListNode {
    int val;
    ListNode next;
    ListNode(int val) { this.val = val; }
}

class Solution {
    public ListNode getIntersectionNode(ListNode headA, ListNode headB) {
        for (ListNode a = headA; a != null; a = a.next) {
            // 每固定一个 A 节点，就从 B 的头节点重新开始。
            for (ListNode b = headB; b != null; b = b.next) {
                // Java 的 == 比较引用身份，符合“同一节点”的定义。
                if (a == b) return a;
            }
        }
        return null;
    }
}
```

```python
class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next

class Solution:
    def getIntersectionNode(self, headA, headB):
        a = headA
        while a is not None:
            # 对 A 的每个节点，从 B 头部重新遍历。
            b = headB
            while b is not None:
                # 使用 is 比较对象身份，不比较节点值。
                if a is b:
                    return a
                b = b.next
            a = a.next
        return None
```

```javascript
class ListNode {
    constructor(val = 0, next = null) {
        this.val = val;
        this.next = next;
    }
}

var getIntersectionNode = function(headA, headB) {
    for (let a = headA; a !== null; a = a.next) {
        // 每次固定 A 的一个对象，再遍历 B 的全部节点。
        for (let b = headB; b !== null; b = b.next) {
            // JavaScript 对象用 === 比较引用身份。
            if (a === b) return a;
        }
    }
    return null;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(m * n)`。A 的每个节点最多触发一次完整的 B 遍历。
- **额外空间复杂度：** `O(1)`。只使用两个遍历指针，没有创建集合或新链表。
- **适用场景：** 适合作为最直观的基准解法和小规模验证参考，不适合 `m`、`n` 都达到 30000 的正式提交。

## 四、解法二：长度差对齐（Length Alignment）

### 4.1 核心思想

双重遍历重复扫描 B 的问题在于：A、B 两条链表的前缀长度可能不同，但如果它们相交，那么从各自头节点到公共后缀的距离差，恰好就是两条链表总长度的差。

先分别计算两条链表的长度，再让较长链表的指针提前走过长度差。此时两个指针到尾部的剩余节点数量相同。

随后让它们同步向后移动，第一次引用相等的位置就是交点；如果没有交点，它们会同时到达 `null`。

### 4.2 执行步骤

1. 从 `headA` 遍历到 `null`，得到长度 `lenA`。
2. 从 `headB` 遍历到 `null`，得到长度 `lenB`。
3. 若 `lenA > lenB`，让 A 指针先前进 `lenA - lenB` 步。
4. 若 `lenB > lenA`，让 B 指针先前进 `lenB - lenA` 步。
5. 现在两个指针到各自尾部的剩余距离相同。
6. 同时执行 `headA = headA.next`、`headB = headB.next`。
7. 当两个引用相等时停止，返回其中任意一个；若无交点，两个引用会同时变为 `null`。

### 4.3 手工推演

以 `A: 4→1→8→4→5`、`B: 5→6→1→8→4→5` 为例：

- `lenA = 5`，`lenB = 6`。
- B 比 A 长 1 个节点，因此 B 先跳过节点 5。
- 对齐后，A 指向 4，B 指向 6；两者到公共尾部的距离相同。

| 轮次 | A 指针 | B 指针 | 是否同一节点 |
|---:|---|---|---|
| 对齐后 | 4（A 前缀） | 6（B 前缀） | 否 |
| 1 | 1（A 前缀） | 1（B 前缀） | 否，数值相同但对象不同 |
| 2 | 8（公共后缀） | 8（公共后缀） | 是，返回该节点 |

### 4.4 正确性依据

设公共后缀长度为 `c`，A、B 的独立前缀长度分别为 `a`、`b`。两条链表总长度分别为 `m=a+c`、`n=b+c`。

较长链表先走长度差后，两个指针都位于距离公共尾部相同的位置。如果两条链表相交，那么它们之后会经过完全相同的公共后缀，因此会在公共后缀起点相遇。

如果两条链表不相交，则两个指针各自沿剩余链路到达 `null`。由于剩余长度已经对齐，它们会同时到达 `null`，循环终止并返回 `null`。

整个过程只移动局部指针，没有修改任何节点的 `next`，所以输入结构保持不变。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stddef.h>

struct ListNode {
    int val;
    struct ListNode* next;
};

static size_t listLength(struct ListNode* node) {
    size_t length = 0;
    while (node != NULL) {
        length++;
        node = node->next;
    }
    return length;
}

struct ListNode* getIntersectionNode(struct ListNode* headA, struct ListNode* headB) {
    size_t lenA = listLength(headA);
    size_t lenB = listLength(headB);

    // 先让较长链表前进长度差，使两个指针到尾部的距离相同。
    while (lenA > lenB) {
        headA = headA->next;
        lenA--;
    }
    while (lenB > lenA) {
        headB = headB->next;
        lenB--;
    }

    // 对齐后同步前进，首次地址相同的位置就是交点；无交点则同时到 NULL。
    while (headA != headB) {
        headA = headA->next;
        headB = headB->next;
    }
    return headA;
}
```

```cpp
struct ListNode {
    int val;
    ListNode* next;
    ListNode(int x) : val(x), next(nullptr) {}
};

class Solution {
    int listLength(ListNode* node) {
        int length = 0;
        while (node != nullptr) {
            length++;
            node = node->next;
        }
        return length;
    }

public:
    ListNode* getIntersectionNode(ListNode* headA, ListNode* headB) {
        int lenA = listLength(headA);
        int lenB = listLength(headB);

        // 长链表先走长度差，消除两个前缀长度不同造成的偏移。
        while (lenA > lenB) {
            headA = headA->next;
            lenA--;
        }
        while (lenB > lenA) {
            headB = headB->next;
            lenB--;
        }

        // 此后两个指针到尾部的距离一致，按节点身份同步比较。
        while (headA != headB) {
            headA = headA->next;
            headB = headB->next;
        }
        return headA;
    }
};
```

```java
class ListNode {
    int val;
    ListNode next;
    ListNode(int val) { this.val = val; }
}

class Solution {
    private int listLength(ListNode node) {
        int length = 0;
        while (node != null) {
            length++;
            node = node.next;
        }
        return length;
    }

    public ListNode getIntersectionNode(ListNode headA, ListNode headB) {
        int lenA = listLength(headA);
        int lenB = listLength(headB);

        // 较长链表先跳过多出的前缀节点。
        while (lenA > lenB) {
            headA = headA.next;
            lenA--;
        }
        while (lenB > lenA) {
            headB = headB.next;
            lenB--;
        }

        // 对齐后同时移动；== 比较的是同一个节点引用。
        while (headA != headB) {
            headA = headA.next;
            headB = headB.next;
        }
        return headA;
    }
}
```

```python
class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next

class Solution:
    def _length(self, node):
        length = 0
        while node is not None:
            length += 1
            node = node.next
        return length

    def getIntersectionNode(self, headA, headB):
        len_a = self._length(headA)
        len_b = self._length(headB)

        # 较长链表先跳过长度差，令两个指针处于相同剩余距离。
        while len_a > len_b:
            headA = headA.next
            len_a -= 1
        while len_b > len_a:
            headB = headB.next
            len_b -= 1

        # is 比较节点对象身份；不相交时两个指针会同时变为 None。
        while headA is not headB:
            headA = headA.next
            headB = headB.next
        return headA
```

```javascript
class ListNode {
    constructor(val = 0, next = null) {
        this.val = val;
        this.next = next;
    }
}

var getIntersectionNode = function(headA, headB) {
    const length = (node) => {
        let count = 0;
        while (node !== null) {
            count++;
            node = node.next;
        }
        return count;
    };

    let lenA = length(headA);
    let lenB = length(headB);

    // 较长链表先移动长度差，消除两条前缀的长度偏移。
    while (lenA > lenB) {
        headA = headA.next;
        lenA--;
    }
    while (lenB > lenA) {
        headB = headB.next;
        lenB--;
    }

    // === 比较对象引用；无交点时两个指针同步到 null。
    while (headA !== headB) {
        headA = headA.next;
        headB = headB.next;
    }
    return headA;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(m+n)`。计算两个长度分别需要 `O(m)`、`O(n)`；对齐和同步扫描最多再走 `O(m+n)` 步。
- **额外空间复杂度：** `O(1)`。只使用两个指针和两个长度变量。
- **优点：** 推导直观，能清楚展示“消除前缀长度差”的思想。
- **注意：** 必须比较节点引用，不能在对齐后改成比较 `val`。

## 五、解法三：双指针切换（Two Pointers Switching）

### 5.1 核心思想

长度对齐法需要先遍历两条链表统计长度。还有一种更简洁的做法：让两个指针分别遍历两条链表，走到末尾后切换到另一条链表的头节点。

- 指针 A 的路径：`A → B`。
- 指针 B 的路径：`B → A`。

如果两条链表相交，那么两指针各自走过的总路径长度相同，并且都会进入公共后缀，最终在交点相遇。

如果两条链表不相交，它们各自走完两条链表的总长度后，都会变成 `null`，此时引用相等，循环结束。

### 5.2 执行步骤

1. 初始化 `pA = headA`、`pB = headB`。
2. 当 `pA != pB` 时继续循环。
3. 如果 `pA` 不为空，就让它走向 `pA.next`；否则将它切换到 `headB`。
4. 如果 `pB` 不为空，就让它走向 `pB.next`；否则将它切换到 `headA`。
5. 两个指针每轮各前进一步。
6. 当 `pA == pB` 时结束并返回 `pA`。该值可能是公共节点，也可能是 `null`。

### 5.3 手工推演

设 A 有 5 个节点，B 有 6 个节点，公共后缀从节点 8 开始：

```text
A：A1 → A2 ─┐
            ├→ 8 → 4 → 5 → null
B：B1 → B2 → B3 ┘
```

两个指针切换后的路径长度：

```text
pA：A1 → A2 → 8 → 4 → 5 → B1 → B2 → B3 → 8
pB：B1 → B2 → B3 → 8 → 4 → 5 → A1 → A2 → 8
```

两条路径都先走过 `A + B` 的完整长度，公共后缀部分会在相同的相对位置对齐，因此在同一个节点 8 相遇。

### 5.4 正确性依据

若存在公共后缀，设两条链表的独立前缀长度分别为 `a`、`b`，公共后缀长度为 `c`。指针 A 走完 A 再走 B，指针 B 走完 B 再走 A。它们各自经历的独立前缀总长度都是 `a+b`，随后都会经过相同的公共后缀，因此会在公共后缀起点相遇。

若不存在公共节点，则两条路径都完整经过 A 和 B 的全部节点。走完总长度 `m+n` 后，两指针同时到达 `null`，循环结束。

所以该方法既能返回公共后缀起点，也能正确识别无交点情况。算法只修改局部指针，不修改链表节点连接。

### 5.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stddef.h>

struct ListNode {
    int val;
    struct ListNode* next;
};

struct ListNode* getIntersectionNode(struct ListNode* headA, struct ListNode* headB) {
    struct ListNode* pA = headA;
    struct ListNode* pB = headB;

    // 两个指针分别走完 A+B 与 B+A，抵消长度差。
    while (pA != pB) {
        pA = (pA == NULL) ? headB : pA->next;
        pB = (pB == NULL) ? headA : pB->next;
    }
    // 相交时返回公共节点；不相交时二者同时为 NULL。
    return pA;
}
```

```cpp
struct ListNode {
    int val;
    ListNode* next;
    ListNode(int x) : val(x), next(nullptr) {}
};

class Solution {
public:
    ListNode* getIntersectionNode(ListNode* headA, ListNode* headB) {
        ListNode* pA = headA;
        ListNode* pB = headB;

        // A 指针走完 A 后切换到 B，B 指针反过来切换。
        while (pA != pB) {
            pA = (pA == nullptr) ? headB : pA->next;
            pB = (pB == nullptr) ? headA : pB->next;
        }
        // 两条路径总长度相同，首次相等即为交点或共同的 nullptr。
        return pA;
    }
};
```

```java
class ListNode {
    int val;
    ListNode next;
    ListNode(int val) { this.val = val; }
}

class Solution {
    public ListNode getIntersectionNode(ListNode headA, ListNode headB) {
        ListNode pA = headA;
        ListNode pB = headB;

        // 各走一遍对方链表，令两者累计经过的路径长度相同。
        while (pA != pB) {
            pA = (pA == null) ? headB : pA.next;
            pB = (pB == null) ? headA : pB.next;
        }
        // == 比较引用；无交点时两个引用最终同时为 null。
        return pA;
    }
}
```

```python
class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next

class Solution:
    def getIntersectionNode(self, headA, headB):
        p_a = headA
        p_b = headB

        # p_a 走完 A 后改走 B，p_b 走完 B 后改走 A。
        while p_a is not p_b:
            p_a = headB if p_a is None else p_a.next
            p_b = headA if p_b is None else p_b.next
        # 两条路径长度被补齐；相遇对象就是交点，或都是 None。
        return p_a
```

```javascript
class ListNode {
    constructor(val = 0, next = null) {
        this.val = val;
        this.next = next;
    }
}

var getIntersectionNode = function(headA, headB) {
    let pA = headA;
    let pB = headB;

    // pA 走完 A 后切到 B，pB 走完 B 后切到 A。
    while (pA !== pB) {
        pA = pA === null ? headB : pA.next;
        pB = pB === null ? headA : pB.next;
    }
    // 对象的 === 比较引用身份；无交点时返回 null。
    return pA;
};
```

:::

### 5.6 复杂度分析

- **时间复杂度：** `O(m+n)`。每个指针最多遍历两条链表各一次。
- **额外空间复杂度：** `O(1)`。只使用两个指针。
- **优点：** 不需要显式计算长度，代码短，面试中非常常见。
- **注意：** 必须在指针到达 `null` 时切换头节点，而不是在访问 `next` 之前切换。

## 六、总结：三种解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 / 推荐场景 |
|---|---|---:|---:|---|---|
| 双重遍历 | 每个 A 节点都扫描 B | `O(mn)` | `O(1)` | 最直观，适合作为基准 | 大规模输入不适用 |
| 长度差对齐 | 统计长度，先消除前缀差 | `O(m+n)` | `O(1)` | 推导清晰，容易手工验证 | 需要先遍历两次统计长度 |
| 双指针切换 | 两指针分别走 A+B、B+A | `O(m+n)` | `O(1)` | 不用计算长度，代码简洁 | 需要理解切换后路径长度为何相同 |

**面试首选：** 长度差对齐和双指针切换都满足题目的最优复杂度要求。若需要向面试官解释清楚“为什么一定能在交点相遇”，长度差对齐更容易画图；若追求实现简洁，双指针切换更常用。

**题型识别信号：** 两条单链表可能共享尾部，要求寻找第一个公共节点，并且强调节点身份时，优先考虑“长度差对齐”或“双指针切换”。

**必须记住：**

1. 链表相交判断的是节点身份，不是节点值。
2. 单链表一旦相交，后续必然共享同一个后缀。
3. 长度差对齐把两个指针放到相同剩余距离的位置。
4. 双指针切换通过遍历 `A+B` 与 `B+A` 自动抵消长度差。
5. 最优解均为 `O(m+n)` 时间、`O(1)` 额外空间，且不改变输入链表结构。', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-206', 'LeetCode 206. 反转链表：三指针迭代与递归回溯', '反转链表的本质是改变节点之间的 next 连接，而不是交换节点值。本文通过 prev、curr、nextNode 三指针逐轮推演迭代解法，再从递归深入与回溯两个阶段解释反转过程，重点梳理 Java 引用保存、旧连接断开和递归栈深度风险。', '## 一、题目描述

**题目：** 反转链表（Reverse Linked List）

**题目来源：** [LeetCode 206. 反转链表](https://leetcode.cn/problems/reverse-linked-list/)  
**题目难度：** 简单  
**所属专题：** 链表 / 指针操作 / 三指针 / 递归

给定一个单链表的头节点 `head`，请反转整个链表，并返回反转后的新头节点。

**输入：** 单链表头节点 `head`。链表节点数范围为 `0 <= n <= 5000`，节点值范围为 `-5000 <= Node.val <= 5000`。

**输出：** 反转后的链表头节点。

**官方示例一：**

```text
输入：head = [1,2,3,4,5]
输出：[5,4,3,2,1]
```

**官方示例二：**

```text
输入：head = [1,2]
输出：[2,1]
```

**官方示例三：**

```text
输入：head = []
输出：[]
```

**题目语义与容易误解的地方：**

1. 反转的是节点之间的 `next` 连接方向，不是交换节点中的 `val`。
2. 单链表没有指向前驱节点的 `prev` 字段，因此迭代时必须自己保存前驱引用。
3. 修改 `curr.next` 之前必须保存原来的后继节点，否则未处理的链表会丢失。
4. 反转后，原来的尾节点成为新头节点，原来的头节点成为新尾节点。
5. 新尾节点的 `next` 必须为 `null`，否则可能形成环或残留旧连接。
6. 递归实现会使用调用栈；节点数上限为 5000，仍需关注不同语言的栈深限制。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入链表 | 期望输出 | 测试目的 |
|---|---|---|---|
| B01 | `1→2→3→4→5` | `5→4→3→2→1` | 官方示例一 |
| B02 | `1→2` | `2→1` | 官方示例二 |
| B03 | `null` | `null` | 官方空链表 |
| B04 | `7` | `7` | 单节点 |
| B05 | `1→2→3` | `3→2→1` | 奇数节点 |
| B06 | `1→2→3→4` | `4→3→2→1` | 偶数节点 |
| B07 | `2→2→2` | `2→2→2`，但节点身份顺序反转 | 重复值不能掩盖连接错误 |
| B08 | `-5→0→8` | `8→0→-5` | 负数和零 |
| B09 | 5000 个节点，按 `0…4999` 顺序连接 | `4999…0` | 官方最大规模压力输入 |

### 2.2 白盒测试

| 关键状态 / 分支 | 触发输入 | 应观察的行为 |
|---|---|---|
| 初始前驱 | 任意输入 | `prev` 初始为 `null` |
| 保存后继 | 至少两个节点 | 修改 `curr.next` 前先保存原 `next` |
| 反向连接 | 每个非空节点 | `curr.next` 指向前驱 |
| 指针推进 | 每轮迭代 | `prev` 与 `curr` 分别推进到下一状态 |
| 迭代结束 | `curr == null` | `prev` 指向新头节点 |
| 递归出口 | 空链表、单节点 | 直接返回当前节点 |
| 递归回溯 | 至少两个节点 | `head.next.next = head` 建立反向连接 |
| 断开旧连接 | 递归回溯 | `head.next = null`，避免残留旧方向 |
| 节点完整性 | 任意输入 | 输出节点集合与输入完全相同，每个节点恰好出现一次 |

### 2.3 三指针状态模型

迭代过程中使用三个引用：

- `prev`：已经反转好的链表头节点。
- `curr`：当前等待反转连接的节点。
- `nextNode`：原链表中 `curr` 的后继，用于保存未处理部分。

```text
处理前：

null ← 1 ← 2     3 → 4 → null
       ↑         ↑
      prev      curr
                 │
                 └── nextNode = 4（当前示意轮次）

一次迭代的固定顺序：

1. nextNode = curr.next
2. curr.next = prev
3. prev = curr
4. curr = nextNode
```

必须先保存 `nextNode`，再改写 `curr.next`。这是三指针迭代能够不丢失链表剩余部分的关键。

## 三、解法一：迭代三指针（Iterative Three Pointers）

### 3.1 核心思想

从链表头部开始，每次处理一个节点，把它原本指向后继节点的连接改为指向前驱节点。

因为单链表只能从前往后访问，所以需要同时保留：

- 已经反转好的部分；
- 当前待处理节点；
- 尚未处理的后继部分。

`prev` 和 `curr` 负责维护前两部分，`nextNode` 负责保护第三部分。每轮只反转一条连接，处理完全部节点后，`prev` 就是反转后的新头节点。

### 3.2 执行步骤

1. 初始化 `prev = null`，因为反转后的新头节点没有前驱。
2. 初始化 `curr = head`，从原链表头部开始处理。
3. 当 `curr != null` 时，先保存 `nextNode = curr.next`。
4. 将 `curr.next` 改为 `prev`，反转当前节点的连接方向。
5. 将 `prev` 移动到 `curr`，表示当前节点已经处理完成。
6. 将 `curr` 移动到之前保存的 `nextNode`，继续处理原链表后缀。
7. 当 `curr == null` 时，所有节点都已经处理，返回 `prev`。

### 3.3 手工推演

输入：`1 → 2 → 3 → null`

| 轮次 | `prev` | `curr` | `nextNode` | 当前修改 |
|---:|---|---|---|---|
| 初始 | `null` | 1 | — | 尚未处理 |
| 1 | `null` | 1 | 2 | `1.next = null` |
| 2 | 1 | 2 | 3 | `2.next = 1` |
| 3 | 2 | 3 | `null` | `3.next = 2` |
| 结束 | 3 | `null` | — | 返回节点 3 |

每轮结束后的链路变化：

```text
初始：    1 → 2 → 3 → null
第 1 轮： null ← 1    2 → 3 → null
第 2 轮： null ← 1 ← 2    3 → null
第 3 轮： null ← 1 ← 2 ← 3
```

### 3.4 正确性依据

在每轮开始时，保持以下不变量：

- `prev` 指向的链表已经正确反转；
- `curr` 指向尚未处理部分的第一个节点；
- `nextNode` 能够在修改当前连接之前保存剩余链表的入口。

先保存 `curr.next`，因此后续修改当前节点的 `next` 不会丢失未处理部分。再将当前节点接到已反转链表头部，最后推进两个指针。

每轮恰好处理一个节点，循环最多执行 `n` 次。结束时 `curr == null`，全部原节点都已经进入反转部分，`prev` 指向反转后的头节点，因此返回 `prev` 正确。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stddef.h>

struct ListNode {
    int val;
    struct ListNode* next;
};

struct ListNode* reverseList(struct ListNode* head) {
    struct ListNode* prev = NULL;
    struct ListNode* curr = head;

    while (curr != NULL) {
        // 先保存原后继，避免改写 curr->next 后丢失尚未处理的链表。
        struct ListNode* nextNode = curr->next;
        curr->next = prev;

        // 当前节点已经接到反转部分的头部，推进前驱和当前指针。
        prev = curr;
        curr = nextNode;
    }
    return prev;
}
```

```cpp
struct ListNode {
    int val;
    ListNode* next;
    ListNode(int x) : val(x), next(nullptr) {}
};

class Solution {
public:
    ListNode* reverseList(ListNode* head) {
        ListNode* prev = nullptr;
        ListNode* curr = head;

        while (curr != nullptr) {
            // 暂存后继节点，确保修改 next 后仍能访问剩余部分。
            ListNode* nextNode = curr->next;
            curr->next = prev;

            // prev 指向已反转部分，curr 继续处理原链表后缀。
            prev = curr;
            curr = nextNode;
        }
        return prev;
    }
};
```

```java
class ListNode {
    int val;
    ListNode next;
    ListNode(int val) { this.val = val; }
}

class Solution {
    public ListNode reverseList(ListNode head) {
        ListNode prev = null;
        ListNode curr = head;

        while (curr != null) {
            // 先保存后继引用，否则下一步改写 next 会切断未处理部分。
            ListNode nextNode = curr.next;
            curr.next = prev;

            // 当前节点已反向连接，两个局部引用继续向原链表尾部移动。
            prev = curr;
            curr = nextNode;
        }
        return prev;
    }
}
```

```python
class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next

class Solution:
    def reverseList(self, head):
        prev = None
        curr = head

        while curr is not None:
            # 先保存后继节点，防止覆盖 next 后丢失剩余链表。
            next_node = curr.next
            curr.next = prev

            # 把当前节点纳入已反转部分，再继续处理原后继。
            prev = curr
            curr = next_node
        return prev
```

```javascript
class ListNode {
    constructor(val = 0, next = null) {
        this.val = val;
        this.next = next;
    }
}

var reverseList = function(head) {
    let prev = null;
    let curr = head;

    while (curr !== null) {
        // 先保存后继引用，避免改写 next 后丢失未处理节点。
        const nextNode = curr.next;
        curr.next = prev;

        // 当前节点完成反向连接，两个引用向原链表尾部推进。
        prev = curr;
        curr = nextNode;
    }
    return prev;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(n)`。每个节点只访问并修改一次。
- **额外空间复杂度：** `O(1)`。只使用 `prev`、`curr`、`nextNode` 三个引用。
- **优点：** 不使用递归栈，空间复杂度最优，代码执行过程容易追踪。
- **推荐：** 面试和工程实现优先使用该方法。

## 四、解法二：递归反转（Recursive Reversal）

### 4.1 核心思想

递归版本先沿着 `next` 一直深入到链表尾部，把最后一个节点作为新头节点；然后在递归回溯过程中，逐层反转相邻节点的连接。

例如：

```text
原链表：1 → 2 → 3 → null

递归深入：
reverseList(1)
  reverseList(2)
    reverseList(3)
      返回节点 3

递归回溯：
3.next = 2
2.next = null

3.next = 2
2.next = 1
1.next = null

最终：3 → 2 → 1 → null
```

关键代码：

```java
head.next.next = head;
head.next = null;
```

第一句让原后继节点指回当前节点；第二句切断当前节点原来的正向连接，避免产生环。

### 4.2 执行步骤

1. 如果 `head == null` 或 `head.next == null`，说明已经到达递归出口，直接返回 `head`。
2. 调用 `reverseList(head.next)`，先反转当前节点后面的链表。
3. 得到后缀反转后的新头节点 `newHead`。
4. 通过 `head.next.next = head`，让原后继节点指回当前节点。
5. 通过 `head.next = null`，切断当前节点原来的正向连接。
6. 返回 `newHead`，让新头节点一路传递到最外层调用。

### 4.3 手工推演

输入：`1 → 2 → 3 → null`

**递归深入阶段：**

| 调用 | 当前节点 | 下一步 |
|---|---:|---|
| 第 1 层 | 1 | 递归处理节点 2 |
| 第 2 层 | 2 | 递归处理节点 3 |
| 第 3 层 | 3 | 命中 `head.next == null`，返回节点 3 |

**递归回溯阶段：**

| 当前 `head` | 原后继 | 建立反向连接 | 断开旧连接 |
|---:|---:|---|---|
| 2 | 3 | `3.next = 2` | `2.next = null` |
| 1 | 2 | `2.next = 1` | `1.next = null` |

最终得到 `3 → 2 → 1 → null`，并返回最初由递归最深层确定的节点 3。

### 4.4 正确性依据

递归出口处，空链表或单节点链表本身就是反转结果。

假设 `reverseList(head.next)` 已经正确反转了从 `head.next` 开始的后缀。由于原链表中 `head.next` 是该后缀的第一个节点，反转后它成为后缀的尾节点。回溯时执行 `head.next.next = head`，就能把当前节点接到后缀尾部；再执行 `head.next = null`，切断旧连接。

因此，只要后缀反转正确，把当前节点接到后缀末尾后，整个链表仍然正确反转。由递归归纳可知，最终结果正确。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stddef.h>

struct ListNode {
    int val;
    struct ListNode* next;
};

struct ListNode* reverseList(struct ListNode* head) {
    // 空链表或单节点链表已经是反转结果，作为递归出口。
    if (head == NULL || head->next == NULL) return head;

    struct ListNode* newHead = reverseList(head->next);

    // 回溯时让原后继指回当前节点，再切断旧方向以避免形成环。
    head->next->next = head;
    head->next = NULL;
    return newHead;
}
```

```cpp
struct ListNode {
    int val;
    ListNode* next;
    ListNode(int x) : val(x), next(nullptr) {}
};

class Solution {
public:
    ListNode* reverseList(ListNode* head) {
        // 空节点或最后一个节点是递归基例，也是新链表头。
        if (head == nullptr || head->next == nullptr) return head;

        ListNode* newHead = reverseList(head->next);

        // 递归返回时完成当前边的反向连接，并断开原来的正向连接。
        head->next->next = head;
        head->next = nullptr;
        return newHead;
    }
};
```

```java
class ListNode {
    int val;
    ListNode next;
    ListNode(int val) { this.val = val; }
}

class Solution {
    public ListNode reverseList(ListNode head) {
        // 空链表和单节点链表无需继续递归。
        if (head == null || head.next == null) return head;

        ListNode newHead = reverseList(head.next);

        // 回溯时让后继节点指向当前节点，再清空当前节点的旧 next。
        head.next.next = head;
        head.next = null;
        return newHead;
    }
}
```

```python
import sys

# 官方节点数上限为 5000；递归版本将 Python 调用深度上限设为可覆盖该规模。
sys.setrecursionlimit(10000)

class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next

class Solution:
    def reverseList(self, head):
        # 空链表或单节点链表是递归终止条件。
        if head is None or head.next is None:
            return head

        new_head = self.reverseList(head.next)

        # 回溯时建立反向连接，并切断旧方向，防止出现环。
        head.next.next = head
        head.next = None
        return new_head
```

```javascript
class ListNode {
    constructor(val = 0, next = null) {
        this.val = val;
        this.next = next;
    }
}

var reverseList = function(head) {
    // 空链表或单节点链表已经完成反转。
    if (head === null || head.next === null) return head;

    const newHead = reverseList(head.next);

    // 递归回溯时让后继指向当前节点，并断开旧的 next 方向。
    head.next.next = head;
    head.next = null;
    return newHead;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n)`。每个节点进入一次递归调用，并在回溯时执行常数次连接操作。
- **额外空间复杂度：** `O(n)`。递归调用栈最多保存 `n` 层调用。
- **栈风险：** 本题最大节点数为 5000。C、C++、Java、JavaScript 的递归深度受运行时栈限制；Python 代码将递归上限设置为 10000，但这不意味着任意更大链表都适合递归。
- **推荐：** 理解递归回溯即可，实际提交优先使用迭代三指针版本。

## 五、总结：两种解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 优点 | 局限 / 推荐场景 |
|---|---|---:|---:|---|---|
| 迭代三指针 | 保存后继，逐条反转 `next` | `O(n)` | `O(1)` | 空间最优、状态明确 | 首选实现 |
| 递归反转 | 先到尾部，再在回溯时反向连接 | `O(n)` | `O(n)` | 体现递归与回溯关系 | 需要承担调用栈开销 |

**面试首选：** 迭代三指针。需要清楚说明为什么必须先保存 `nextNode`，以及为什么最终返回的是 `prev` 而不是原来的 `head`。

**题型识别信号：** 题目要求原地反转单链表，第一反应是“保存后继 → 改写当前 next → 推进 prev/curr”。

**必须记住：**

1. 反转的是节点连接，不是节点值。
2. 修改 `curr.next` 前必须保存原后继。
3. `prev` 始终指向已经反转好的链表头部。
4. 循环结束时 `curr == null`，`prev` 就是新头节点。
5. 递归版本要在回溯时建立反向连接，并切断旧连接，避免形成环。', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-234', 'LeetCode 234. 回文链表：快慢指针、链表反转与结构恢复', '单链表无法从尾部反向遍历。本文先用数组与对撞双指针建立直观基准，再使用快慢指针定位中点、原地反转右半段并完成比较，实现 O(n) 时间、O(1) 额外空间。特别说明奇偶长度处理、节点连接恢复以及不匹配时不能提前返回的原因。', '## 一、题目描述

**题目：** 回文链表（Palindrome Linked List）

**题目来源：** [LeetCode 234. 回文链表](https://leetcode.cn/problems/palindrome-linked-list/)  
**题目难度：** 简单  
**所属专题：** 链表 / 快慢指针 / 对撞双指针 / 链表反转

给定一个单链表的头节点 `head`，判断该链表是否为回文链表。如果从前往后读取节点值与从后往前读取节点值完全一致，返回 `true`；否则返回 `false`。

**输入：** 单链表头节点 `head`。链表节点数范围为 `1 <= n <= 10^5`，节点值范围为 `0 <= Node.val <= 9`。

**输出：** 布尔值，表示链表是否为回文链表。

**官方示例一：**

```text
输入：head = [1,2,2,1]
输出：true
解释：正序与倒序都是 1、2、2、1。
```

**官方示例二：**

```text
输入：head = [1,2]
输出：false
解释：正序为 1、2，倒序为 2、1。
```

**题目进阶：** 能否在 `O(n)` 时间复杂度和 `O(1)` 额外空间复杂度内完成判断？

**容易误解的地方：**

1. 回文判断比较的是节点值序列，不要求节点对象本身对称。
2. 单链表不能从尾节点反向访问前驱，因此不能像数组那样直接从两端向中间比较。
3. 奇数长度链表的中间节点不需要与任何节点配对。
4. 快慢指针定位中点后，可以反转后半段，使其能够从后往前访问。
5. 若采用原地反转后半段的方案，比较结束后应恢复链表连接，避免函数改变输入结构。
6. 官方最大节点数为 100000，递归方案的调用栈风险较高，因此本文重点比较数组辅助法与常量空间原地反转法。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入链表 | 期望输出 | 测试目的 |
|---|---|---|---|
| B01 | `1→2→2→1` | `true` | 官方示例一，偶数长度回文 |
| B02 | `1→2` | `false` | 官方示例二，最小非回文 |
| B03 | `1` | `true` | 单节点 |
| B04 | `1→2→3→2→1` | `true` | 奇数长度回文 |
| B05 | `1→2→3→4→1` | `false` | 奇数长度、后半不匹配 |
| B06 | `0→0` | `true` | 相同值 |
| B07 | `1→0→1` | `true` | 中间节点无需配对 |
| B08 | `1→2→2→3` | `false` | 偶数长度、末端不匹配 |
| B09 | `0→1→1→0` | `true` | 节点值边界 0 |
| B10 | 100000 个节点，前后对称 | `true` | 官方最大规模压力输入 |
| B11 | 100000 个节点，仅最后一个值与首节点不匹配 | `false` | 最大规模下的早期不匹配 |

### 2.2 白盒测试

| 关键状态 / 分支 | 触发输入 | 应观察的行为 |
|---|---|---|
| 单节点出口 | `1` | 直接返回 `true` |
| 偶数长度中点 | `1→2→2→1` | 快指针最终为 `null`，不跳过右半第一个节点 |
| 奇数长度中点 | `1→2→3→2→1` | 快指针非空，慢指针越过中间节点 |
| 后半段反转 | 至少 2 个节点 | `next` 方向被反转，节点数量不变 |
| 比较成功 | 对称位置值相等 | 两个比较指针同步前进 |
| 比较失败 | 对称位置值不同 | 记录 `false`，但仍执行结构恢复 |
| 恢复链表 | 任意输入 | 所有节点的原始 `next` 引用恢复 |
| 节点完整性 | 任意输入 | 不丢失节点、不重复连接、不形成环 |

### 2.3 奇数与偶数长度的中点定位

**偶数长度：** `1 → 2 → 2 → 1`

```text
初始：slow=1，fast=1
第 1 轮：slow=2，fast=2（原索引 2）
第 2 轮：slow=第三个节点，fast=null

此时 slow 已经指向右半段第一个节点，不需要跳过。
```

**奇数长度：** `1 → 2 → 3 → 2 → 1`

```text
初始：slow=1，fast=1
第 1 轮：slow=2，fast=3
第 2 轮：slow=3，fast=1（原尾节点）

循环结束时 fast != null，说明存在中间节点。
将 slow 前进一步，跳过中间节点 3。
```

因此，判断语句：

```java
if (fast != null) {
    slow = slow.next;
}
```

只在奇数长度时执行。

## 三、解法一：复制到数组 + 对撞双指针（Array + Two Pointers）

### 3.1 核心思想

数组可以通过下标直接访问任意位置，而单链表只能从前往后遍历。因此，先把链表中的节点值按顺序复制到数组中，就可以使用数组的左右下标进行对撞比较。

定义 `left` 指向数组开头，`right` 指向数组末尾。只要 `left < right`，就比较两个位置的值：

- 若值不相等，链表不是回文，返回 `false`。
- 若值相等，`left++`、`right--`，继续向中间靠拢。
- 如果两个下标相遇或交错，说明所有对称位置都相等，返回 `true`。

该方法不修改链表，思路简单，是后续常量空间方案的正确性基准。

### 3.2 执行步骤

1. 创建一个数组 `values`，用于保存链表节点值。
2. 从 `head` 开始遍历链表，将每个 `val` 依次加入数组。
3. 初始化 `left = 0`、`right = values.length - 1`。
4. 当 `left < right` 时，比较 `values[left]` 与 `values[right]`。
5. 如果两个值不相等，立即返回 `false`。
6. 如果相等，则左指针右移、右指针左移。
7. 当两个指针相遇或交错时，所有对称位置均已比较，返回 `true`。

### 3.3 手工推演

输入：`1 → 2 → 2 → 1`

复制后得到：

```text
下标：   0   1   2   3
数组：  [1,  2,  2,  1]
         ↑           ↑
        left        right
```

| 轮次 | left | right | 左值 | 右值 | 判断 | 指针变化 |
|---:|---:|---:|---:|---:|---|---|
| 1 | 0 | 3 | 1 | 1 | 相等 | `left=1`，`right=2` |
| 2 | 1 | 2 | 2 | 2 | 相等 | `left=2`，`right=1` |
| 结束 | 2 | 1 | — | — | `left >= right` | 返回 `true` |

输入 `1 → 2` 时，数组为 `[1,2]`，第一次比较就发现两端不相等，返回 `false`。

### 3.4 正确性依据

数组中的第 `i` 个元素与原链表第 `i` 个节点的值一一对应。回文定义要求所有对称位置满足：

\\[
values[i] = values[n-1-i]
\\]

双指针从两端向中间推进，恰好逐对检查所有对称位置，不会遗漏任何一对。

如果发现一对不相等，回文条件立即不成立；如果所有对称位置都相等，则整个序列满足回文定义。因此算法正确。

### 3.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdbool.h>
#include <stddef.h>
#include <stdlib.h>

struct ListNode {
    int val;
    struct ListNode* next;
};

bool isPalindrome(struct ListNode* head) {
    if (head == NULL) return true;

    size_t length = 0;
    for (struct ListNode* p = head; p != NULL; p = p->next) length++;

    // Copy values into a contiguous array so both ends can be indexed.
    int* values = (int*)malloc(length * sizeof(*values));
    if (values == NULL) return false;

    size_t index = 0;
    for (struct ListNode* p = head; p != NULL; p = p->next) {
        values[index++] = p->val;
    }

    // Compare symmetric positions; free the temporary buffer on every normal exit.
    bool result = true;
    for (size_t left = 0, right = length - 1; left < right; left++, right--) {
        if (values[left] != values[right]) {
            result = false;
            break;
        }
    }
    free(values);
    return result;
}
```

```cpp
#include <vector>

struct ListNode {
    int val;
    ListNode* next;
    ListNode(int x) : val(x), next(nullptr) {}
};

class Solution {
public:
    bool isPalindrome(ListNode* head) {
        std::vector<int> values;
        for (ListNode* p = head; p != nullptr; p = p->next) {
            // Copy each value; vector manages its own dynamic storage.
            values.push_back(p->val);
        }

        // Compare mirrored positions until the two indices meet.
        int left = 0;
        int right = static_cast<int>(values.size()) - 1;
        while (left < right) {
            if (values[left] != values[right]) return false;
            left++;
            right--;
        }
        return true;
    }
};
```

```java
class ListNode {
    int val;
    ListNode next;
    ListNode(int val) { this.val = val; }
}

class Solution {
    public boolean isPalindrome(ListNode head) {
        int length = 0;
        for (ListNode p = head; p != null; p = p.next) length++;

        // Store node values by index; the original next references are not modified.
        int[] values = new int[length];
        int index = 0;
        for (ListNode p = head; p != null; p = p.next) {
            values[index++] = p.val;
        }

        // Compare the first and last unverified values, moving inward.
        int left = 0;
        int right = length - 1;
        while (left < right) {
            if (values[left] != values[right]) return false;
            left++;
            right--;
        }
        return true;
    }
}
```

```python
class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next

class Solution:
    def isPalindrome(self, head):
        values = []
        current = head
        while current is not None:
            # Copy values because a singly linked list cannot move backward.
            values.append(current.val)
            current = current.next

        # Compare symmetric positions without changing the original links.
        left = 0
        right = len(values) - 1
        while left < right:
            if values[left] != values[right]:
                return False
            left += 1
            right -= 1
        return True
```

```javascript
class ListNode {
    constructor(val = 0, next = null) {
        this.val = val;
        this.next = next;
    }
}

var isPalindrome = function(head) {
    const values = [];
    for (let current = head; current !== null; current = current.next) {
        // Store values in an array to support constant-time access from both ends.
        values.push(current.val);
    }

    // Compare mirrored entries; the linked list itself remains untouched.
    let left = 0;
    let right = values.length - 1;
    while (left < right) {
        if (values[left] !== values[right]) return false;
        left++;
        right--;
    }
    return true;
};
```

:::

### 3.6 复杂度分析

- **时间复杂度：** `O(n)`。遍历链表复制值需要 `O(n)`，数组对撞比较最多进行 `O(n/2)` 次。
- **额外空间复杂度：** `O(n)`。需要保存全部节点值。
- **优点：** 实现简单，不改变原链表，适合初学者建立正确性基准。
- **局限：** 不满足题目进阶的 `O(1)` 额外空间要求。

## 四、解法二：快慢指针 + 反转后半段（Fast/Slow Pointers + Reverse）

### 4.1 核心思想

数组法的额外空间来自保存全部节点值。要把额外空间降到 `O(1)`，可以利用链表自身的连接关系：

1. 用快慢指针找到链表中点。
2. 根据奇偶长度确定右半段起点。
3. 原地反转右半段。
4. 从头节点和反转后的右半段头节点同时向后比较。
5. 比较结束后再次反转右半段，恢复原链表结构。

反转右半段后，右半段的遍历方向就变成了从原尾部向中间。此时只需要两个普通的前向指针，就能比较原链表两端的对称位置。

### 4.2 执行步骤

1. 若链表为空或只有一个节点，直接返回 `true`。
2. 初始化 `slow = head`、`fast = head`。
3. 当 `fast != null && fast.next != null` 时，慢指针走一步、快指针走两步。
4. 循环结束后，若 `fast != null`，说明链表为奇数长度，慢指针位于中间节点，需要让 `slow = slow.next` 跳过中间节点。
5. 调用反转函数，将 `slow` 开始的右半段原地反转。
6. 初始化 `left = head`、`right = secondHalf`。
7. 只要 `right != null`，比较两个节点的值；不相等就记录结果为 `false` 并停止比较。
8. 无论比较是否成功，都再次反转 `secondHalf`，恢复原始连接。
9. 返回比较结果。

**为什么循环条件只判断 `right != null`？** 右半段的节点数量不超过左半段。偶数长度时两段长度相等；奇数长度时左侧还包含一个不参与比较的中间节点。因此右指针走完时，所有需要比较的节点对已经处理完成。

### 4.3 手工推演

输入：`1 → 2 → 3 → 2 → 1`

**第一步：定位中点。**

```text
1 → 2 → 3 → 2 → 1
        ↑
      slow
```

`fast != null`，说明链表长度为奇数。跳过中间节点 3 后，右半段从第二个 `2` 开始。

**第二步：反转右半段。**

```text
原右半段：2 → 1 → null
反转后：  1 → 2 → null
```

**第三步：同步比较。**

| 轮次 | 左侧节点 | 右侧节点 | 比较结果 |
|---:|---:|---:|---|
| 1 | 第一个 1 | 原尾节点 1 | 相等 |
| 2 | 第二个 2 | 原倒数第二个 2 | 相等 |
| 结束 | — | `right == null` | 返回 `true` |

**第四步：恢复右半段。**

再次反转 `1 → 2`，恢复为 `2 → 1`。原链表的节点连接重新变为：

```text
1 → 2 → 3 → 2 → 1 → null
```

### 4.4 正确性依据

快慢指针每轮分别前进 1 步和 2 步，因此循环结束时慢指针位于链表中点附近。通过 `fast != null` 可以区分奇数与偶数长度，并正确确定需要比较的右半段起点。

反转右半段后，右半段节点的访问顺序与原链表从尾部向中间的顺序一致。左指针从头部向中间移动，两个指针每次比较的正是原链表中一对对称位置。

如果某一对值不相等，则链表不是回文；如果右半段全部比较完成且没有不相等的情况，则所有对称位置均满足回文条件。

最后再次反转右半段，恢复每个节点原来的 `next` 关系。因此算法既能正确判断回文，也不会永久改变输入链表结构。

### 4.5 代码实现

::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdbool.h>
#include <stddef.h>

struct ListNode {
    int val;
    struct ListNode* next;
};

static struct ListNode* reverseList(struct ListNode* head) {
    struct ListNode* prev = NULL;
    while (head != NULL) {
        // Save the unprocessed suffix before reversing the current link.
        struct ListNode* nextNode = head->next;
        head->next = prev;
        prev = head;
        head = nextNode;
    }
    return prev;
}

bool isPalindrome(struct ListNode* head) {
    if (head == NULL || head->next == NULL) return true;

    struct ListNode* slow = head;
    struct ListNode* fast = head;

    // Slow stops at the middle; fast is non-null after the loop only for odd length.
    while (fast != NULL && fast->next != NULL) {
        slow = slow->next;
        fast = fast->next->next;
    }
    if (fast != NULL) slow = slow->next; // Skip the unpaired middle node.

    // Reverse only the right half, compare it with the left half, then restore it.
    struct ListNode* secondHalf = reverseList(slow);
    struct ListNode* left = head;
    struct ListNode* right = secondHalf;
    bool result = true;

    while (right != NULL) {
        if (left->val != right->val) {
            result = false;
            break;
        }
        left = left->next;
        right = right->next;
    }

    reverseList(secondHalf); // Restore the original next links even after a mismatch.
    return result;
}
```

```cpp
struct ListNode {
    int val;
    ListNode* next;
    ListNode(int x) : val(x), next(nullptr) {}
};

class Solution {
    ListNode* reverseList(ListNode* head) {
        ListNode* prev = nullptr;
        while (head != nullptr) {
            // Preserve the remaining suffix before changing the current next pointer.
            ListNode* nextNode = head->next;
            head->next = prev;
            prev = head;
            head = nextNode;
        }
        return prev;
    }

public:
    bool isPalindrome(ListNode* head) {
        if (head == nullptr || head->next == nullptr) return true;

        ListNode* slow = head;
        ListNode* fast = head;
        // For odd length, fast remains non-null and slow points at the middle node.
        while (fast != nullptr && fast->next != nullptr) {
            slow = slow->next;
            fast = fast->next->next;
        }
        if (fast != nullptr) slow = slow->next; // Ignore the middle value.

        // Reverse the right half, compare only that half, and restore the links.
        ListNode* secondHalf = reverseList(slow);
        ListNode* left = head;
        ListNode* right = secondHalf;
        bool result = true;

        while (right != nullptr) {
            if (left->val != right->val) {
                result = false;
                break;
            }
            left = left->next;
            right = right->next;
        }

        reverseList(secondHalf); // Keep the input list unchanged after the check.
        return result;
    }
};
```

```java
class ListNode {
    int val;
    ListNode next;
    ListNode(int val) { this.val = val; }
}

class Solution {
    private ListNode reverseList(ListNode head) {
        ListNode prev = null;
        while (head != null) {
            // Save the next reference before reversing the current connection.
            ListNode nextNode = head.next;
            head.next = prev;
            prev = head;
            head = nextNode;
        }
        return prev;
    }

    public boolean isPalindrome(ListNode head) {
        if (head == null || head.next == null) return true;

        ListNode slow = head;
        ListNode fast = head;
        // At loop end, fast != null means the list has an unpaired middle node.
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
        }
        if (fast != null) slow = slow.next; // Skip the middle node for odd length.

        // Reverse the right half, compare values, and restore the original structure.
        ListNode secondHalf = reverseList(slow);
        ListNode left = head;
        ListNode right = secondHalf;
        boolean result = true;

        while (right != null) {
            if (left.val != right.val) {
                result = false;
                break;
            }
            left = left.next;
            right = right.next;
        }

        reverseList(secondHalf); // Restoration also runs when a mismatch was found.
        return result;
    }
}
```

```python
class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next

class Solution:
    def _reverse(self, head):
        prev = None
        while head is not None:
            # Save the remaining suffix before changing the current next reference.
            next_node = head.next
            head.next = prev
            prev = head
            head = next_node
        return prev

    def isPalindrome(self, head):
        if head is None or head.next is None:
            return True

        slow = fast = head
        # For odd length, fast remains non-null and slow points at the middle.
        while fast is not None and fast.next is not None:
            slow = slow.next
            fast = fast.next.next
        if fast is not None:
            slow = slow.next  # Skip the unpaired middle node.

        # Reverse the right half, compare against the left half, then restore links.
        second_half = self._reverse(slow)
        left = head
        right = second_half
        result = True

        while right is not None:
            if left.val != right.val:
                result = False
                break
            left = left.next
            right = right.next

        self._reverse(second_half)  # Restore the original list even after an early mismatch.
        return result
```

```javascript
class ListNode {
    constructor(val = 0, next = null) {
        this.val = val;
        this.next = next;
    }
}

var reverseList = function(head) {
    let prev = null;
    while (head !== null) {
        // Keep the unprocessed suffix reachable before changing the current link.
        const nextNode = head.next;
        head.next = prev;
        prev = head;
        head = nextNode;
    }
    return prev;
};

var isPalindrome = function(head) {
    if (head === null || head.next === null) return true;

    let slow = head;
    let fast = head;
    // For odd length, fast remains non-null and slow points at the middle node.
    while (fast !== null && fast.next !== null) {
        slow = slow.next;
        fast = fast.next.next;
    }
    if (fast !== null) slow = slow.next; // Skip the middle node.

    // Reverse the right half, compare it with the left half, and restore the links.
    const secondHalf = reverseList(slow);
    let left = head;
    let right = secondHalf;
    let result = true;

    while (right !== null) {
        if (left.val !== right.val) {
            result = false;
            break;
        }
        left = left.next;
        right = right.next;
    }

    reverseList(secondHalf); // Restore the original chain even if a mismatch was found.
    return result;
};
```

:::

### 4.6 复杂度分析

- **时间复杂度：** `O(n)`。快慢指针找中点、反转右半段、比较两半和恢复右半段均为线性过程，常数次遍历仍为 `O(n)`。
- **额外空间复杂度：** `O(1)`。只使用固定数量的节点引用和布尔变量，不创建与输入规模相关的数组、集合或递归栈。
- **结构影响：** 算法执行过程中会临时修改右半段的 `next`，但函数返回前会将其恢复。
- **关键风险：** 不能在发现不匹配时直接提前返回，否则右半段无法恢复。必须先记录比较结果，再执行恢复步骤。

## 五、总结：两种解法如何选择？

| 解法 | 核心思想 | 时间复杂度 | 额外空间 | 是否修改链表 | 推荐场景 |
|---|---|---:|---:|---|---|
| 数组 + 对撞双指针 | 复制节点值，再从两端比较 | `O(n)` | `O(n)` | 否 | 初学、基准验证、代码易读优先 |
| 快慢指针 + 反转后半段 | 定位中点，原地反转后半段并比较 | `O(n)` | `O(1)` | 临时修改，返回前恢复 | 面试进阶、满足常量空间要求 |

**面试首选：** 快慢指针 + 反转后半段。需要明确解释三个关键点：

1. 快慢指针如何区分奇数和偶数长度。
2. 为什么反转后半段后只需比较 `right` 指针是否为空。
3. 为什么即使提前发现不匹配，也必须恢复原链表结构。

**题型识别信号：** 单链表需要从两端比较，而题目又要求 `O(1)` 额外空间时，可以考虑“快慢指针找中点 + 原地反转一半 + 双指针比较”。

**必须记住：**

- 数组法最直观，但需要 `O(n)` 额外空间。
- 快慢指针用于定位中点，`fast` 是否为空可以判断奇偶长度。
- 反转后半段后，右半段就能按原链表从尾到中的顺序访问。
- 比较只需遍历右半段，不需要遍历到左半段末尾。
- 若要求保持输入不变，比较结束后必须恢复反转的链路。', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-141', 'LeetCode 141｜环形链表', '环形链表（Linked List Cycle，简单）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 环形链表（Linked List Cycle）

**题目来源：** [LeetCode 141. 环形链表](https://leetcode.cn/problems/linked-list-cycle/)
**题目难度：** 简单
**所属专题：** 链表

给定一个链表，判断链表中是否存在环。如果链表中某个节点的 `next` 指针指向了链表中更靠前的节点，就形成了环。

**输入：** 链表头节点 `head`。
**输出：** 若存在环返回 `true`，否则返回 `false`。

**示例：** 链表 `3 -> 2 -> 0 -> -4`，且 `-4` 的 `next` 指向 `2`，则存在环，返回 `true`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-142', 'LeetCode 142｜环形链表 II', '环形链表 II（Linked List Cycle II，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 环形链表 II（Linked List Cycle II）

**题目来源：** [LeetCode 142. 环形链表 II](https://leetcode.cn/problems/linked-list-cycle-ii/)
**题目难度：** 中等
**所属专题：** 链表

给定一个链表，返回链表开始入环的第一个节点；如果链表无环，返回 `null`。不允许修改链表结构。

**输入：** 链表头节点 `head`。
**输出：** 入环的节点引用，或无环时返回 `null`。

**示例：** 链表 `3 -> 2 -> 0 -> -4`，`-4` 指向 `2`，则入环节点为值为 `2` 的节点。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-21', 'LeetCode 21｜合并两个有序链表', '合并两个有序链表（Merge Two Sorted Lists，简单）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 合并两个有序链表（Merge Two Sorted Lists）

**题目来源：** [LeetCode 21. 合并两个有序链表](https://leetcode.cn/problems/merge-two-sorted-lists/)
**题目难度：** 简单
**所属专题：** 链表

将两个升序链表合并为一个新的升序链表并返回。新链表由两个链表的节点拼接而成。

**输入：** 两个有序链表 `list1`、`list2`。
**输出：** 合并后的有序链表头节点。

**示例：** `list1 = [1,2,4]`，`list2 = [1,3,4]`，合并结果为 `[1,1,2,3,4,4]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-2', 'LeetCode 2. 两数相加：逆序链表模拟与进位处理', '两数相加把十进制竖式加法转化为链表逐位模拟。本文从逆序存储的含义出发，解释为什么可以从头节点处理个位，逐步推导 `sum = x + y + carry`、当前位与进位的计算方式，并比较虚拟头节点迭代和递归逐位相加两种实现。重点覆盖链表长度不同、最终进位、结果节点创建、Java 引用推进和递归调用栈。', '## 一、题目描述

**题目：** 两数相加（Add Two Numbers）  
**题目来源：** [LeetCode 2. 两数相加](https://leetcode.cn/problems/add-two-numbers/)  
**题目难度：** 中等  
**所属专题：** 链表 / 模拟 / 进位处理 / 递归

给定两个**非空**链表 `l1` 和 `l2`，它们分别表示两个非负整数。每个节点只保存一位数字，并且数字按照**逆序**存储：头节点是个位，第二个节点是十位，依此类推。要求将两个整数相加，并以相同的逆序链表形式返回结果。

**输入：** 两个非空单链表 `l1`、`l2`。  
**输出：** 表示两数之和的新链表，仍按个位到高位的顺序存储。

**官方示例：**

```text
示例 1：
l1 = [2,4,3]
l2 = [5,6,4]
输出：[7,0,8]
解释：342 + 465 = 807。

示例 2：
l1 = [0]
l2 = [0]
输出：[0]

示例 3：
l1 = [9,9,9,9,9,9,9]
l2 = [9,9,9,9]
输出：[8,9,9,9,0,0,0,1]
```

**数据约束：**

- 每个链表的节点数范围为 `1～100`。
- `0 <= Node.val <= 9`，每个节点只存储一位数字。
- 题目保证除了数字 `0` 之外，链表表示的数字没有前导零。
- 两个链表长度可以不同。

**容易误解的地方：**

1. **逆序存储不是把数字倒过来理解。** `[2,4,3]` 表示 `342`，因为头节点 `2` 是个位，而不是 `243`。
2. 正因为个位在链表头部，所以可以从头到尾直接模拟竖式加法，不需要先反转链表。
3. 当前位的和不仅包括两个节点值，还必须加上上一位产生的 `carry`。
4. 某一条链表先结束时，另一条链表仍要继续参与计算；结束的一方当前位按 `0` 处理。
5. 两条链表都结束后，如果 `carry` 仍为 `1`，必须再创建一个结果节点，不能丢掉最高位进位。
6. 返回结果通常由新节点组成。不要为了节省节点而直接改写输入链表，这会破坏输入数据，也会让两个输入共享的节点关系变得复杂。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | `l1` | `l2` | 期望输出 | 测试目的 |
|---|---|---|---|---|
| B01 | `[2,4,3]` | `[5,6,4]` | `[7,0,8]` | 官方典型样例：342 + 465 |
| B02 | `[0]` | `[0]` | `[0]` | 两个最小合法数字 |
| B03 | `[9,9,9,9,9,9,9]` | `[9,9,9,9]` | `[8,9,9,9,0,0,0,1]` | 连续进位且结果比输入更长 |
| B04 | `[9]` | `[1]` | `[0,1]` | 单节点产生最终进位 |
| B05 | `[1]` | `[9,9,9]` | `[0,0,0,1]` | 长度差较大且进位持续传播 |
| B06 | `[1,2,3,4]` | `[5]` | `[6,2,3,4]` | 一条链表先结束且无进位 |
| B07 | `[8,1]` | `[2,8]` | `[0,0,1]` | 中间位进位并传播到最高位 |
| B08 | 100 个 `9` | `[1]` | 100 个 `0` 后接 `1` | 最大长度与最终进位压力 |

### 2.2 白盒测试

| 关键状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 两位都存在 | `[2,4,3]` 与 `[5,6,4]` | 同时读取两个当前节点 |
| `sum < 10` | `1 + 2` | 当前位写入 `sum`，`carry=0` |
| `sum >= 10` | `9 + 9` | 当前位写入 `sum % 10`，`carry=1` |
| `l1 == null` | 短链表先耗尽 | `x` 按 `0` 参与本位运算 |
| `l2 == null` | 另一条链表先耗尽 | `y` 按 `0` 参与本位运算 |
| 仅剩进位 | 两条输入都到末尾但 `carry=1` | 仍然创建一个值为 `1` 的节点 |
| 结果节点身份 | 任意合法输入 | 结果节点是新建节点，输入链表的 `next` 关系保持不变 |
| 递归出口 | 两条输入均为 `null` 且 `carry=0` | 返回 `null`，不多创建一个零节点 |

### 2.3 逐位加法的状态模型

每一轮只处理同一个十进制位。设当前两位分别为 `x`、`y`，上一位传来的进位为 `carry`：

\\[
sum = x + y + carry
\\]

\\[
digit = sum \\bmod 10, \\qquad carry = \\lfloor sum/10 \\rfloor
\\]

因为 `x`、`y` 都在 `0～9`，而 `carry` 只能是 `0` 或 `1`，所以 `sum` 最大为 `19`，新进位也只可能是 `0` 或 `1`。

```text
l1：2 → 4 → 3       表示 342
l2：5 → 6 → 4       表示 465
    ↓   ↓   ↓
  2+5 4+6 3+4
    7  10   8
    ↓   ↓   ↓
结果：7 → 0 → 8       表示 807
          ↑
       中间位产生 carry=1，并传给百位
```

## 三、解法一：虚拟头节点 + 迭代模拟（Dummy Head + Iteration）

### 3.1 核心思想

把链表看作一列从低位到高位排列的数字，直接模拟小学竖式加法。

建立虚拟头节点 `dummy`，用 `tail` 指向结果链表末尾。每次从 `l1`、`l2` 读取当前位：如果某一条链表已经结束，就把该位当成 `0`。计算 `sum = x + y + carry` 后，将 `sum % 10` 创建为一个新节点接到结果末尾，再把 `sum / 10` 保存为下一轮的进位。

循环条件必须同时考虑三件事：`l1` 还有节点、`l2` 还有节点、`carry` 仍不为零。只要其中任意一个成立，就还存在需要写入结果的数字。

### 3.2 执行步骤

1. 创建虚拟头节点 `dummy`，令 `tail = dummy`，初始化 `carry = 0`。
2. 当 `l1 != null || l2 != null || carry != 0` 时继续循环。
3. 读取 `x`、`y`：对应链表当前节点存在就取 `val`，否则取 `0`。
4. 计算 `sum = x + y + carry`。
5. 当前结果位为 `sum % 10`，新进位为 `sum / 10`。
6. 创建一个新节点保存当前结果位，并接到 `tail.next`，然后移动 `tail`。
7. `l1`、`l2` 分别向后移动一步；已经为 `null` 的指针保持不变。
8. 循环结束后返回 `dummy.next`。虚拟头节点只负责简化首节点处理，不属于结果。

### 3.3 手工推演

输入：`l1 = [2,4,3]`，`l2 = [5,6,4]`。

| 轮次 | `x` | `y` | 旧 `carry` | `sum` | 写入节点 | 新 `carry` |
|---:|---:|---:|---:|---:|---:|---:|
| 1（个位） | 2 | 5 | 0 | 7 | 7 | 0 |
| 2（十位） | 4 | 6 | 0 | 10 | 0 | 1 |
| 3（百位） | 3 | 4 | 1 | 8 | 8 | 0 |

最终结果链表：`7 → 0 → 8`，逆序表示整数 `807`。

再看最终进位：`[9] + [1]`。

| 轮次 | `x` | `y` | 旧 `carry` | `sum` | 写入节点 | 新 `carry` |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9 | 1 | 0 | 10 | 0 | 1 |
| 2 | 0（两条链表均结束） | 0 | 1 | 1 | 1 | 0 |

结果是 `0 → 1`，即 `10`。第二轮没有输入节点，但进位仍然要求创建结果节点。

### 3.4 正确性依据

把两个输入整数按十进制位从低到高表示。循环第 `i` 轮开始时，`l1`、`l2` 分别指向尚未处理的第 `i` 位，`carry` 保存前 `i-1` 位相加后传来的进位。

本轮计算 `x + y + carry`，其中不存在的输入位按 `0` 处理。根据十进制除法，`sum % 10` 恰好是当前位应写入的数字，`sum / 10` 恰好是需要传给下一位的进位。因此每轮都正确写出一位，并保持下一轮所需状态正确。

每轮至少消耗一条尚未结束的输入链表中的一个节点；当两条输入都结束且 `carry=0` 时，所有有效位均已处理，算法终止。若最后仍有进位，循环条件会再执行一轮把它写入结果。故返回链表与两个输入整数的和完全一致。

### 3.5 代码实现



::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

struct ListNode {
    int val;
    struct ListNode* next;
};

struct ListNode* addTwoNumbers(struct ListNode* l1, struct ListNode* l2) {
    struct ListNode dummy = {0, NULL};
    struct ListNode* tail = &dummy;
    int carry = 0;

    // Continue while either input has digits or a final carry remains.
    while (l1 != NULL || l2 != NULL || carry != 0) {
        int x = (l1 != NULL) ? l1->val : 0;
        int y = (l2 != NULL) ? l2->val : 0;
        int sum = x + y + carry;
        carry = sum / 10;

        // Allocate a fresh result node; the caller owns and releases the returned list.
        struct ListNode* node = (struct ListNode*)malloc(sizeof(struct ListNode));
        node->val = sum % 10;
        node->next = NULL;
        tail->next = node;
        tail = node;

        // Advance only the input lists that still contain a digit.
        if (l1 != NULL) l1 = l1->next;
        if (l2 != NULL) l2 = l2->next;
    }
    return dummy.next;
}
```

```cpp
#include <cstddef>

struct ListNode {
    int val;
    ListNode* next;
    ListNode(int x) : val(x), next(nullptr) {}
};

class Solution {
public:
    ListNode* addTwoNumbers(ListNode* l1, ListNode* l2) {
        ListNode dummy(0);
        ListNode* tail = &dummy;
        int carry = 0;

        // Process the same digit position from both reversed lists.
        while (l1 != nullptr || l2 != nullptr || carry != 0) {
            int x = (l1 != nullptr) ? l1->val : 0;
            int y = (l2 != nullptr) ? l2->val : 0;
            int sum = x + y + carry;
            carry = sum / 10;

            // Each result digit is stored in a newly allocated node.
            tail->next = new ListNode(sum % 10);
            tail = tail->next;

            // Move each source pointer independently because lengths may differ.
            if (l1 != nullptr) l1 = l1->next;
            if (l2 != nullptr) l2 = l2->next;
        }
        return dummy.next;
    }
};
```

```java
class ListNode {
    int val;
    ListNode next;
    ListNode(int val) { this.val = val; }
}

class Solution {
    public ListNode addTwoNumbers(ListNode l1, ListNode l2) {
        ListNode dummy = new ListNode(0);
        ListNode tail = dummy;
        int carry = 0;

        // The head of each input stores its least significant digit.
        while (l1 != null || l2 != null || carry != 0) {
            int x = (l1 != null) ? l1.val : 0;
            int y = (l2 != null) ? l2.val : 0;
            int sum = x + y + carry;
            carry = sum / 10;

            // Create a result node instead of changing either input node.
            tail.next = new ListNode(sum % 10);
            tail = tail.next;

            // The two input references advance separately when their lengths differ.
            if (l1 != null) l1 = l1.next;
            if (l2 != null) l2 = l2.next;
        }
        return dummy.next;
    }
}
```

```python
class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next

class Solution:
    def addTwoNumbers(self, l1, l2):
        dummy = ListNode(0)
        tail = dummy
        carry = 0

        # Reversed digits let us add from the units position without reversing either list.
        while l1 is not None or l2 is not None or carry != 0:
            x = l1.val if l1 is not None else 0
            y = l2.val if l2 is not None else 0
            total = x + y + carry
            carry = total // 10

            # Append a fresh node containing this position''s result digit.
            tail.next = ListNode(total % 10)
            tail = tail.next

            # Advance only a list that has not reached its end.
            if l1 is not None:
                l1 = l1.next
            if l2 is not None:
                l2 = l2.next
        return dummy.next
```

```javascript
class ListNode {
    constructor(val = 0, next = null) {
        this.val = val;
        this.next = next;
    }
}

var addTwoNumbers = function(l1, l2) {
    const dummy = new ListNode(0);
    let tail = dummy;
    let carry = 0;

    // Input digits are reversed, so the first nodes are the units digits.
    while (l1 !== null || l2 !== null || carry !== 0) {
        const x = l1 !== null ? l1.val : 0;
        const y = l2 !== null ? l2.val : 0;
        const sum = x + y + carry;
        carry = Math.floor(sum / 10);

        // Build a new result node; do not mutate the source lists.
        tail.next = new ListNode(sum % 10);
        tail = tail.next;

        // Advance each input reference only when that list has a next digit.
        if (l1 !== null) l1 = l1.next;
        if (l2 !== null) l2 = l2.next;
    }
    return dummy.next;
};
```

:::

### 3.6 复杂度分析

设两个链表长度分别为 `m`、`n`，令 `L = max(m,n)`。

- **时间复杂度：** `O(L)`。每一轮最多消耗两个输入节点中的各一个，循环次数不超过 `L+1`，额外的一轮只可能用于写出最终进位。
- **辅助空间复杂度：** `O(1)`。迭代过程中只使用 `dummy`、`tail`、`carry`、`sum` 等固定数量变量。
- **结果空间：** `O(L)`，因为需要为和的每一位创建结果节点，最多比较长输入多一个节点。
- **C/C++ 内存管理：** 结果节点由 `malloc` / `new` 创建，函数返回后由调用方负责释放；不能在函数返回前释放结果链表。

## 四、解法二：递归逐位相加（Recursive Digit Addition）

### 4.1 核心思想

迭代法用循环推进两个输入指针；递归法则把“处理当前位，再处理下一位”定义成一个递归过程。

递归函数接收三个参数：当前 `l1` 节点、当前 `l2` 节点，以及从低一位传来的 `carry`。当前调用只负责计算一位并创建一个结果节点，随后递归处理两个输入链表的后继节点。递归返回的链表接到当前结果节点的 `next` 上。

递归出口不是简单的“两个链表都为空”，还必须检查 `carry`：如果两条链表都结束但仍有进位，就需要再创建一个节点。

### 4.2 执行步骤

1. 定义递归函数 `addDigits(l1, l2, carry)`。
2. 如果 `l1 == null && l2 == null && carry == 0`，返回 `null`。
3. 将 `carry` 作为当前和的初始值；若 `l1` 存在，加上 `l1.val`；若 `l2` 存在，加上 `l2.val`。
4. 创建当前结果节点，节点值为 `sum % 10`。
5. 递归处理 `l1.next`、`l2.next`，新进位为 `sum / 10`。
6. 将递归返回的后续结果接到当前节点的 `next`，返回当前节点。
7. 最外层从 `carry=0` 开始调用递归函数。

### 4.3 手工推演

输入：`[2,4,3] + [5,6,4]`。

递归深入过程：

```text
add(2, 5, carry=0)  -> 当前 sum=7，创建节点 7
  add(4, 6, carry=0) -> 当前 sum=10，创建节点 0
    add(3, 4, carry=1) -> 当前 sum=8，创建节点 8
      add(null, null, carry=0) -> 返回 null
```

递归返回时连接：

```text
节点 8.next = null
节点 0.next = 节点 8
节点 7.next = 节点 0

最终：7 → 0 → 8
```

对于 `[9] + [1]`，递归会额外进入 `add(null, null, 1)`，在该层创建节点 `1`，随后进入 `add(null, null, 0)` 才真正终止。这个例子说明：**进位本身也是待处理的数据状态**。

### 4.4 正确性依据

递归函数的语义是：返回由当前两个输入后缀及 `carry` 相加得到的结果链表。

当两个输入后缀都为空且 `carry=0` 时，结果确实为空，递归出口正确。否则，当前位的和由两个当前数字（缺失时为 0）与进位组成。`sum % 10` 是该位正确的十进制数字，`sum / 10` 是下一位应接收的进位。

递归调用处理更高一位，并返回该后缀的正确结果；当前节点再把这个结果连接到 `next`。因此，只要更深一层返回正确，当前层也正确。由递归归纳可知，最外层返回的链表就是完整的和。

### 4.5 代码实现



::: code-group C|C++|Java|Python|JavaScript

```c
#include <stdlib.h>

struct ListNode {
    int val;
    struct ListNode* next;
};

static struct ListNode* addDigitsRecursive(struct ListNode* l1,
                                           struct ListNode* l2,
                                           int carry) {
    // Stop only when both lists are exhausted and no carry needs to be written.
    if (l1 == NULL && l2 == NULL && carry == 0) return NULL;

    int sum = carry;
    if (l1 != NULL) sum += l1->val;
    if (l2 != NULL) sum += l2->val;

    // Allocate the current digit, then let recursion construct the remaining suffix.
    struct ListNode* node = (struct ListNode*)malloc(sizeof(struct ListNode));
    node->val = sum % 10;
    node->next = addDigitsRecursive(l1 ? l1->next : NULL,
                                    l2 ? l2->next : NULL,
                                    sum / 10);
    return node;
}

struct ListNode* addTwoNumbers(struct ListNode* l1, struct ListNode* l2) {
    // The recursive helper carries the overflow to the next digit position.
    return addDigitsRecursive(l1, l2, 0);
}
```

```cpp
struct ListNode {
    int val;
    ListNode* next;
    ListNode(int x) : val(x), next(nullptr) {}
};

class Solution {
    ListNode* addDigits(ListNode* l1, ListNode* l2, int carry) {
        // Both lists ending with no carry is the only recursive stopping condition.
        if (l1 == nullptr && l2 == nullptr && carry == 0) return nullptr;

        int sum = carry;
        if (l1 != nullptr) sum += l1->val;
        if (l2 != nullptr) sum += l2->val;

        // The current node stores one digit; the recursive call builds its successor.
        ListNode* node = new ListNode(sum % 10);
        node->next = addDigits(l1 ? l1->next : nullptr,
                               l2 ? l2->next : nullptr,
                               sum / 10);
        return node;
    }

public:
    ListNode* addTwoNumbers(ListNode* l1, ListNode* l2) {
        // Start with zero carry at the least significant digit.
        return addDigits(l1, l2, 0);
    }
};
```

```java
class ListNode {
    int val;
    ListNode next;
    ListNode(int val) { this.val = val; }
}

class Solution {
    private ListNode addDigits(ListNode l1, ListNode l2, int carry) {
        // If no input digit and no carry remain, the result suffix is empty.
        if (l1 == null && l2 == null && carry == 0) return null;

        int sum = carry;
        if (l1 != null) sum += l1.val;
        if (l2 != null) sum += l2.val;

        // Create this result digit and recursively connect the next position.
        ListNode node = new ListNode(sum % 10);
        node.next = addDigits(l1 == null ? null : l1.next,
                              l2 == null ? null : l2.next,
                              sum / 10);
        return node;
    }

    public ListNode addTwoNumbers(ListNode l1, ListNode l2) {
        // The first recursive frame starts at the units position with no carry.
        return addDigits(l1, l2, 0);
    }
}
```

```python
class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next

class Solution:
    def _add_digits(self, l1, l2, carry):
        # Stop when both input suffixes and the pending carry are empty.
        if l1 is None and l2 is None and carry == 0:
            return None

        total = carry
        if l1 is not None:
            total += l1.val
        if l2 is not None:
            total += l2.val

        # The current frame creates one digit and delegates the remaining suffix.
        node = ListNode(total % 10)
        node.next = self._add_digits(
            l1.next if l1 is not None else None,
            l2.next if l2 is not None else None,
            total // 10
        )
        return node

    def addTwoNumbers(self, l1, l2):
        # At most 101 frames are needed under the official 100-node constraint.
        return self._add_digits(l1, l2, 0)
```

```javascript
class ListNode {
    constructor(val = 0, next = null) {
        this.val = val;
        this.next = next;
    }
}

var addTwoNumbers = function(l1, l2) {
    const addDigits = (a, b, carry) => {
        // Return null only after both lists and the carry have been exhausted.
        if (a === null && b === null && carry === 0) return null;

        const sum = carry + (a !== null ? a.val : 0) + (b !== null ? b.val : 0);
        // One recursive frame creates exactly one result digit.
        const node = new ListNode(sum % 10);
        node.next = addDigits(a !== null ? a.next : null,
                              b !== null ? b.next : null,
                              Math.floor(sum / 10));
        return node;
    };

    // Begin at the units digit with an initial carry of zero.
    return addDigits(l1, l2, 0);
};
```

:::

### 4.6 复杂度分析

设较长输入链表长度为 `L`。

- **时间复杂度：** `O(L)`。每个递归层处理一个数位，最多再多一层处理最终进位。
- **额外空间复杂度：** `O(L)`。递归调用栈最多约 `L+1` 层；返回结果链表本身另占 `O(L)` 空间。
- **递归深度风险：** 官方最大长度为 100，Java、C、C++、Python、JavaScript 的这一深度均较小，正常运行环境可以承受。若把此算法推广到数万位数字，迭代方案更稳妥。

## 五、总结：两种解法如何选择？

| 比较维度 | 迭代模拟 | 递归逐位相加 |
|---|---|---|
| 核心思想 | 循环处理每一位并维护 carry | 每层递归处理一位并把后缀交给下一层 |
| 时间复杂度 | `O(max(m,n))` | `O(max(m,n))` |
| 额外辅助空间 | `O(1)` | `O(max(m,n))` 调用栈 |
| 结果空间 | `O(max(m,n))` | `O(max(m,n))` |
| 节点处理 | 创建新结果节点 | 创建新结果节点 |
| 优点 | 状态变化直接、无递归栈 | 体现递归定义，代码结构紧凑 |
| 推荐场景 | 面试首选、工程实现 | 递归训练与理解进位状态 |

**题型识别信号：** 当链表节点按低位到高位存储数字时，优先考虑从头开始逐位模拟；当每个节点只存一位数字时，不需要把整个大整数转换成 `int` 或 `long`，直接维护进位即可。

**面试表达：** “由于链表是逆序存储，个位在头节点，我可以同步遍历两个链表，缺失位按 0 处理。每轮计算两位数字和进位，当前节点写 `sum % 10`，下一轮进位写 `sum / 10`。时间复杂度是 `O(max(m,n))`，迭代辅助空间是 `O(1)`，结果链表需要线性空间。”

**必须记住：** `while (l1 != null || l2 != null || carry != 0)` 不能漏掉最后一个条件；否则两个输入结束后的最高位进位会丢失。', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-19', 'LeetCode 19. 删除链表的倒数第 N 个结点：长度计算与快慢指针', '单链表不能从尾部反向查找，删除倒数第 N 个节点的关键是定位它的前驱。本文先通过链表长度建立位置换算基准，再推导 dummy + fast/slow 固定间距的一趟扫描方案，重点解释为什么先走 `n+1` 条边后必须以 `fast == null` 作为同步移动的终止条件。文章还覆盖删除头节点、删除尾节点、节点身份、连接重建与 C/C++ 输入节点内存所有权。', '## 一、题目描述

**题目：** 删除链表的倒数第 N 个结点（Remove Nth Node From End of List）  
**题目来源：** [LeetCode 19. 删除链表的倒数第 N 个结点](https://leetcode.cn/problems/remove-nth-node-from-end-of-list/)  
**题目难度：** 中等  
**所属专题：** 链表 / 虚拟头节点 / 快慢指针 / 固定间距

给定一个链表的头节点 `head` 和整数 `n`，删除链表的倒数第 `n` 个结点，并返回删除后的链表头节点。

**输入：** 单链表头节点 `head`，以及整数 `n`。  
**输出：** 删除倒数第 `n` 个节点后的链表头节点。

**官方示例：**

```text
示例 1：
head = [1,2,3,4,5], n = 2
输出：[1,2,3,5]

示例 2：
head = [1], n = 1
输出：[]

示例 3：
head = [1,2], n = 1
输出：[1]
```

**数据约束：**

- 链表节点数 `sz` 满足 `1 <= sz <= 30`。
- `0 <= Node.val <= 100`。
- `1 <= n <= sz`，保证待删除节点一定存在。
- 进阶要求：尝试使用一趟扫描完成删除。

**容易误解的地方：**

1. 删除节点时，真正需要修改的是**待删除节点的前驱节点**的 `next`，而不是待删除节点自己的 `val`。
2. 如果要删除原头节点，它没有真实前驱。使用 `dummy` 指向原头节点，就能把“删除头节点”变成普通的链表重连。
3. 倒数第 `n` 个节点的正向位置取决于链表长度：从头开始的 0-based 下标是 `length - n`。
4. 快慢指针必须保持正确的间距，并且要明确循环终止条件。快指针到达 `null` 与快指针停在尾节点不是同一个状态。
5. 题目保证 `n` 合法，因此删除时 `prev.next` 一定存在；如果把代码迁移到不保证输入合法的业务接口，应额外校验 `n`。
6. C/C++ 版本只负责把节点从链表连接关系中摘除。输入节点的内存由调用方管理，不能在不知道所有权的情况下随意 `free` / `delete`。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入链表 | `n` | 期望输出 | 测试目的 |
|---|---|---:|---|---|
| B01 | `[1,2,3,4,5]` | 2 | `[1,2,3,5]` | 官方典型样例 |
| B02 | `[1]` | 1 | `[]` | 删除唯一节点 |
| B03 | `[1,2]` | 1 | `[1]` | 删除尾节点 |
| B04 | `[1,2,3,4,5]` | 5 | `[2,3,4,5]` | 删除原头节点 |
| B05 | `[1,2,3,4,5]` | 1 | `[1,2,3,4]` | 删除最后一个节点 |
| B06 | `[1,2,3,4,5]` | 3 | `[1,2,4,5]` | 删除中间节点 |
| B07 | 30 个节点 `[1..30]` | 15 | `[1..14,16..30]` | 最大节点数、内部位置 |
| B08 | `[7,7,7,7]` | 2 | `[7,7,7]` | 值相同，仍须删除指定节点对象 |

### 2.2 白盒测试

| 关键状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| `dummy.next = head` | 任意合法输入 | 为原头节点提供统一前驱 |
| `length - n = 0` | `n == length` | 前驱停在 dummy，删除原头节点 |
| `n == 1` | 删除尾节点 | 前驱停在倒数第二个节点 |
| 快指针提前建立间距 | 任意合法输入 | `fast` 与 `slow` 的距离保持固定 |
| 快指针到达 `null` | `n == length` 或普通输入最终状态 | `slow` 正好停在待删除节点前面 |
| 删除连接 | 所有合法输入 | `prev.next` 越过目标节点，其他节点顺序不变 |
| 节点身份 | 节点值重复 | 删除的是指定位置的节点对象，而不是任意同值节点 |
| 结构完整性 | 删除前后 | 结果节点数量减少 1，顺序正确，且不成环 |

### 2.3 为什么需要前驱节点？

假设要删除节点 `4`：

```text
删除前：
dummy → 1 → 2 → 3 → 4 → 5 → null
                    ↑   ↑
                  prev target

修改：prev.next = target.next

删除后：
dummy → 1 → 2 → 3 ─────→ 5 → null
```

链表没有数组那样的连续下标。要让 `3` 不再指向 `4`，必须拿到 `3` 的引用。因此算法最终定位的目标不是“待删除节点”，而是“待删除节点的前驱”。`dummy` 让这个前驱在任何情况下都存在。

## 三、解法一：计算长度 + 虚拟头节点（Two Passes + Dummy）

### 3.1 核心思想

先完整遍历一次链表，统计节点总数 `length`。倒数第 `n` 个节点从头开始的 0-based 位置是 `length - n`，因此它的前驱正好是从 `dummy` 开始向后移动 `length - n` 步后到达的节点。

例如链表长度为 5，删除倒数第 2 个节点：目标节点是正数第 4 个节点，前驱是正数第 3 个节点。`length - n = 3`，从 dummy 移动 3 步就会到达该前驱。

这种方法需要两次遍历，但推导最直观，适合作为理解双指针方案的基准。

### 3.2 执行步骤

1. 创建 `dummy`，令 `dummy.next = head`。
2. 从 `head` 出发遍历链表，统计真实节点数量 `length`。
3. 计算 `steps = length - n`。
4. 令 `prev = dummy`，向后移动 `steps` 次。
5. 此时 `prev.next` 就是待删除节点，保存为 `removed`。
6. 执行 `prev.next = removed.next`，让前驱直接连接目标节点的后继。
7. 将 `removed.next` 置为 `null`，隔离被摘除节点，最后返回 `dummy.next`。

### 3.3 手工推演

输入：`head = 1 → 2 → 3 → 4 → 5`，`n = 2`。

| 步骤 | 操作 | `prev` 所在位置 | 说明 |
|---:|---|---|---|
| 1 | 创建 dummy | dummy | `dummy.next = 1` |
| 2 | 统计长度 | — | `length = 5` |
| 3 | 计算移动次数 | — | `steps = 5 - 2 = 3` |
| 4 | 第 1 步 | 1 | 从 dummy 到节点 1 |
| 5 | 第 2 步 | 2 | 继续前进 |
| 6 | 第 3 步 | 3 | 到达目标节点 4 的前驱 |
| 7 | 重连 | 3 | `3.next = 5` |

最终：`1 → 2 → 3 → 5 → null`。

如果 `n = 5`，则 `steps = 0`，`prev` 保持在 dummy，执行 `dummy.next = head.next` 即可删除原头节点，不需要单独写一个头节点分支。

### 3.4 正确性依据

设链表长度为 `L`，节点从头开始按 0-based 编号为 `0` 到 `L-1`。倒数第 `n` 个节点的编号为 `L-n`，它的前驱编号为 `L-n-1`。

虚拟头节点可视为编号 `-1`。从 dummy 出发移动 `L-n` 步，恰好到达编号 `L-n-1` 的节点，也就是待删除节点的前驱。当 `n=L` 时移动 0 步，前驱就是 dummy。

因此，算法定位的 `prev` 始终是正确前驱。把 `prev.next` 改为 `removed.next` 后，目标节点从返回链表中消失，其他节点的相对顺序不变，删除操作正确。

### 3.5 代码实现



::: code-group C|C++|Java|Python|JavaScript

```c
#include <stddef.h>

struct ListNode {
    int val;
    struct ListNode* next;
};

struct ListNode* removeNthFromEnd(struct ListNode* head, int n) {
    struct ListNode dummy = {0, head};
    int length = 0;

    // First traversal counts the number of real nodes.
    for (struct ListNode* p = head; p != NULL; p = p->next) length++;

    int steps = length - n;
    struct ListNode* prev = &dummy;
    // Move from the dummy node to the predecessor of the target node.
    while (steps > 0) {
        prev = prev->next;
        steps--;
    }

    // Detach the removed input node; its storage remains owned by the caller.
    struct ListNode* removed = prev->next;
    prev->next = removed->next;
    removed->next = NULL;
    return dummy.next;
}
```

```cpp
struct ListNode {
    int val;
    ListNode* next;
    ListNode(int x) : val(x), next(nullptr) {}
};

class Solution {
public:
    ListNode* removeNthFromEnd(ListNode* head, int n) {
        ListNode dummy(0);
        dummy.next = head;
        int length = 0;

        // Count the original list so the target''s forward position is known.
        for (ListNode* p = head; p != nullptr; p = p->next) length++;

        int steps = length - n;
        ListNode* prev = &dummy;
        // The dummy node makes deleting the original head an ordinary relink.
        while (steps-- > 0) prev = prev->next;

        // Isolate the removed node but do not delete caller-owned input storage.
        ListNode* removed = prev->next;
        prev->next = removed->next;
        removed->next = nullptr;
        return dummy.next;
    }
};
```

```java
class ListNode {
    int val;
    ListNode next;
    ListNode(int val) { this.val = val; }
}

class Solution {
    public ListNode removeNthFromEnd(ListNode head, int n) {
        ListNode dummy = new ListNode(0);
        dummy.next = head;
        int length = 0;

        // First pass obtains the list length without changing any links.
        for (ListNode p = head; p != null; p = p.next) length++;

        int steps = length - n;
        ListNode prev = dummy;
        // Move exactly to the node immediately before the one to remove.
        while (steps-- > 0) prev = prev.next;

        // Reconnect around the target; the removed object is no longer in the result.
        ListNode removed = prev.next;
        prev.next = removed.next;
        removed.next = null;
        return dummy.next;
    }
}
```

```python
class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next

class Solution:
    def removeNthFromEnd(self, head, n):
        dummy = ListNode(0, head)
        length = 0

        # Count nodes first; the target''s zero-based index is length - n.
        current = head
        while current is not None:
            length += 1
            current = current.next

        steps = length - n
        prev = dummy
        # Stop at the predecessor, not at the node that will be removed.
        while steps > 0:
            prev = prev.next
            steps -= 1

        # Bypass and isolate the removed node while preserving all other objects.
        removed = prev.next
        prev.next = removed.next
        removed.next = None
        return dummy.next
```

```javascript
class ListNode {
    constructor(val = 0, next = null) {
        this.val = val;
        this.next = next;
    }
}

var removeNthFromEnd = function(head, n) {
    const dummy = new ListNode(0, head);
    let length = 0;

    // The first pass measures the list without changing its structure.
    for (let current = head; current !== null; current = current.next) length++;

    let steps = length - n;
    let prev = dummy;
    // Dummy is position zero, so it can also be the predecessor of the old head.
    while (steps > 0) {
        prev = prev.next;
        steps--;
    }

    // Bypass the target reference and detach it from the returned chain.
    const removed = prev.next;
    prev.next = removed.next;
    removed.next = null;
    return dummy.next;
};
```

:::

### 3.6 复杂度分析

设链表长度为 `L`。

- **时间复杂度：** `O(L)`。第一次遍历统计长度，第二次最多移动 `L-n` 步，两个线性过程相加仍为 `O(L)`。
- **额外空间复杂度：** `O(1)`。只使用 dummy、prev、length、steps 等固定数量变量。
- **特点：** 需要两次遍历，但位置计算非常直观，适合作为正确性基准和调试方案。

## 四、解法二：虚拟头节点 + 快慢指针固定间距（One Pass）

### 4.1 核心思想

上一种方法先计算总长度，再计算目标节点的位置。能否不提前知道总长度，直接找到目标节点的前驱？

可以让两个指针保持固定距离：先让 `fast` 从 dummy 出发领先 `slow` `n+1` 条边，然后让两个指针同步前进，直到 `fast` 走到 `null`。此时 `slow` 恰好停在待删除节点的前驱。

这里的 `n+1` 与循环条件 `fast != null` 是配套的：

- `dummy` 到原头节点也算一条边；
- `fast` 先走 `n+1` 条边；
- 之后每轮 `fast`、`slow` 各走一条边；
- 当 `fast` 走出尾节点变成 `null` 时，`slow` 正好位于目标节点之前。

**注意：不能把循环条件随意改成 `fast.next != null`。** 如果先走了 `n+1` 步，却只在 `fast` 到尾节点时停止，`slow` 会少走一步，定位结果就会偏前。

### 4.2 执行步骤

1. 创建 `dummy`，令 `dummy.next = head`。
2. 初始化 `fast = dummy`、`slow = dummy`。
3. 让 `fast` 先移动 `n+1` 次。
4. 当 `fast != null` 时，每轮让 `fast = fast.next`、`slow = slow.next`。
5. 循环结束时，`fast == null`，`slow` 指向待删除节点的前驱。
6. 保存 `removed = slow.next`，执行 `slow.next = removed.next`。
7. 将 `removed.next` 置为 `null`，返回 `dummy.next`。

### 4.3 手工推演

输入：`1 → 2 → 3 → 4 → 5`，`n = 2`。

先从 dummy 让 `fast` 走 `n+1=3` 条边：

```text
dummy → 1 → 2 → 3 → 4 → 5 → null
                      ↑
                    fast
slow 仍在 dummy
```

随后同步移动：

| 同步轮次 | `fast` | `slow` | 说明 |
|---:|---|---|---|
| 初始 | 3 | dummy | 两指针相差 3 条边 |
| 1 | 4 | 1 | 同时前进一步 |
| 2 | 5 | 2 | 间距不变 |
| 3 | null | 3 | fast 越过尾节点，slow 到达目标 4 的前驱 |

此时执行 `slow.next = slow.next.next`，也就是让节点 3 直接连接节点 5，得到 `1 → 2 → 3 → 5`。

如果 `n=5`，fast 先走 6 条边后就变成 `null`，同步循环不执行，slow 保持在 dummy，于是可以直接删除原头节点。这正是 dummy 的价值。

### 4.4 正确性依据

设链表有 `L` 个真实节点，把 dummy 视为位置 0，真实节点依次处于位置 `1...L`，`null` 视为位置 `L+1`。

fast 先从位置 0 前进 `n+1` 条边，到达位置 `n+1`。之后每次同步前进，fast 与 slow 的位置差始终为 `n+1`。当 fast 到达位置 `L+1`（即 `null`）时，slow 的位置为：

\\[
(L+1)-(n+1)=L-n
\\]

位置 `L-n` 对应的正是倒数第 `n` 个节点的前驱：当 `n=L` 时位置为 0，即 dummy；其他情况则是某个真实节点。

因此，循环结束时 `slow.next` 必然是待删除节点。把 `slow.next` 改为其后继即可完成删除，且其他节点顺序不变。

### 4.5 代码实现



::: code-group C|C++|Java|Python|JavaScript

```c
#include <stddef.h>

struct ListNode {
    int val;
    struct ListNode* next;
};

struct ListNode* removeNthFromEnd(struct ListNode* head, int n) {
    struct ListNode dummy = {0, head};
    struct ListNode* fast = &dummy;
    struct ListNode* slow = &dummy;

    // Create a gap of n + 1 links so slow will stop before the target.
    for (int i = 0; i < n + 1; i++) fast = fast->next;

    // Move fast to null and move slow by the same number of links.
    while (fast != NULL) {
        fast = fast->next;
        slow = slow->next;
    }

    // slow is the predecessor; detach the target without freeing caller-owned memory.
    struct ListNode* removed = slow->next;
    slow->next = removed->next;
    removed->next = NULL;
    return dummy.next;
}
```

```cpp
struct ListNode {
    int val;
    ListNode* next;
    ListNode(int x) : val(x), next(nullptr) {}
};

class Solution {
public:
    ListNode* removeNthFromEnd(ListNode* head, int n) {
        ListNode dummy(0);
        dummy.next = head;
        ListNode* fast = &dummy;
        ListNode* slow = &dummy;

        // Advance fast n + 1 links to establish the required fixed gap.
        for (int i = 0; i < n + 1; i++) fast = fast->next;

        // When fast reaches nullptr, slow is exactly before the target node.
        while (fast != nullptr) {
            fast = fast->next;
            slow = slow->next;
        }

        // Relink around the target; input node memory remains caller-owned.
        ListNode* removed = slow->next;
        slow->next = removed->next;
        removed->next = nullptr;
        return dummy.next;
    }
};
```

```java
class ListNode {
    int val;
    ListNode next;
    ListNode(int val) { this.val = val; }
}

class Solution {
    public ListNode removeNthFromEnd(ListNode head, int n) {
        ListNode dummy = new ListNode(0);
        dummy.next = head;
        ListNode fast = dummy;
        ListNode slow = dummy;

        // Move fast n + 1 links first; the extra link accounts for the predecessor.
        for (int i = 0; i < n + 1; i++) fast = fast.next;

        // Use fast == null as the stopping condition, including n == list length.
        while (fast != null) {
            fast = fast.next;
            slow = slow.next;
        }

        // slow.next is guaranteed to exist because 1 <= n <= list length.
        ListNode removed = slow.next;
        slow.next = removed.next;
        removed.next = null;
        return dummy.next;
    }
}
```

```python
class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next

class Solution:
    def removeNthFromEnd(self, head, n):
        dummy = ListNode(0, head)
        fast = slow = dummy

        # Advance fast n + 1 links so the gap includes the target''s predecessor.
        for _ in range(n + 1):
            fast = fast.next

        # Stop only after fast has moved one link beyond the tail to None.
        while fast is not None:
            fast = fast.next
            slow = slow.next

        # The slow reference now points to the node before the one to remove.
        removed = slow.next
        slow.next = removed.next
        removed.next = None
        return dummy.next
```

```javascript
class ListNode {
    constructor(val = 0, next = null) {
        this.val = val;
        this.next = next;
    }
}

var removeNthFromEnd = function(head, n) {
    const dummy = new ListNode(0, head);
    let fast = dummy;
    let slow = dummy;

    // Establish a gap of n + 1 links before moving the two references together.
    for (let i = 0; i < n + 1; i++) fast = fast.next;

    // The loop ends when fast becomes null, even when the head is the target.
    while (fast !== null) {
        fast = fast.next;
        slow = slow.next;
    }

    // The target is slow.next; bypass it and isolate the detached object.
    const removed = slow.next;
    slow.next = removed.next;
    removed.next = null;
    return dummy.next;
};
```

:::

### 4.6 复杂度分析

设链表长度为 `L`。

- **时间复杂度：** `O(L)`。fast 先走 `n+1` 步，随后最多再走 `L-n` 步；slow 只在第二阶段同步移动，总体仍是线性时间。
- **额外空间复杂度：** `O(1)`。只使用 dummy、fast、slow 和一个 removed 引用。
- **特点：** 只需一次沿链表方向的扫描，不必提前统计长度；是面试中更值得优先掌握的方案。

## 五、总结：两种解法如何选择？

| 比较维度 | 长度计算法 | 快慢指针固定间距 |
|---|---|---|
| 遍历次数 | 两次 | 一次 |
| 核心思想 | `length - n` 定位前驱 | 先建立 `n+1` 条边的间距，再同步走到 null |
| 时间复杂度 | `O(L)` | `O(L)` |
| 额外空间 | `O(1)` | `O(1)` |
| dummy 的作用 | 统一处理删除头节点 | 统一处理删除头节点，并作为双指针起点 |
| 主要难点 | 下标换算 | 固定间距与终止条件必须配套 |
| 推荐场景 | 建立直觉、容易调试 | 面试首选、一趟扫描 |

**题型识别信号：** 当题目要求“倒数第 K 个节点”，而单链表只能从头向后走时，可以考虑先统计长度，或者使用快慢指针制造固定距离差。若最终需要删除节点，记住必须定位它的前驱，dummy 可以消除头节点的特殊分支。

**面试表达：** “我先创建 dummy 指向 head。fast 从 dummy 先走 `n+1` 步，再和 slow 同步走到 fast 为 null。由于两者间距始终固定，slow 最终正好是目标节点的前驱。然后跳过 `slow.next` 即可。时间 `O(L)`，额外空间 `O(1)`。”

**必须记住：** 本文采用的是“先走 `n+1` 步，随后 `while (fast != null)`”这一组配套写法。不要把它与“先走 `n` 步，随后 `while (fast.next != null)`”混合，否则会出现偏移一位的错误。', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-24', 'LeetCode 24. 两两交换链表中的节点：迭代重连与递归交换', '两两交换链表节点要求改变节点之间的 next 连接，不能只交换节点值。本文先用 dummy + prev 维护已处理前缀，再通过 first、second、nextPair 三个引用完成局部重连，随后从递归出口和回溯连接解释递归方案。重点分析奇数长度尾节点、Java 对象引用、节点身份顺序，以及迭代 `O(1)` 空间与递归调用栈之间的取舍。', '## 一、题目描述

**题目：** 两两交换链表中的节点（Swap Nodes in Pairs）  
**题目来源：** [LeetCode 24. 两两交换链表中的节点](https://leetcode.cn/problems/swap-nodes-in-pairs/)  
**题目难度：** 中等  
**所属专题：** 链表 / 虚拟头节点 / 局部指针重连 / 递归

给定一个链表，两两交换其中相邻的节点，并返回交换后链表的头节点。题目明确要求：**不能修改节点内部的值，只能进行节点交换。**

**输入：** 单链表头节点 `head`。  
**输出：** 每两个相邻节点交换位置后的链表头节点。

**官方示例：**

```text
示例 1：
head = [1,2,3,4]
输出：[2,1,4,3]

示例 2：
head = []
输出：[]

示例 3：
head = [1]
输出：[1]
```

**数据约束：**

- 链表节点数范围为 `0～100`。
- `0 <= Node.val <= 100`。
- 必须交换节点连接关系，不能只交换 `val`。
- 如果节点数量为奇数，最后一个没有配对的节点保持原位。

**容易误解的地方：**

1. `[1,2,3,4]` 变成 `[2,1,4,3]`，表示节点对象的顺序改变，不是把四个节点的 `val` 两两交换后假装完成。
2. 每次交换两个节点时，需要保存当前 pair 后面的链表入口，否则改写 `next` 后可能丢失未处理部分。
3. 第一对节点交换后，原头节点会变成新头节点的后继；因此需要 dummy 统一管理头节点变化。
4. 奇数长度链表最后会剩下一个节点，它没有第二个节点与之交换，必须原样接回。
5. JavaScript 和 Java 中判断两个节点是不是同一个节点，要比较对象引用（`===` / `==`），不能只比较 `val`。
6. 迭代方案只使用固定数量引用；递归方案每次处理一对节点，调用栈深度约为 `ceil(n/2)`。

## 二、测试用例

### 2.1 黑盒测试

| 编号 | 输入链表 | 期望输出 | 测试目的 |
|---|---|---|---|
| B01 | `[1,2,3,4]` | `[2,1,4,3]` | 官方典型偶数长度 |
| B02 | `[]` | `[]` | 空链表 |
| B03 | `[1]` | `[1]` | 单节点 |
| B04 | `[1,2]` | `[2,1]` | 只有一对 |
| B05 | `[1,2,3]` | `[2,1,3]` | 奇数长度，尾节点保留 |
| B06 | `[1,2,3,4,5,6]` | `[2,1,4,3,6,5]` | 多组连续交换 |
| B07 | `[7,7,7,7,7]` | `[7,7,7,7,7]` | 值相同，必须检查对象身份 |
| B08 | 100 个节点 `[1..100]` | `[2,1,4,3,...,100,99]` | 最大规模压力 |

### 2.2 白盒测试

| 关键状态 | 触发输入 | 应观察的行为 |
|---|---|---|
| 空链表 | `head == null` | 直接返回 `null` |
| 单节点 | `head.next == null` | 不交换，返回原节点 |
| 完整 pair | 至少两个节点 | 保存 first、second、nextPair 后再重连 |
| pair 入口 | 第一对节点 | dummy.next 更新为 second，头节点随之改变 |
| pair 内部连接 | `[1,2]` | `second.next = first` |
| pair 与后缀连接 | `[1,2,3,4]` | `first.next` 指向下一对的入口 |
| 奇数尾节点 | `[1,2,3]` | 最后的 3 不被丢弃或错误交换 |
| 节点身份 | 重复值节点 | 输出引用顺序必须按原节点成对交换 |

### 2.3 一次局部交换需要修改哪三条边？

原结构：

```text
prev → first → second → nextPair
```

交换后：

```text
prev → second → first → nextPair
```

对应三条连接操作：

```text
prev.next   = second
second.next = first
first.next  = nextPair
```

`nextPair` 必须在修改前保存。否则，当 `second.next` 被改成 `first` 后，原本通往后续链表的连接就可能丢失。

## 三、解法一：虚拟头节点 + 迭代局部重连（Dummy + Iteration）

### 3.1 核心思想

从链表头部开始，每次只处理两个相邻节点。使用 `dummy` 指向原头节点，并让 `prev` 指向当前待交换 pair 的前驱。

每轮先保存三个引用：

- `first = prev.next`：当前 pair 的第一个节点；
- `second = first.next`：当前 pair 的第二个节点；
- `nextPair = second.next`：下一对节点的入口。

然后按顺序修改三条连接，把 `second` 放到 `first` 前面。交换完成后，原来的 `first` 已经变成这一对的尾节点，因此让 `prev = first`，继续处理下一对。

循环条件是 `prev.next != null && prev.next.next != null`，保证每次进入循环时一定有两个节点。若最后只剩一个节点，循环自然结束，它保持原位置。

### 3.2 执行步骤

1. 创建 `dummy`，令 `dummy.next = head`，初始化 `prev = dummy`。
2. 当 `prev.next` 和 `prev.next.next` 都存在时，说明当前至少有两个节点。
3. 保存 `first`、`second` 和 `nextPair`。
4. 令 `prev.next = second`，让前驱先指向第二个节点。
5. 令 `second.next = first`，完成 pair 内部反向连接。
6. 令 `first.next = nextPair`，把交换后的 pair 接回未处理后缀。
7. 令 `prev = first`，它现在是当前 pair 的尾节点。
8. 循环结束后返回 `dummy.next`。

### 3.3 手工推演

输入：`1 → 2 → 3 → 4 → 5`。

| 轮次 | `prev` | `first` | `second` | `nextPair` | 本轮结果 |
|---:|---|---|---|---|---|
| 初始 | dummy | — | — | — | `dummy→1→2→3→4→5` |
| 1 | dummy | 1 | 2 | 3 | `dummy→2→1→3→4→5` |
| 2 | 1 | 3 | 4 | 5 | `dummy→2→1→4→3→5` |
| 结束 | 3 | — | — | — | 剩余节点 5 不足一对，保留原位 |

最终：`2 → 1 → 4 → 3 → 5`。

注意第二轮开始时，`prev` 指向的是第一轮交换后的节点 1，而不是节点 2。因为节点 1 已经成为第一对的尾节点，下一对必须接在它后面。

### 3.4 正确性依据

在每轮开始时，链表可分为三部分：dummy 后已经完成交换的前缀、由 `prev` 指向的前驱、以及尚未处理的后缀。前缀已经满足两两交换要求，后缀保持原始顺序。

当前后缀至少有两个节点时，算法先保存 `nextPair`，因此未处理部分不会丢失。随后把第二个节点接到前驱后面，把第一个节点接到第二个节点后面，再把第一个节点接到 `nextPair`。这恰好完成当前 pair 的交换，且不改变 pair 之外节点的相对顺序。

每轮处理两个节点，`prev` 随后移动到当前 pair 的尾部，因此未处理节点数量严格减少。循环结束时，后缀最多剩余一个节点，该节点无需交换。故所有完整 pair 均被交换一次，奇数尾节点保持原位，算法正确。

### 3.5 代码实现



::: code-group C|C++|Java|Python|JavaScript

```c
#include <stddef.h>

struct ListNode {
    int val;
    struct ListNode* next;
};

struct ListNode* swapPairs(struct ListNode* head) {
    struct ListNode dummy = {0, head};
    struct ListNode* prev = &dummy;

    // A complete pair exists only when both first and second are non-null.
    while (prev->next != NULL && prev->next->next != NULL) {
        struct ListNode* first = prev->next;
        struct ListNode* second = first->next;
        struct ListNode* nextPair = second->next;

        // Reconnect the three edges so second becomes the head of this pair.
        prev->next = second;
        second->next = first;
        first->next = nextPair;

        // The old first node is now the pair tail and precedes the next pair.
        prev = first;
    }
    return dummy.next;
}
```

```cpp
struct ListNode {
    int val;
    ListNode* next;
    ListNode(int x) : val(x), next(nullptr) {}
};

class Solution {
public:
    ListNode* swapPairs(ListNode* head) {
        ListNode dummy(0);
        dummy.next = head;
        ListNode* prev = &dummy;

        // Do not start a swap unless two adjacent nodes are available.
        while (prev->next != nullptr && prev->next->next != nullptr) {
            ListNode* first = prev->next;
            ListNode* second = first->next;
            ListNode* nextPair = second->next;

            // Rewire links; swapping only the val fields would violate the problem.
            prev->next = second;
            second->next = first;
            first->next = nextPair;

            // Continue from the tail of the pair that was just swapped.
            prev = first;
        }
        return dummy.next;
    }
};
```

```java
class ListNode {
    int val;
    ListNode next;
    ListNode(int val) { this.val = val; }
}

class Solution {
    public ListNode swapPairs(ListNode head) {
        ListNode dummy = new ListNode(0);
        dummy.next = head;
        ListNode prev = dummy;

        // A pair can be swapped only if first and second both exist.
        while (prev.next != null && prev.next.next != null) {
            ListNode first = prev.next;
            ListNode second = first.next;
            ListNode nextPair = second.next;

            // Change node references, not the values stored inside the nodes.
            prev.next = second;
            second.next = first;
            first.next = nextPair;

            // first is now the tail of this pair and the predecessor of the next pair.
            prev = first;
        }
        return dummy.next;
    }
}
```

```python
class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next

class Solution:
    def swapPairs(self, head):
        dummy = ListNode(0, head)
        prev = dummy

        # Stop when fewer than two nodes remain; a final single node stays in place.
        while prev.next is not None and prev.next.next is not None:
            first = prev.next
            second = first.next
            next_pair = second.next

            # Reverse the two links inside this pair without changing either value.
            prev.next = second
            second.next = first
            first.next = next_pair

            # The first node moved to the pair tail, so it becomes the next predecessor.
            prev = first
        return dummy.next
```

```javascript
class ListNode {
    constructor(val = 0, next = null) {
        this.val = val;
        this.next = next;
    }
}

var swapPairs = function(head) {
    const dummy = new ListNode(0, head);
    let prev = dummy;

    // Require two nodes before touching the current pair.
    while (prev.next !== null && prev.next.next !== null) {
        const first = prev.next;
        const second = first.next;
        const nextPair = second.next;

        // Reconnect references so the second node becomes the pair''s first node.
        prev.next = second;
        second.next = first;
        first.next = nextPair;

        // The old first node is now the tail and anchors the next iteration.
        prev = first;
    }
    return dummy.next;
};
```

:::

### 3.6 复杂度分析

设链表长度为 `n`。

- **时间复杂度：** `O(n)`。每轮处理两个节点，每个节点只参与一次交换或一次尾部保留。
- **额外空间复杂度：** `O(1)`。只使用 dummy、prev、first、second、nextPair 等固定数量引用，不创建新链表节点。
- **节点空间：** 输入节点全部复用，C/C++ 不需要为交换过程分配或释放节点内存；节点仍由原调用方持有。

## 四、解法二：递归交换（Recursive Pair Swap）

### 4.1 核心思想

把链表拆成“当前两个节点”和“剩余后缀”两部分。若当前不足两个节点，直接返回；否则交换当前 pair，并递归处理后缀。

设当前头节点为 `first`，它的后继为 `second`，再保存 `nextPair = second.next`。当前 pair 交换后，`second` 成为这一段的新头节点，`first` 成为这一段的尾节点。尾节点应该连接到后面已经递归交换好的链表：

```text
second.next = first
first.next = swapPairs(nextPair)
return second
```

递归函数返回的是“当前后缀两两交换后的新头节点”，因此不需要额外 dummy。

### 4.2 执行步骤

1. 如果 `head == null` 或 `head.next == null`，当前后缀不足两个节点，直接返回 `head`。
2. 保存 `first = head`、`second = head.next`。
3. 保存 `nextPair = second.next`，保护尚未处理的后缀。
4. 令 `second.next = first`，交换当前两个节点。
5. 递归调用 `swapPairs(nextPair)`，得到后缀交换后的新头节点。
6. 令 `first.next` 指向递归结果。
7. 返回 `second`，因为它是当前后缀交换后的新头节点。

### 4.3 手工推演

输入：`1 → 2 → 3 → 4 → 5`。

递归深入：

```text
swapPairs(1→2→3→4→5)
  当前交换 1、2，递归处理 3→4→5
    当前交换 3、4，递归处理 5
      只有节点 5，直接返回 5
```

递归回溯：

| 回溯层 | 当前 pair | 递归返回的后缀 | 当前返回头节点 |
|---:|---|---|---|
| 1 | `3、4` | `5` | `4→3→5` |
| 2 | `1、2` | `4→3→5` | `2→1→4→3→5` |

最终：`2 → 1 → 4 → 3 → 5`。

### 4.4 正确性依据

递归出口中，剩余节点数为 0 或 1，不存在可交换的完整 pair，直接返回原后缀就是正确结果。

对于至少有两个节点的情况，`second.next = first` 明确交换了当前 pair 的顺序。递归调用根据归纳假设返回后缀的正确交换结果，再由 `first.next` 把当前 pair 与后缀连接起来。当前返回头节点 `second`，所以当前整个后缀也满足两两交换要求。

每次递归都跳过当前两个节点，问题规模至少减少 2，最终必然到达 0 或 1 个节点的出口。因此整个链表的每一对节点恰好交换一次，最后的奇数节点保持原位，算法正确。

### 4.5 代码实现



::: code-group C|C++|Java|Python|JavaScript

```c
#include <stddef.h>

struct ListNode {
    int val;
    struct ListNode* next;
};

struct ListNode* swapPairs(struct ListNode* head) {
    // Empty and single-node suffixes cannot form a complete pair.
    if (head == NULL || head->next == NULL) return head;

    struct ListNode* first = head;
    struct ListNode* second = head->next;
    struct ListNode* nextPair = second->next;

    // Put the second node first, then recursively connect the remaining suffix.
    second->next = first;
    first->next = swapPairs(nextPair);
    return second;
}
```

```cpp
struct ListNode {
    int val;
    ListNode* next;
    ListNode(int x) : val(x), next(nullptr) {}
};

class Solution {
public:
    ListNode* swapPairs(ListNode* head) {
        // Base case: zero or one remaining node is already in the required order.
        if (head == nullptr || head->next == nullptr) return head;

        ListNode* first = head;
        ListNode* second = head->next;
        ListNode* nextPair = second->next;

        // Reverse this pair, then attach the recursively swapped suffix.
        second->next = first;
        first->next = swapPairs(nextPair);
        return second;
    }
};
```

```java
class ListNode {
    int val;
    ListNode next;
    ListNode(int val) { this.val = val; }
}

class Solution {
    public ListNode swapPairs(ListNode head) {
        // No complete pair remains when the suffix has zero or one node.
        if (head == null || head.next == null) return head;

        ListNode first = head;
        ListNode second = head.next;
        ListNode nextPair = second.next;

        // Reverse the current pair and connect its tail to the recursive result.
        second.next = first;
        first.next = swapPairs(nextPair);
        return second;
    }
}
```

```python
class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next

class Solution:
    def swapPairs(self, head):
        # A zero-node or one-node suffix is the recursion base case.
        if head is None or head.next is None:
            return head

        first = head
        second = head.next
        next_pair = second.next

        # Put second before first, then connect first to the swapped remainder.
        second.next = first
        first.next = self.swapPairs(next_pair)
        return second
```

```javascript
class ListNode {
    constructor(val = 0, next = null) {
        this.val = val;
        this.next = next;
    }
}

var swapPairs = function(head) {
    // Stop when fewer than two nodes remain to form a pair.
    if (head === null || head.next === null) return head;

    const first = head;
    const second = head.next;
    const nextPair = second.next;

    // Reverse the current pair and let recursion process all later pairs.
    second.next = first;
    first.next = swapPairs(nextPair);
    return second;
};
```

:::

### 4.6 复杂度分析

设链表长度为 `n`。

- **时间复杂度：** `O(n)`。每层处理两个节点，总共约 `ceil(n/2)` 层。
- **额外空间复杂度：** `O(n)`。递归调用栈深度为 `O(ceil(n/2))`，渐近仍为 `O(n)`；算法本身不创建新链表节点。
- **递归深度风险：** 官方最多 100 个节点，递归深度最多 50 层，风险很低。若链表规模扩大到数万或更高，优先使用迭代方案。

## 五、总结：两种解法如何选择？

| 比较维度 | 迭代局部重连 | 递归交换 |
|---|---|---|
| 核心思想 | 用 dummy 与 prev 逐对重连 | 交换当前 pair，再递归处理后缀 |
| 时间复杂度 | `O(n)` | `O(n)` |
| 额外空间 | `O(1)` | `O(n)` 调用栈 |
| 是否创建新节点 | 否 | 否 |
| 是否修改节点值 | 否 | 否 |
| 主要难点 | 三条连接的修改顺序 | 保存后缀并理解递归返回头节点 |
| 面试推荐 | 首选，指针变化可控 | 作为递归建模补充 |

**题型识别信号：** 题目要求“相邻节点按固定大小分组交换”，并明确禁止修改节点值时，应优先考虑局部指针重连。若每次只需处理固定数量的节点，再把剩余后缀交给相同函数处理，也可以考虑递归。

**面试表达：** “我使用 dummy 统一处理头节点变化。每轮先保存 first、second 和 nextPair，再修改 prev.next、second.next、first.next 三条边。交换后 first 成为当前 pair 的尾节点，所以 prev 移动到 first。每个节点只处理常数次，时间 `O(n)`、额外空间 `O(1)`。”

**必须记住：** 这道题考的是链表连接关系，而不是数值交换。每次交换前先保存下一对入口，重连时保证前驱、当前 pair、未处理后缀三部分始终连通。', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-25', 'LeetCode 25｜K 个一组翻转链表', 'K 个一组翻转链表（Reverse Nodes in k-Group，困难）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** K 个一组翻转链表（Reverse Nodes in k-Group）

**题目来源：** [LeetCode 25. K 个一组翻转链表](https://leetcode.cn/problems/reverse-nodes-in-k-group/)
**题目难度：** 困难
**所属专题：** 链表

给你一个链表，每 `k` 个节点一组进行翻转，返回翻转后的链表。若剩余节点不足 `k` 个，则保持原有顺序。

**输入：** 链表头节点 `head` 与正整数 `k`。
**输出：** 翻转后的链表头节点。

**示例：** `head = [1,2,3,4,5]`，`k = 2`，结果为 `[2,1,4,3,5]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-138', 'LeetCode 138｜随机链表的复制', '随机链表的复制（Copy List with Random Pointer，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 随机链表的复制（Copy List with Random Pointer）

**题目来源：** [LeetCode 138. 随机链表的复制](https://leetcode.cn/problems/copy-list-with-random-pointer/)
**题目难度：** 中等
**所属专题：** 链表

给定一个链表，每个节点除 `next` 外还有一个 `random` 指针指向链表中任意节点或 `null`。请深拷贝该链表并返回新链表的头节点。

**输入：** 原链表头节点 `head`。
**输出：** 深拷贝后的新链表头节点，`next` 与 `random` 结构一致。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-148', 'LeetCode 148｜排序链表', '排序链表（Sort List，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 排序链表（Sort List）

**题目来源：** [LeetCode 148. 排序链表](https://leetcode.cn/problems/sort-list/)
**题目难度：** 中等
**所属专题：** 链表

给定一个链表，将其按升序排序并返回排序后的链表。要求时间复杂度不超过 `O(n log n)`。

**输入：** 链表头节点 `head`。
**输出：** 升序排序后的链表头节点。

**示例：** `[4,2,1,3]` 排序为 `[1,2,3,4]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-23', 'LeetCode 23｜合并 K 个升序链表', '合并 K 个升序链表（Merge k Sorted Lists，困难）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 合并 K 个升序链表（Merge k Sorted Lists）

**题目来源：** [LeetCode 23. 合并 K 个升序链表](https://leetcode.cn/problems/merge-k-sorted-lists/)
**题目难度：** 困难
**所属专题：** 链表

合并 `k` 个升序链表为一个升序链表并返回。

**输入：** 链表数组 `lists`。
**输出：** 合并后的升序链表头节点。

**示例：** `lists = [[1,4,5],[1,3,4],[2,6]]`，合并为 `[1,1,2,3,4,4,5,6]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-146', 'LeetCode 146｜LRU 缓存', 'LRU 缓存（LRU Cache，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** LRU 缓存（LRU Cache）

**题目来源：** [LeetCode 146. LRU 缓存](https://leetcode.cn/problems/lru-cache/)
**题目难度：** 中等
**所属专题：** 链表

设计并实现一个满足 LRU（最近最少使用）缓存约束的数据结构，支持 `get` 与 `put` 操作，要求 `get` 与 `put` 均为 `O(1)`。

**输入：** 容量 `capacity` 及一系列 `get(key)`、`put(key, value)` 操作。
**输出：** `get` 返回对应值，不存在返回 `-1`；`put` 时若超出容量则逐出最久未使用的键。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-94', 'LeetCode 94｜二叉树的中序遍历', '二叉树的中序遍历（Binary Tree Inorder Traversal，简单）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 二叉树的中序遍历（Binary Tree Inorder Traversal）

**题目来源：** [LeetCode 94. 二叉树的中序遍历](https://leetcode.cn/problems/binary-tree-inorder-traversal/)
**题目难度：** 简单
**所属专题：** 二叉树

给定二叉树的根节点，返回其节点值的中序遍历序列（左子树 → 根 → 右子树）。

**输入：** 二叉树根节点 `root`。
**输出：** 中序遍历得到的节点值列表。

**示例：** 树 `[1,null,2,3]` 的中序遍历为 `[1,3,2]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-104', 'LeetCode 104｜二叉树的最大深度', '二叉树的最大深度（Maximum Depth of Binary Tree，简单）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 二叉树的最大深度（Maximum Depth of Binary Tree）

**题目来源：** [LeetCode 104. 二叉树的最大深度](https://leetcode.cn/problems/maximum-depth-of-binary-tree/)
**题目难度：** 简单
**所属专题：** 二叉树

给定二叉树根节点，返回其最大深度（从根节点到最远叶子节点的最长路径上的节点数）。

**输入：** 根节点 `root`。
**输出：** 最大深度。

**示例：** `[3,9,20,null,null,15,7]` 的最大深度为 `3`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-226', 'LeetCode 226｜翻转二叉树', '翻转二叉树（Invert Binary Tree，简单）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 翻转二叉树（Invert Binary Tree）

**题目来源：** [LeetCode 226. 翻转二叉树](https://leetcode.cn/problems/invert-binary-tree/)
**题目难度：** 简单
**所属专题：** 二叉树

给定二叉树根节点，翻转这棵二叉树（交换每个节点的左右子树），返回翻转后的根节点。

**输入：** 根节点 `root`。
**输出：** 翻转后的根节点。

**示例：** `[4,2,7,1,3,6,9]` 翻转为 `[4,7,2,9,6,3,1]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-101', 'LeetCode 101｜对称二叉树', '对称二叉树（Symmetric Tree，简单）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 对称二叉树（Symmetric Tree）

**题目来源：** [LeetCode 101. 对称二叉树](https://leetcode.cn/problems/symmetric-tree/)
**题目难度：** 简单
**所属专题：** 二叉树

判断一棵二叉树是否轴对称（以根节点为中心左右镜像对称）。

**输入：** 根节点 `root`。
**输出：** 对称返回 `true`，否则 `false`。

**示例：** `[1,2,2,3,4,4,3]` 对称；`[1,2,2,null,3,null,3]` 不对称。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-543', 'LeetCode 543｜二叉树的直径', '二叉树的直径（Diameter of Binary Tree，简单）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 二叉树的直径（Diameter of Binary Tree）

**题目来源：** [LeetCode 543. 二叉树的直径](https://leetcode.cn/problems/diameter-of-binary-tree/)
**题目难度：** 简单
**所属专题：** 二叉树

给定二叉树根节点，返回树的直径（任意两个节点之间最长路径的边数）。

**输入：** 根节点 `root`。
**输出：** 直径（最长路径的边数）。

**示例：** `[1,2,3,4,5]` 的直径为 `3`（路径 `4-2-1-3` 或 `5-2-1-3`）。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-102', 'LeetCode 102｜二叉树的层序遍历', '二叉树的层序遍历（Binary Tree Level Order Traversal，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 二叉树的层序遍历（Binary Tree Level Order Traversal）

**题目来源：** [LeetCode 102. 二叉树的层序遍历](https://leetcode.cn/problems/binary-tree-level-order-traversal/)
**题目难度：** 中等
**所属专题：** 二叉树

给定二叉树根节点，返回其层序遍历结果（逐层从左到右，每层为一个子数组）。

**输入：** 根节点 `root`。
**输出：** 层序遍历的二维列表。

**示例：** `[3,9,20,null,null,15,7]` 的结果为 `[[3],[9,20],[15,7]]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-108', 'LeetCode 108｜将有序数组转换为二叉搜索树', '将有序数组转换为二叉搜索树（Convert Sorted Array to Binary Search Tree，简单）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 将有序数组转换为二叉搜索树（Convert Sorted Array to Binary Search Tree）

**题目来源：** [LeetCode 108. 将有序数组转换为二叉搜索树](https://leetcode.cn/problems/convert-sorted-array-to-binary-search-tree/)
**题目难度：** 简单
**所属专题：** 二叉树

给定一个升序整数数组，将其转换为一棵高度平衡的二叉搜索树（每个节点的左右子树高度差不超过 1）。

**输入：** 升序数组 `nums`。
**输出：** 高度平衡的二叉搜索树根节点。

**示例：** `[-10,-3,0,5,9]` 可构造为以 `0` 为根的平衡 BST。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-98', 'LeetCode 98｜验证二叉搜索树', '验证二叉搜索树（Validate Binary Search Tree，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 验证二叉搜索树（Validate Binary Search Tree）

**题目来源：** [LeetCode 98. 验证二叉搜索树](https://leetcode.cn/problems/validate-binary-search-tree/)
**题目难度：** 中等
**所属专题：** 二叉树

给定二叉树根节点，判断其是否为有效的二叉搜索树（左子树所有值小于根、右子树所有值大于根，且左右子树也满足）。

**输入：** 根节点 `root`。
**输出：** 有效返回 `true`，否则 `false`。

**示例：** `[2,1,3]` 有效；`[5,1,4,null,null,3,6]` 无效。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-230', 'LeetCode 230｜二叉搜索树中第 K 小的元素', '二叉搜索树中第 K 小的元素（Kth Smallest Element in a BST，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 二叉搜索树中第 K 小的元素（Kth Smallest Element in a BST）

**题目来源：** [LeetCode 230. 二叉搜索树中第 K 小的元素](https://leetcode.cn/problems/kth-smallest-element-in-a-bst/)
**题目难度：** 中等
**所属专题：** 二叉树

给定二叉搜索树根节点和一个整数 `k`，返回其中序遍历序列的第 `k` 个元素（即第 `k` 小的值）。

**输入：** 根节点 `root` 与整数 `k`。
**输出：** 第 `k` 小的元素值。

**示例：** `[3,1,4,null,2]`，`k=1` 返回 `1`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-199', 'LeetCode 199｜二叉树的右视图', '二叉树的右视图（Binary Tree Right Side View，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 二叉树的右视图（Binary Tree Right Side View）

**题目来源：** [LeetCode 199. 二叉树的右视图](https://leetcode.cn/problems/binary-tree-right-side-view/)
**题目难度：** 中等
**所属专题：** 二叉树

给定二叉树根节点，返回从右侧看这棵树时能看到的节点值（每层最右侧的节点）。

**输入：** 根节点 `root`。
**输出：** 右视图节点值列表（自上而下）。

**示例：** `[1,2,3,null,5,null,4]` 的右视图为 `[1,3,4]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-114', 'LeetCode 114｜二叉树展开为链表', '二叉树展开为链表（Flatten Binary Tree to Linked List，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 二叉树展开为链表（Flatten Binary Tree to Linked List）

**题目来源：** [LeetCode 114. 二叉树展开为链表](https://leetcode.cn/problems/flatten-binary-tree-to-linked-list/)
**题目难度：** 中等
**所属专题：** 二叉树

给定二叉树根节点，将其展开为一个单链表（按先序遍历顺序，每个节点左子指针为空、右子指针指向下一个节点），要求原地修改。

**输入：** 根节点 `root`。
**输出：** 原地展开后的根节点（链表形态）。

**示例：** `[1,2,5,3,4,null,6]` 展开为 `1 -> 2 -> 3 -> 4 -> 5 -> 6`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-105', 'LeetCode 105｜从前序与中序遍历序列构造二叉树', '从前序与中序遍历序列构造二叉树（Construct Binary Tree from Preorder and Inorder Traversal，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 从前序与中序遍历序列构造二叉树（Construct Binary Tree from Preorder and Inorder Traversal）

**题目来源：** [LeetCode 105. 从前序与中序遍历序列构造二叉树](https://leetcode.cn/problems/construct-binary-tree-from-preorder-and-inorder-traversal/)
**题目难度：** 中等
**所属专题：** 二叉树

给定二叉树的前序遍历与中序遍历序列（不含重复值），构造并返回该二叉树。

**输入：** 前序数组 `preorder` 与中序数组 `inorder`。
**输出：** 构造出的二叉树根节点。

**示例：** `preorder = [3,9,20,15,7]`，`inorder = [9,3,15,20,7]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-437', 'LeetCode 437｜路径总和 III', '路径总和 III（Path Sum III，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 路径总和 III（Path Sum III）

**题目来源：** [LeetCode 437. 路径总和 III](https://leetcode.cn/problems/path-sum-iii/)
**题目难度：** 中等
**所属专题：** 二叉树

给定二叉树根节点与整数 `targetSum`，求路径和等于 `targetSum` 的路径条数。路径方向只能向下（从祖先到后代），不要求起点是根或终点是叶子。

**输入：** 根节点 `root` 与 `targetSum`。
**输出：** 满足条件的路径数量。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-236', 'LeetCode 236｜二叉树的最近公共祖先', '二叉树的最近公共祖先（Lowest Common Ancestor of a Binary Tree，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 二叉树的最近公共祖先（Lowest Common Ancestor of a Binary Tree）

**题目来源：** [LeetCode 236. 二叉树的最近公共祖先](https://leetcode.cn/problems/lowest-common-ancestor-of-a-binary-tree/)
**题目难度：** 中等
**所属专题：** 二叉树

给定二叉树与其中两个节点，返回这两个节点的最近公共祖先（深度最深的、同时是两个节点祖先的节点）。

**输入：** 根节点 `root` 与两个节点 `p`、`q`。
**输出：** 最近公共祖先节点。

**示例：** `p=5, q=1`（树 `[3,5,1,6,2,0,8,null,null,7,4]`），LCA 为 `3`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-124', 'LeetCode 124｜二叉树中的最大路径和', '二叉树中的最大路径和（Binary Tree Maximum Path Sum，困难）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 二叉树中的最大路径和（Binary Tree Maximum Path Sum）

**题目来源：** [LeetCode 124. 二叉树中的最大路径和](https://leetcode.cn/problems/binary-tree-maximum-path-sum/)
**题目难度：** 困难
**所属专题：** 二叉树

给定二叉树，求其最大路径和。路径从任意节点出发、到任意节点结束，沿途节点值之和最大。

**输入：** 根节点 `root`。
**输出：** 最大路径和。

**示例：** `[1,2,3]` 最大路径和为 `6`（路径 `2-1-3`）。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-200', 'LeetCode 200｜岛屿数量', '岛屿数量（Number of Islands，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 岛屿数量（Number of Islands）

**题目来源：** [LeetCode 200. 岛屿数量](https://leetcode.cn/problems/number-of-islands/)
**题目难度：** 中等
**所属专题：** 图论

给定由 `''1''`（陆地）和 `''0''`（水）组成的二维网格，求岛屿数量。岛屿由相邻（上下左右）的陆地组成，网格边界视为水。

**输入：** 字符二维数组 `grid`。
**输出：** 岛屿数量。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-994', 'LeetCode 994｜腐烂的橘子', '腐烂的橘子（Rotting Oranges，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 腐烂的橘子（Rotting Oranges）

**题目来源：** [LeetCode 994. 腐烂的橘子](https://leetcode.cn/problems/rotting-oranges/)
**题目难度：** 中等
**所属专题：** 图论

给定一个二维网格，`0` 为空单元格、`1` 为新鲜橘子、`2` 为腐烂橘子。每分钟腐烂橘子会感染上下左右相邻的新鲜橘子，求所有新鲜橘子腐烂所需的最少分钟数，无法全部腐烂返回 `-1`。

**输入：** 整数二维数组 `grid`。
**输出：** 最少分钟数或 `-1`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-207', 'LeetCode 207｜课程表', '课程表（Course Schedule，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 课程表（Course Schedule）

**题目来源：** [LeetCode 207. 课程表](https://leetcode.cn/problems/course-schedule/)
**题目难度：** 中等
**所属专题：** 图论

给定课程总数 `numCourses` 与先修关系 `prerequisites`（`[a, b]` 表示学 `a` 前须先学 `b`），判断能否完成所有课程（是否存在拓扑排序）。

**输入：** `numCourses` 与先修关系数组。
**输出：** 能完成返回 `true`，否则 `false`。

**示例：** `numCourses=2, prerequisites=[[1,0]]` 可完成。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-208', 'LeetCode 208｜实现 Trie (前缀树)', '实现 Trie (前缀树)（Implement Trie (Prefix Tree)，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 实现 Trie (前缀树)（Implement Trie (Prefix Tree)）

**题目来源：** [LeetCode 208. 实现 Trie (前缀树)](https://leetcode.cn/problems/implement-trie-prefix-tree/)
**题目难度：** 中等
**所属专题：** 图论

实现前缀树（Trie）数据结构，支持插入字符串、查询字符串是否存在、查询是否存在以某前缀开头的字符串。

**输入：** 一系列 `insert`、`search`、`startsWith` 操作。
**输出：** `search` 与 `startsWith` 返回布尔值。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-46', 'LeetCode 46｜全排列', '全排列（Permutations，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 全排列（Permutations）

**题目来源：** [LeetCode 46. 全排列](https://leetcode.cn/problems/permutations/)
**题目难度：** 中等
**所属专题：** 回溯

给定一个不含重复数字的数组，返回其所有可能的全排列。

**输入：** 整数数组 `nums`。
**输出：** 所有全排列组成的列表。

**示例：** `[1,2,3]` 的全排列为 6 种。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-78', 'LeetCode 78｜子集', '子集（Subsets，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 子集（Subsets）

**题目来源：** [LeetCode 78. 子集](https://leetcode.cn/problems/subsets/)
**题目难度：** 中等
**所属专题：** 回溯

给定一个整数数组（元素互不相同），返回其所有子集（幂集），不能包含重复子集。

**输入：** 整数数组 `nums`。
**输出：** 所有子集组成的列表。

**示例：** `[1,2,3]` 有 8 个子集。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-17', 'LeetCode 17｜电话号码的字母组合', '电话号码的字母组合（Letter Combinations of a Phone Number，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 电话号码的字母组合（Letter Combinations of a Phone Number）

**题目来源：** [LeetCode 17. 电话号码的字母组合](https://leetcode.cn/problems/letter-combinations-of-a-phone-number/)
**题目难度：** 中等
**所属专题：** 回溯

给定一个仅包含数字 `2-9` 的字符串，返回它能表示的所有字母组合（按九宫格键盘字母映射）。

**输入：** 数字字符串 `digits`。
**输出：** 所有字母组合列表。

**示例：** `"23"` 的组合为 `["ad","ae","af","bd","be","bf","cd","ce","cf"]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-39', 'LeetCode 39｜组合总和', '组合总和（Combination Sum，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 组合总和（Combination Sum）

**题目来源：** [LeetCode 39. 组合总和](https://leetcode.cn/problems/combination-sum/)
**题目难度：** 中等
**所属专题：** 回溯

给定无重复元素的候选数组 `candidates` 与目标值 `target`，找出所有和为 `target` 的组合。同一数字可无限次选取。

**输入：** `candidates` 与 `target`。
**输出：** 所有不重复的组合列表。

**示例：** `candidates=[2,3,6,7], target=7`，结果为 `[[2,2,3],[7]]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-22', 'LeetCode 22｜括号生成', '括号生成（Generate Parentheses，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 括号生成（Generate Parentheses）

**题目来源：** [LeetCode 22. 括号生成](https://leetcode.cn/problems/generate-parentheses/)
**题目难度：** 中等
**所属专题：** 回溯

给定数字 `n`，生成所有由 `n` 对括号组成的、且括号匹配有效的字符串组合。

**输入：** 整数 `n`。
**输出：** 所有有效括号组合。

**示例：** `n=3` 共有 5 种组合，如 `"((()))"`、`"(()())"` 等。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-79', 'LeetCode 79｜单词搜索', '单词搜索（Word Search，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 单词搜索（Word Search）

**题目来源：** [LeetCode 79. 单词搜索](https://leetcode.cn/problems/word-search/)
**题目难度：** 中等
**所属专题：** 回溯

给定 `m x n` 字符网格与字符串 `word`，判断 `word` 是否存在于网格中（字母相邻且同一单元格不可重复使用）。

**输入：** 字符网格 `board` 与 `word`。
**输出：** 存在返回 `true`，否则 `false`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-131', 'LeetCode 131｜分割回文串', '分割回文串（Palindrome Partitioning，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 分割回文串（Palindrome Partitioning）

**题目来源：** [LeetCode 131. 分割回文串](https://leetcode.cn/problems/palindrome-partitioning/)
**题目难度：** 中等
**所属专题：** 回溯

给定字符串 `s`，将其分割成若干子串，使每个子串都是回文串，返回所有可能的分割方案。

**输入：** 字符串 `s`。
**输出：** 所有分割方案列表。

**示例：** `"aab"` 可分割为 `[["a","a","b"],["aa","b"]]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-51', 'LeetCode 51｜N 皇后', 'N 皇后（N-Queens，困难）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** N 皇后（N-Queens）

**题目来源：** [LeetCode 51. N 皇后](https://leetcode.cn/problems/n-queens/)
**题目难度：** 困难
**所属专题：** 回溯

在 `n x n` 棋盘上放置 `n` 个皇后，使任意两个皇后不同行、不同列、不在同一斜线上，返回所有合法摆放方案。

**输入：** 整数 `n`。
**输出：** 所有方案（每行一个字符串，`Q` 表示皇后、`.` 表示空位）。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-35', 'LeetCode 35｜搜索插入位置', '搜索插入位置（Search Insert Position，简单）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 搜索插入位置（Search Insert Position）

**题目来源：** [LeetCode 35. 搜索插入位置](https://leetcode.cn/problems/search-insert-position/)
**题目难度：** 简单
**所属专题：** 二分查找

给定排序数组与目标值，返回目标值的插入位置索引（若存在则返回其下标，否则返回应插入的下标）。

**输入：** 有序数组 `nums` 与 `target`。
**输出：** 插入位置索引。

**示例：** `[1,3,5,6], target=5` 返回 `2`；`target=2` 返回 `1`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-74', 'LeetCode 74｜搜索二维矩阵', '搜索二维矩阵（Search a 2D Matrix，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 搜索二维矩阵（Search a 2D Matrix）

**题目来源：** [LeetCode 74. 搜索二维矩阵](https://leetcode.cn/problems/search-a-2d-matrix/)
**题目难度：** 中等
**所属专题：** 二分查找

给定 `m x n` 矩阵，每行升序、且每行首元素大于上一行末元素，判断目标值是否在矩阵中。

**输入：** 矩阵 `matrix` 与 `target`。
**输出：** 存在返回 `true`，否则 `false`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-34', 'LeetCode 34｜在排序数组中查找元素的第一个和最后一个位置', '在排序数组中查找元素的第一个和最后一个位置（Find First and Last Position of Element in Sorted Array，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 在排序数组中查找元素的第一个和最后一个位置（Find First and Last Position of Element in Sorted Array）

**题目来源：** [LeetCode 34. 在排序数组中查找元素的第一个和最后一个位置](https://leetcode.cn/problems/find-first-and-last-position-of-element-in-sorted-array/)
**题目难度：** 中等
**所属专题：** 二分查找

给定非递减数组与目标值，返回目标值在数组中的起始位置与结束位置；不存在返回 `[-1,-1]`。要求 `O(log n)`。

**输入：** 有序数组 `nums` 与 `target`。
**输出：** 起始与结束下标。

**示例：** `[5,7,7,8,8,10], target=8` 返回 `[3,4]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-33', 'LeetCode 33｜搜索旋转排序数组', '搜索旋转排序数组（Search in Rotated Sorted Array，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 搜索旋转排序数组（Search in Rotated Sorted Array）

**题目来源：** [LeetCode 33. 搜索旋转排序数组](https://leetcode.cn/problems/search-in-rotated-sorted-array/)
**题目难度：** 中等
**所属专题：** 二分查找

给定一个在某个下标旋转过的升序数组（元素互不相同），在 `O(log n)` 内搜索目标值，返回其下标，不存在返回 `-1`。

**输入：** 旋转数组 `nums` 与 `target`。
**输出：** 目标下标或 `-1`。

**示例：** `[4,5,6,7,0,1,2], target=0` 返回 `4`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-153', 'LeetCode 153｜寻找旋转排序数组中的最小值', '寻找旋转排序数组中的最小值（Find Minimum in Rotated Sorted Array，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 寻找旋转排序数组中的最小值（Find Minimum in Rotated Sorted Array）

**题目来源：** [LeetCode 153. 寻找旋转排序数组中的最小值](https://leetcode.cn/problems/find-minimum-in-rotated-sorted-array/)
**题目难度：** 中等
**所属专题：** 二分查找

给定一个在某个下标旋转过的升序数组（元素互不相同），返回其中的最小元素。

**输入：** 旋转数组 `nums`。
**输出：** 最小元素。

**示例：** `[3,4,5,1,2]` 的最小值为 `1`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-4', 'LeetCode 4｜寻找两个正序数组的中位数', '寻找两个正序数组的中位数（Median of Two Sorted Arrays，困难）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 寻找两个正序数组的中位数（Median of Two Sorted Arrays）

**题目来源：** [LeetCode 4. 寻找两个正序数组的中位数](https://leetcode.cn/problems/median-of-two-sorted-arrays/)
**题目难度：** 困难
**所属专题：** 二分查找

给定两个正序（升序）数组，返回它们的中位数。要求时间复杂度 `O(log(m+n))`。

**输入：** 有序数组 `nums1` 与 `nums2`。
**输出：** 合并后序列的中位数。

**示例：** `[1,3]` 与 `[2]` 的中位数为 `2.0`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-155', 'LeetCode 155｜最小栈', '最小栈（Min Stack，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 最小栈（Min Stack）

**题目来源：** [LeetCode 155. 最小栈](https://leetcode.cn/problems/min-stack/)
**题目难度：** 中等
**所属专题：** 栈

设计一个支持 `push`、`pop`、`top` 与在常数时间内获取最小元素的栈。

**输入：** 一系列栈操作。
**输出：** `getMin()` 返回栈内最小元素。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-394', 'LeetCode 394｜字符串解码', '字符串解码（Decode String，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 字符串解码（Decode String）

**题目来源：** [LeetCode 394. 字符串解码](https://leetcode.cn/problems/decode-string/)
**题目难度：** 中等
**所属专题：** 栈

给定一个编码字符串（如 `"3[a2[c]]"`），按规则解码：数字表示后面中括号内字符串重复的次数，中括号可嵌套。

**输入：** 字符串 `s`。
**输出：** 解码后的字符串。

**示例：** `"3[a2[c]]"` 解码为 `"accaccacc"`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-739', 'LeetCode 739｜每日温度', '每日温度（Daily Temperatures，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 每日温度（Daily Temperatures）

**题目来源：** [LeetCode 739. 每日温度](https://leetcode.cn/problems/daily-temperatures/)
**题目难度：** 中等
**所属专题：** 栈

给定一个气温数组，返回一个数组，其中每个位置表示要等待多少天才能遇到更高气温；若之后没有更高气温则为 `0`。

**输入：** 整数数组 `temperatures`。
**输出：** 等待天数数组。

**示例：** `[73,74,75,71,69,72,76,73]` 对应 `[1,1,4,2,1,1,0,0]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-84', 'LeetCode 84｜柱状图中最大的矩形', '柱状图中最大的矩形（Largest Rectangle in Histogram，困难）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 柱状图中最大的矩形（Largest Rectangle in Histogram）

**题目来源：** [LeetCode 84. 柱状图中最大的矩形](https://leetcode.cn/problems/largest-rectangle-in-histogram/)
**题目难度：** 困难
**所属专题：** 栈

给定柱状图各柱子的高度数组，求其中能勾勒出的最大矩形面积。

**输入：** 高度数组 `heights`。
**输出：** 最大矩形面积。

**示例：** `[2,1,5,6,2,3]` 的最大矩形面积为 `10`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-215', 'LeetCode 215｜数组中的第 K 个最大元素', '数组中的第 K 个最大元素（Kth Largest Element in an Array，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 数组中的第 K 个最大元素（Kth Largest Element in an Array）

**题目来源：** [LeetCode 215. 数组中的第 K 个最大元素](https://leetcode.cn/problems/kth-largest-element-in-an-array/)
**题目难度：** 中等
**所属专题：** 堆

给定数组与整数 `k`，返回数组中第 `k` 个最大的元素（第 `k` 大的值，而非第 `k` 个不同值）。

**输入：** 数组 `nums` 与 `k`。
**输出：** 第 `k` 大的元素。

**示例：** `[3,2,1,5,6,4], k=2` 返回 `5`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-347', 'LeetCode 347｜前 K 个高频元素', '前 K 个高频元素（Top K Frequent Elements，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 前 K 个高频元素（Top K Frequent Elements）

**题目来源：** [LeetCode 347. 前 K 个高频元素](https://leetcode.cn/problems/top-k-frequent-elements/)
**题目难度：** 中等
**所属专题：** 堆

给定数组与整数 `k`，返回出现频率最高的前 `k` 个元素。

**输入：** 数组 `nums` 与 `k`。
**输出：** 前 `k` 个高频元素。

**示例：** `[1,1,1,2,2,3], k=2` 返回 `[1,2]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-295', 'LeetCode 295｜数据流的中位数', '数据流的中位数（Find Median from Data Stream，困难）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 数据流的中位数（Find Median from Data Stream）

**题目来源：** [LeetCode 295. 数据流的中位数](https://leetcode.cn/problems/find-median-from-data-stream/)
**题目难度：** 困难
**所属专题：** 堆

实现一个数据结构，支持动态添加整数并返回当前所有数的中位数。

**输入：** 一系列 `addNum` 与 `findMedian` 操作。
**输出：** `findMedian` 返回当前中位数。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-121', 'LeetCode 121｜买卖股票的最佳时机', '买卖股票的最佳时机（Best Time to Buy and Sell Stock，简单）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 买卖股票的最佳时机（Best Time to Buy and Sell Stock）

**题目来源：** [LeetCode 121. 买卖股票的最佳时机](https://leetcode.cn/problems/best-time-to-buy-and-sell-stock/)
**题目难度：** 简单
**所属专题：** 贪心算法

给定股票每日价格数组，求只进行一次买卖（先买后卖）能获得的最大利润；无法获利返回 `0`。

**输入：** 价格数组 `prices`。
**输出：** 最大利润。

**示例：** `[7,1,5,3,6,4]` 最大利润为 `5`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-55', 'LeetCode 55｜跳跃游戏', '跳跃游戏（Jump Game，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 跳跃游戏（Jump Game）

**题目来源：** [LeetCode 55. 跳跃游戏](https://leetcode.cn/problems/jump-game/)
**题目难度：** 中等
**所属专题：** 贪心算法

给定非负整数数组，每个元素表示从当前位置最多可跳的步数，判断能否到达最后一个下标。

**输入：** 数组 `nums`。
**输出：** 能否到达返回 `true`/`false`。

**示例：** `[2,3,1,1,4]` 可到达；`[3,2,1,0,4]` 不可到达。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-45', 'LeetCode 45｜跳跃游戏 II', '跳跃游戏 II（Jump Game II，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 跳跃游戏 II（Jump Game II）

**题目来源：** [LeetCode 45. 跳跃游戏 II](https://leetcode.cn/problems/jump-game-ii/)
**题目难度：** 中等
**所属专题：** 贪心算法

给定非负整数数组（保证一定能到达末尾），求到达最后一个下标所需的最少跳跃次数。

**输入：** 数组 `nums`。
**输出：** 最少跳跃次数。

**示例：** `[2,3,1,1,4]` 最少为 `2` 次。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-763', 'LeetCode 763｜划分字母区间', '划分字母区间（Partition Labels，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 划分字母区间（Partition Labels）

**题目来源：** [LeetCode 763. 划分字母区间](https://leetcode.cn/problems/partition-labels/)
**题目难度：** 中等
**所属专题：** 贪心算法

给定字符串，将其划分为尽可能多的片段，使每个字母最多出现在一个片段中，返回每个片段的长度。

**输入：** 字符串 `s`。
**输出：** 各片段长度列表。

**示例：** `"ababcbacadefegdehijhklij"` 划分为 `[9,7,8]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-70', 'LeetCode 70｜爬楼梯', '爬楼梯（Climbing Stairs，简单）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 爬楼梯（Climbing Stairs）

**题目来源：** [LeetCode 70. 爬楼梯](https://leetcode.cn/problems/climbing-stairs/)
**题目难度：** 简单
**所属专题：** 动态规划

假设你正在爬楼梯，每次可以爬 1 或 2 级台阶，求爬到第 `n` 级有多少种不同方法。

**输入：** 整数 `n`。
**输出：** 方法总数。

**示例：** `n=3` 有 3 种方法（`1+1+1`、`1+2`、`2+1`）。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-118', 'LeetCode 118｜杨辉三角', '杨辉三角（Pascal''s Triangle，简单）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 杨辉三角（Pascal''s Triangle）

**题目来源：** [LeetCode 118. 杨辉三角](https://leetcode.cn/problems/pascals-triangle/)
**题目难度：** 简单
**所属专题：** 动态规划

给定整数 `numRows`，生成杨辉三角的前 `numRows` 行。

**输入：** `numRows`。
**输出：** 杨辉三角的二维列表。

**示例：** `numRows=5` 输出前 5 行。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-198', 'LeetCode 198｜打家劫舍', '打家劫舍（House Robber，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 打家劫舍（House Robber）

**题目来源：** [LeetCode 198. 打家劫舍](https://leetcode.cn/problems/house-robber/)
**题目难度：** 中等
**所属专题：** 动态规划

给定非负整数数组表示每户金额，你不能连续偷相邻两户，求能偷到的最大金额。

**输入：** 金额数组 `nums`。
**输出：** 最大金额。

**示例：** `[1,2,3,1]` 最大为 `4`；`[2,7,9,3,1]` 最大为 `12`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-279', 'LeetCode 279｜完全平方数', '完全平方数（Perfect Squares，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 完全平方数（Perfect Squares）

**题目来源：** [LeetCode 279. 完全平方数](https://leetcode.cn/problems/perfect-squares/)
**题目难度：** 中等
**所属专题：** 动态规划

给定整数 `n`，求组成和为 `n` 的完全平方数（如 `1,4,9,16...`）的最少个数。

**输入：** 整数 `n`。
**输出：** 最少完全平方数个数。

**示例：** `n=12` 为 `4+4+4`，返回 `3`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-322', 'LeetCode 322｜零钱兑换', '零钱兑换（Coin Change，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 零钱兑换（Coin Change）

**题目来源：** [LeetCode 322. 零钱兑换](https://leetcode.cn/problems/coin-change/)
**题目难度：** 中等
**所属专题：** 动态规划

给定不同面额硬币数组与金额 `amount`，求凑出该金额所需的最少硬币数；无法凑出返回 `-1`。

**输入：** `coins` 与 `amount`。
**输出：** 最少硬币数或 `-1`。

**示例：** `coins=[1,2,5], amount=11` 返回 `3`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-139', 'LeetCode 139｜单词拆分', '单词拆分（Word Break，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 单词拆分（Word Break）

**题目来源：** [LeetCode 139. 单词拆分](https://leetcode.cn/problems/word-break/)
**题目难度：** 中等
**所属专题：** 动态规划

给定字符串 `s` 与单词字典 `wordDict`，判断 `s` 能否由字典中的单词拼接而成（单词可重复使用）。

**输入：** `s` 与 `wordDict`。
**输出：** 能拼接返回 `true`，否则 `false`。

**示例：** `s="leetcode", wordDict=["leet","code"]` 返回 `true`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-300', 'LeetCode 300｜最长递增子序列', '最长递增子序列（Longest Increasing Subsequence，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 最长递增子序列（Longest Increasing Subsequence）

**题目来源：** [LeetCode 300. 最长递增子序列](https://leetcode.cn/problems/longest-increasing-subsequence/)
**题目难度：** 中等
**所属专题：** 动态规划

给定整数数组，返回其中最长严格递增子序列的长度（子序列不要求连续）。

**输入：** 数组 `nums`。
**输出：** 最长递增子序列长度。

**示例：** `[10,9,2,5,3,7,101,18]` 返回 `4`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-152', 'LeetCode 152｜乘积最大子数组', '乘积最大子数组（Maximum Product Subarray，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 乘积最大子数组（Maximum Product Subarray）

**题目来源：** [LeetCode 152. 乘积最大子数组](https://leetcode.cn/problems/maximum-product-subarray/)
**题目难度：** 中等
**所属专题：** 动态规划

给定整数数组（含负数），返回乘积最大的连续子数组的乘积。

**输入：** 数组 `nums`。
**输出：** 最大乘积。

**示例：** `[2,3,-2,4]` 返回 `6`；`[-2,0,-1]` 返回 `0`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-416', 'LeetCode 416｜分割等和子集', '分割等和子集（Partition Equal Subset Sum，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 分割等和子集（Partition Equal Subset Sum）

**题目来源：** [LeetCode 416. 分割等和子集](https://leetcode.cn/problems/partition-equal-subset-sum/)
**题目难度：** 中等
**所属专题：** 动态规划

给定只含正整数的数组，判断能否将其分割成两个和相等的子集。

**输入：** 数组 `nums`。
**输出：** 能分割返回 `true`，否则 `false`。

**示例：** `[1,5,11,5]` 可分割为 `[1,5,5]` 与 `[11]`，返回 `true`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-32', 'LeetCode 32｜最长有效括号', '最长有效括号（Longest Valid Parentheses，困难）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 最长有效括号（Longest Valid Parentheses）

**题目来源：** [LeetCode 32. 最长有效括号](https://leetcode.cn/problems/longest-valid-parentheses/)
**题目难度：** 困难
**所属专题：** 动态规划

给定只含 `(` 和 `)` 的字符串，返回最长的有效（正确匹配）括号子串的长度。

**输入：** 字符串 `s`。
**输出：** 最长有效括号子串长度。

**示例：** `"(()"` 返回 `2`；`")()())"` 返回 `4`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-62', 'LeetCode 62｜不同路径', '不同路径（Unique Paths，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 不同路径（Unique Paths）

**题目来源：** [LeetCode 62. 不同路径](https://leetcode.cn/problems/unique-paths/)
**题目难度：** 中等
**所属专题：** 多维动态规划

机器人从 `m x n` 网格左上角出发，每次只能向右或向下移动一步，求到达右下角的不同路径数。

**输入：** `m` 与 `n`。
**输出：** 不同路径总数。

**示例：** `m=3, n=7` 返回 `28`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-64', 'LeetCode 64｜最小路径和', '最小路径和（Minimum Path Sum，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 最小路径和（Minimum Path Sum）

**题目来源：** [LeetCode 64. 最小路径和](https://leetcode.cn/problems/minimum-path-sum/)
**题目难度：** 中等
**所属专题：** 多维动态规划

给定 `m x n` 非负整数网格，求从左上角到右下角路径上数字之和的最小值（只能向右或向下移动）。

**输入：** 网格 `grid`。
**输出：** 最小路径和。

**示例：** `[[1,3,1],[1,5,1],[4,2,1]]` 返回 `7`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-5', 'LeetCode 5｜最长回文子串', '最长回文子串（Longest Palindromic Substring，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 最长回文子串（Longest Palindromic Substring）

**题目来源：** [LeetCode 5. 最长回文子串](https://leetcode.cn/problems/longest-palindromic-substring/)
**题目难度：** 中等
**所属专题：** 多维动态规划

给定字符串 `s`，返回其中最长的回文子串。

**输入：** 字符串 `s`。
**输出：** 最长回文子串。

**示例：** `"babad"` 返回 `"bab"` 或 `"aba"`；`"cbbd"` 返回 `"bb"`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-1143', 'LeetCode 1143｜最长公共子序列', '最长公共子序列（Longest Common Subsequence，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 最长公共子序列（Longest Common Subsequence）

**题目来源：** [LeetCode 1143. 最长公共子序列](https://leetcode.cn/problems/longest-common-subsequence/)
**题目难度：** 中等
**所属专题：** 多维动态规划

给定两个字符串，返回它们的最长公共子序列的长度（子序列不要求连续）。

**输入：** 字符串 `text1` 与 `text2`。
**输出：** 最长公共子序列长度。

**示例：** `"abcde"` 与 `"ace"` 返回 `3`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-72', 'LeetCode 72｜编辑距离', '编辑距离（Edit Distance，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 编辑距离（Edit Distance）

**题目来源：** [LeetCode 72. 编辑距离](https://leetcode.cn/problems/edit-distance/)
**题目难度：** 中等
**所属专题：** 多维动态规划

给定两个单词，返回将 `word1` 转换为 `word2` 所需的最少操作数（操作包括插入、删除、替换一个字符）。

**输入：** `word1` 与 `word2`。
**输出：** 最少操作数。

**示例：** `"horse"` 转 `"ros"` 为 `3` 步。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-136', 'LeetCode 136｜只出现一次的数字', '只出现一次的数字（Single Number，简单）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 只出现一次的数字（Single Number）

**题目来源：** [LeetCode 136. 只出现一次的数字](https://leetcode.cn/problems/single-number/)
**题目难度：** 简单
**所属专题：** 技巧

给定非空整数数组，除一个元素外其余元素均出现两次，找出那个只出现一次的元素，要求线性时间与常数空间。

**输入：** 数组 `nums`。
**输出：** 只出现一次的元素。

**示例：** `[2,2,1]` 返回 `1`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-169', 'LeetCode 169｜多数元素', '多数元素（Majority Element，简单）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 多数元素（Majority Element）

**题目来源：** [LeetCode 169. 多数元素](https://leetcode.cn/problems/majority-element/)
**题目难度：** 简单
**所属专题：** 技巧

给定大小为 `n` 的数组，返回其中出现次数超过 `n/2` 的多数元素（题目保证一定存在）。

**输入：** 数组 `nums`。
**输出：** 多数元素。

**示例：** `[2,2,1,1,1,2,2]` 返回 `2`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-75', 'LeetCode 75｜颜色分类', '颜色分类（Sort Colors，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 颜色分类（Sort Colors）

**题目来源：** [LeetCode 75. 颜色分类](https://leetcode.cn/problems/sort-colors/)
**题目难度：** 中等
**所属专题：** 技巧

给定只含 `0`、`1`、`2` 的数组，将其原地排序（相同的数相邻），要求一趟扫描与常数空间。

**输入：** 数组 `nums`。
**输出：** 原地排序后的数组。

**示例：** `[2,0,2,1,1,0]` 排序为 `[0,0,1,1,2,2]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-31', 'LeetCode 31｜下一个排列', '下一个排列（Next Permutation，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 下一个排列（Next Permutation）

**题目来源：** [LeetCode 31. 下一个排列](https://leetcode.cn/problems/next-permutation/)
**题目难度：** 中等
**所属专题：** 技巧

给定一个整数数组，将其原地重排为字典序的下一个更大的排列；若不存在（已为最大排列），则重排为最小的升序排列。

**输入：** 数组 `nums`。
**输出：** 原地修改后的数组。

**示例：** `[1,2,3]` 下一个排列为 `[1,3,2]`；`[3,2,1]` 重排为 `[1,2,3]`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1),
    ('leetcode-287', 'LeetCode 287｜寻找重复数', '寻找重复数（Find the Duplicate Number，中等）。本文为占位模板，完整题解待补充。', '## 一、题目描述

**题目：** 寻找重复数（Find the Duplicate Number）

**题目来源：** [LeetCode 287. 寻找重复数](https://leetcode.cn/problems/find-the-duplicate-number/)
**题目难度：** 中等
**所属专题：** 技巧

给定含 `n+1` 个整数的数组，数字都在 `[1,n]` 范围内且只有一个数重复（可重复多次），找出这个重复数，要求不修改数组且只用常数空间。

**输入：** 数组 `nums`。
**输出：** 重复的那个数。

**示例：** `[1,3,4,2,2]` 返回 `2`。

## 二、题解

> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。
', 'PUBLISHED', '2026-11-04 08:00:00', 0, 1, 1);

-- 建立专题关系并设置顺序（索引=1，题目=seq+1）
INSERT IGNORE INTO sr_blog_topic_post (topic_id, post_id, sort_order)
VALUES
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-hot-100'), 1),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-1'), 2),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-49'), 3),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-128'), 4),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-283'), 5),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-11'), 6),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-15'), 7),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-42'), 8),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-3'), 9),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-438'), 10),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-560'), 11),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-239'), 12),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-76'), 13),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-53'), 14),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-56'), 15),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-189'), 16),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-238'), 17),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-41'), 18),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-73'), 19),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-54'), 20),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-48'), 21),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-240'), 22),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-160'), 23),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-206'), 24),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-234'), 25),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-141'), 26),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-142'), 27),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-21'), 28),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-2'), 29),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-19'), 30),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-24'), 31),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-25'), 32),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-138'), 33),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-148'), 34),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-23'), 35),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-146'), 36),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-94'), 37),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-104'), 38),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-226'), 39),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-101'), 40),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-543'), 41),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-102'), 42),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-108'), 43),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-98'), 44),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-230'), 45),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-199'), 46),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-114'), 47),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-105'), 48),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-437'), 49),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-236'), 50),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-124'), 51),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-200'), 52),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-994'), 53),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-207'), 54),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-208'), 55),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-46'), 56),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-78'), 57),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-17'), 58),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-39'), 59),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-22'), 60),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-79'), 61),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-131'), 62),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-51'), 63),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-35'), 64),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-74'), 65),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-34'), 66),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-33'), 67),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-153'), 68),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-4'), 69),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-155'), 71),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-394'), 72),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-739'), 73),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-84'), 74),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-215'), 75),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-347'), 76),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-295'), 77),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-121'), 78),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-55'), 79),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-45'), 80),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-763'), 81),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-70'), 82),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-118'), 83),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-198'), 84),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-279'), 85),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-322'), 86),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-139'), 87),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-300'), 88),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-152'), 89),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-416'), 90),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-32'), 91),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-62'), 92),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-64'), 93),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-5'), 94),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-1143'), 95),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-72'), 96),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-136'), 97),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-169'), 98),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-75'), 99),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-31'), 100),
    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-287'), 101);

INSERT INTO sr_blog_topic_post (topic_id, post_id, sort_order)
SELECT t.id, p.id, 70
FROM sr_blog_topic t
JOIN sr_blog_post p ON p.slug = 'leetcode-20'
WHERE t.slug = 'leetcode'
ON DUPLICATE KEY UPDATE sort_order = 70;

-- 刷新置顶索引文章（幂等，保证双链接索引始终为最新版）
UPDATE sr_blog_post
SET title = 'LeetCode 热题 100｜题解索引（附全部 100 题跳转）',
    summary = '力扣热题 100 完整题解索引：按哈希、双指针、滑动窗口、子串、普通数组、矩阵、链表、二叉树、图论、回溯、二分查找、栈、堆、贪心、动态规划等专题收录全部 100 题，点击直达本站对应题解。',
    body_markdown = '本索引收录力扣（LeetCode）热题 100 的全部题目，按官方专题分组。
每题给出两个入口：**力扣原题**（LeetCode 官方题目页）与**本站题解**（算法解析博客）。
已完成题解为完整文章，尚未完成的题目为占位模板，后续批次会逐步补充完整。

## 哈希

1. 两数之和（LeetCode 1，简单） — [力扣原题](https://leetcode.cn/problems/two-sum/) · [本站题解](/blog/posts/leetcode-1) ✅
2. 字母异位词分组（LeetCode 49，中等） — [力扣原题](https://leetcode.cn/problems/group-anagrams/) · [本站题解](/blog/posts/leetcode-49) ✅
3. 最长连续序列（LeetCode 128，中等） — [力扣原题](https://leetcode.cn/problems/longest-consecutive-sequence/) · [本站题解](/blog/posts/leetcode-128) ✅

## 双指针

4. 移动零（LeetCode 283，简单） — [力扣原题](https://leetcode.cn/problems/move-zeroes/) · [本站题解](/blog/posts/leetcode-283) ✅
5. 盛最多水的容器（LeetCode 11，中等） — [力扣原题](https://leetcode.cn/problems/container-with-most-water/) · [本站题解](/blog/posts/leetcode-11) ✅
6. 三数之和（LeetCode 15，中等） — [力扣原题](https://leetcode.cn/problems/3sum/) · [本站题解](/blog/posts/leetcode-15) ✅
7. 接雨水（LeetCode 42，困难） — [力扣原题](https://leetcode.cn/problems/trapping-rain-water/) · [本站题解](/blog/posts/leetcode-42) ✅

## 滑动窗口

8. 无重复字符的最长子串（LeetCode 3，中等） — [力扣原题](https://leetcode.cn/problems/longest-substring-without-repeating-characters/) · [本站题解](/blog/posts/leetcode-3) ✅
9. 找到字符串中所有字母异位词（LeetCode 438，中等） — [力扣原题](https://leetcode.cn/problems/find-all-anagrams-in-a-string/) · [本站题解](/blog/posts/leetcode-438) ✅

## 子串

10. 和为 K 的子数组（LeetCode 560，中等） — [力扣原题](https://leetcode.cn/problems/subarray-sum-equals-k/) · [本站题解](/blog/posts/leetcode-560) ✅
11. 滑动窗口最大值（LeetCode 239，困难） — [力扣原题](https://leetcode.cn/problems/sliding-window-maximum/) · [本站题解](/blog/posts/leetcode-239) ✅
12. 最小覆盖子串（LeetCode 76，困难） — [力扣原题](https://leetcode.cn/problems/minimum-window-substring/) · [本站题解](/blog/posts/leetcode-76) ✅

## 普通数组

13. 最大子数组和（LeetCode 53，中等） — [力扣原题](https://leetcode.cn/problems/maximum-subarray/) · [本站题解](/blog/posts/leetcode-53) ✅
14. 合并区间（LeetCode 56，中等） — [力扣原题](https://leetcode.cn/problems/merge-intervals/) · [本站题解](/blog/posts/leetcode-56) ✅
15. 轮转数组（LeetCode 189，中等） — [力扣原题](https://leetcode.cn/problems/rotate-array/) · [本站题解](/blog/posts/leetcode-189) ✅
16. 除自身以外数组的乘积（LeetCode 238，中等） — [力扣原题](https://leetcode.cn/problems/product-of-array-except-self/) · [本站题解](/blog/posts/leetcode-238) ✅
17. 缺失的第一个正数（LeetCode 41，困难） — [力扣原题](https://leetcode.cn/problems/first-missing-positive/) · [本站题解](/blog/posts/leetcode-41) ✅

## 矩阵

18. 矩阵置零（LeetCode 73，中等） — [力扣原题](https://leetcode.cn/problems/set-matrix-zeroes/) · [本站题解](/blog/posts/leetcode-73) ✅
19. 螺旋矩阵（LeetCode 54，中等） — [力扣原题](https://leetcode.cn/problems/spiral-matrix/) · [本站题解](/blog/posts/leetcode-54) ✅
20. 旋转图像（LeetCode 48，中等） — [力扣原题](https://leetcode.cn/problems/rotate-image/) · [本站题解](/blog/posts/leetcode-48) ✅
21. 搜索二维矩阵 II（LeetCode 240，中等） — [力扣原题](https://leetcode.cn/problems/search-a-2d-matrix-ii/) · [本站题解](/blog/posts/leetcode-240) ✅

## 链表

22. 相交链表（LeetCode 160，简单） — [力扣原题](https://leetcode.cn/problems/intersection-of-two-linked-lists/) · [本站题解](/blog/posts/leetcode-160) ✅
23. 反转链表（LeetCode 206，简单） — [力扣原题](https://leetcode.cn/problems/reverse-linked-list/) · [本站题解](/blog/posts/leetcode-206) ✅
24. 回文链表（LeetCode 234，简单） — [力扣原题](https://leetcode.cn/problems/palindrome-linked-list/) · [本站题解](/blog/posts/leetcode-234) ✅
25. 环形链表（LeetCode 141，简单） — [力扣原题](https://leetcode.cn/problems/linked-list-cycle/) · [本站题解](/blog/posts/leetcode-141) 🕐
26. 环形链表 II（LeetCode 142，中等） — [力扣原题](https://leetcode.cn/problems/linked-list-cycle-ii/) · [本站题解](/blog/posts/leetcode-142) 🕐
27. 合并两个有序链表（LeetCode 21，简单） — [力扣原题](https://leetcode.cn/problems/merge-two-sorted-lists/) · [本站题解](/blog/posts/leetcode-21) 🕐
28. 两数相加（LeetCode 2，中等） — [力扣原题](https://leetcode.cn/problems/add-two-numbers/) · [本站题解](/blog/posts/leetcode-2) ✅
29. 删除链表的倒数第 N 个结点（LeetCode 19，中等） — [力扣原题](https://leetcode.cn/problems/remove-nth-node-from-end-of-list/) · [本站题解](/blog/posts/leetcode-19) ✅
30. 两两交换链表中的节点（LeetCode 24，中等） — [力扣原题](https://leetcode.cn/problems/swap-nodes-in-pairs/) · [本站题解](/blog/posts/leetcode-24) ✅
31. K 个一组翻转链表（LeetCode 25，困难） — [力扣原题](https://leetcode.cn/problems/reverse-nodes-in-k-group/) · [本站题解](/blog/posts/leetcode-25) 🕐
32. 随机链表的复制（LeetCode 138，中等） — [力扣原题](https://leetcode.cn/problems/copy-list-with-random-pointer/) · [本站题解](/blog/posts/leetcode-138) 🕐
33. 排序链表（LeetCode 148，中等） — [力扣原题](https://leetcode.cn/problems/sort-list/) · [本站题解](/blog/posts/leetcode-148) 🕐
34. 合并 K 个升序链表（LeetCode 23，困难） — [力扣原题](https://leetcode.cn/problems/merge-k-sorted-lists/) · [本站题解](/blog/posts/leetcode-23) 🕐
35. LRU 缓存（LeetCode 146，中等） — [力扣原题](https://leetcode.cn/problems/lru-cache/) · [本站题解](/blog/posts/leetcode-146) 🕐

## 二叉树

36. 二叉树的中序遍历（LeetCode 94，简单） — [力扣原题](https://leetcode.cn/problems/binary-tree-inorder-traversal/) · [本站题解](/blog/posts/leetcode-94) 🕐
37. 二叉树的最大深度（LeetCode 104，简单） — [力扣原题](https://leetcode.cn/problems/maximum-depth-of-binary-tree/) · [本站题解](/blog/posts/leetcode-104) 🕐
38. 翻转二叉树（LeetCode 226，简单） — [力扣原题](https://leetcode.cn/problems/invert-binary-tree/) · [本站题解](/blog/posts/leetcode-226) 🕐
39. 对称二叉树（LeetCode 101，简单） — [力扣原题](https://leetcode.cn/problems/symmetric-tree/) · [本站题解](/blog/posts/leetcode-101) 🕐
40. 二叉树的直径（LeetCode 543，简单） — [力扣原题](https://leetcode.cn/problems/diameter-of-binary-tree/) · [本站题解](/blog/posts/leetcode-543) 🕐
41. 二叉树的层序遍历（LeetCode 102，中等） — [力扣原题](https://leetcode.cn/problems/binary-tree-level-order-traversal/) · [本站题解](/blog/posts/leetcode-102) 🕐
42. 将有序数组转换为二叉搜索树（LeetCode 108，简单） — [力扣原题](https://leetcode.cn/problems/convert-sorted-array-to-binary-search-tree/) · [本站题解](/blog/posts/leetcode-108) 🕐
43. 验证二叉搜索树（LeetCode 98，中等） — [力扣原题](https://leetcode.cn/problems/validate-binary-search-tree/) · [本站题解](/blog/posts/leetcode-98) 🕐
44. 二叉搜索树中第 K 小的元素（LeetCode 230，中等） — [力扣原题](https://leetcode.cn/problems/kth-smallest-element-in-a-bst/) · [本站题解](/blog/posts/leetcode-230) 🕐
45. 二叉树的右视图（LeetCode 199，中等） — [力扣原题](https://leetcode.cn/problems/binary-tree-right-side-view/) · [本站题解](/blog/posts/leetcode-199) 🕐
46. 二叉树展开为链表（LeetCode 114，中等） — [力扣原题](https://leetcode.cn/problems/flatten-binary-tree-to-linked-list/) · [本站题解](/blog/posts/leetcode-114) 🕐
47. 从前序与中序遍历序列构造二叉树（LeetCode 105，中等） — [力扣原题](https://leetcode.cn/problems/construct-binary-tree-from-preorder-and-inorder-traversal/) · [本站题解](/blog/posts/leetcode-105) 🕐
48. 路径总和 III（LeetCode 437，中等） — [力扣原题](https://leetcode.cn/problems/path-sum-iii/) · [本站题解](/blog/posts/leetcode-437) 🕐
49. 二叉树的最近公共祖先（LeetCode 236，中等） — [力扣原题](https://leetcode.cn/problems/lowest-common-ancestor-of-a-binary-tree/) · [本站题解](/blog/posts/leetcode-236) 🕐
50. 二叉树中的最大路径和（LeetCode 124，困难） — [力扣原题](https://leetcode.cn/problems/binary-tree-maximum-path-sum/) · [本站题解](/blog/posts/leetcode-124) 🕐

## 图论

51. 岛屿数量（LeetCode 200，中等） — [力扣原题](https://leetcode.cn/problems/number-of-islands/) · [本站题解](/blog/posts/leetcode-200) 🕐
52. 腐烂的橘子（LeetCode 994，中等） — [力扣原题](https://leetcode.cn/problems/rotting-oranges/) · [本站题解](/blog/posts/leetcode-994) 🕐
53. 课程表（LeetCode 207，中等） — [力扣原题](https://leetcode.cn/problems/course-schedule/) · [本站题解](/blog/posts/leetcode-207) 🕐
54. 实现 Trie (前缀树)（LeetCode 208，中等） — [力扣原题](https://leetcode.cn/problems/implement-trie-prefix-tree/) · [本站题解](/blog/posts/leetcode-208) 🕐

## 回溯

55. 全排列（LeetCode 46，中等） — [力扣原题](https://leetcode.cn/problems/permutations/) · [本站题解](/blog/posts/leetcode-46) 🕐
56. 子集（LeetCode 78，中等） — [力扣原题](https://leetcode.cn/problems/subsets/) · [本站题解](/blog/posts/leetcode-78) 🕐
57. 电话号码的字母组合（LeetCode 17，中等） — [力扣原题](https://leetcode.cn/problems/letter-combinations-of-a-phone-number/) · [本站题解](/blog/posts/leetcode-17) 🕐
58. 组合总和（LeetCode 39，中等） — [力扣原题](https://leetcode.cn/problems/combination-sum/) · [本站题解](/blog/posts/leetcode-39) 🕐
59. 括号生成（LeetCode 22，中等） — [力扣原题](https://leetcode.cn/problems/generate-parentheses/) · [本站题解](/blog/posts/leetcode-22) 🕐
60. 单词搜索（LeetCode 79，中等） — [力扣原题](https://leetcode.cn/problems/word-search/) · [本站题解](/blog/posts/leetcode-79) 🕐
61. 分割回文串（LeetCode 131，中等） — [力扣原题](https://leetcode.cn/problems/palindrome-partitioning/) · [本站题解](/blog/posts/leetcode-131) 🕐
62. N 皇后（LeetCode 51，困难） — [力扣原题](https://leetcode.cn/problems/n-queens/) · [本站题解](/blog/posts/leetcode-51) 🕐

## 二分查找

63. 搜索插入位置（LeetCode 35，简单） — [力扣原题](https://leetcode.cn/problems/search-insert-position/) · [本站题解](/blog/posts/leetcode-35) 🕐
64. 搜索二维矩阵（LeetCode 74，中等） — [力扣原题](https://leetcode.cn/problems/search-a-2d-matrix/) · [本站题解](/blog/posts/leetcode-74) 🕐
65. 在排序数组中查找元素的第一个和最后一个位置（LeetCode 34，中等） — [力扣原题](https://leetcode.cn/problems/find-first-and-last-position-of-element-in-sorted-array/) · [本站题解](/blog/posts/leetcode-34) 🕐
66. 搜索旋转排序数组（LeetCode 33，中等） — [力扣原题](https://leetcode.cn/problems/search-in-rotated-sorted-array/) · [本站题解](/blog/posts/leetcode-33) 🕐
67. 寻找旋转排序数组中的最小值（LeetCode 153，中等） — [力扣原题](https://leetcode.cn/problems/find-minimum-in-rotated-sorted-array/) · [本站题解](/blog/posts/leetcode-153) 🕐
68. 寻找两个正序数组的中位数（LeetCode 4，困难） — [力扣原题](https://leetcode.cn/problems/median-of-two-sorted-arrays/) · [本站题解](/blog/posts/leetcode-4) 🕐

## 栈

69. 有效的括号（LeetCode 20，简单） — [力扣原题](https://leetcode.cn/problems/valid-parentheses/) · [本站题解](/blog/posts/leetcode-20) ✅
70. 最小栈（LeetCode 155，中等） — [力扣原题](https://leetcode.cn/problems/min-stack/) · [本站题解](/blog/posts/leetcode-155) 🕐
71. 字符串解码（LeetCode 394，中等） — [力扣原题](https://leetcode.cn/problems/decode-string/) · [本站题解](/blog/posts/leetcode-394) 🕐
72. 每日温度（LeetCode 739，中等） — [力扣原题](https://leetcode.cn/problems/daily-temperatures/) · [本站题解](/blog/posts/leetcode-739) 🕐
73. 柱状图中最大的矩形（LeetCode 84，困难） — [力扣原题](https://leetcode.cn/problems/largest-rectangle-in-histogram/) · [本站题解](/blog/posts/leetcode-84) 🕐

## 堆

74. 数组中的第 K 个最大元素（LeetCode 215，中等） — [力扣原题](https://leetcode.cn/problems/kth-largest-element-in-an-array/) · [本站题解](/blog/posts/leetcode-215) 🕐
75. 前 K 个高频元素（LeetCode 347，中等） — [力扣原题](https://leetcode.cn/problems/top-k-frequent-elements/) · [本站题解](/blog/posts/leetcode-347) 🕐
76. 数据流的中位数（LeetCode 295，困难） — [力扣原题](https://leetcode.cn/problems/find-median-from-data-stream/) · [本站题解](/blog/posts/leetcode-295) 🕐

## 贪心算法

77. 买卖股票的最佳时机（LeetCode 121，简单） — [力扣原题](https://leetcode.cn/problems/best-time-to-buy-and-sell-stock/) · [本站题解](/blog/posts/leetcode-121) 🕐
78. 跳跃游戏（LeetCode 55，中等） — [力扣原题](https://leetcode.cn/problems/jump-game/) · [本站题解](/blog/posts/leetcode-55) 🕐
79. 跳跃游戏 II（LeetCode 45，中等） — [力扣原题](https://leetcode.cn/problems/jump-game-ii/) · [本站题解](/blog/posts/leetcode-45) 🕐
80. 划分字母区间（LeetCode 763，中等） — [力扣原题](https://leetcode.cn/problems/partition-labels/) · [本站题解](/blog/posts/leetcode-763) 🕐

## 动态规划

81. 爬楼梯（LeetCode 70，简单） — [力扣原题](https://leetcode.cn/problems/climbing-stairs/) · [本站题解](/blog/posts/leetcode-70) 🕐
82. 杨辉三角（LeetCode 118，简单） — [力扣原题](https://leetcode.cn/problems/pascals-triangle/) · [本站题解](/blog/posts/leetcode-118) 🕐
83. 打家劫舍（LeetCode 198，中等） — [力扣原题](https://leetcode.cn/problems/house-robber/) · [本站题解](/blog/posts/leetcode-198) 🕐
84. 完全平方数（LeetCode 279，中等） — [力扣原题](https://leetcode.cn/problems/perfect-squares/) · [本站题解](/blog/posts/leetcode-279) 🕐
85. 零钱兑换（LeetCode 322，中等） — [力扣原题](https://leetcode.cn/problems/coin-change/) · [本站题解](/blog/posts/leetcode-322) 🕐
86. 单词拆分（LeetCode 139，中等） — [力扣原题](https://leetcode.cn/problems/word-break/) · [本站题解](/blog/posts/leetcode-139) 🕐
87. 最长递增子序列（LeetCode 300，中等） — [力扣原题](https://leetcode.cn/problems/longest-increasing-subsequence/) · [本站题解](/blog/posts/leetcode-300) 🕐
88. 乘积最大子数组（LeetCode 152，中等） — [力扣原题](https://leetcode.cn/problems/maximum-product-subarray/) · [本站题解](/blog/posts/leetcode-152) 🕐
89. 分割等和子集（LeetCode 416，中等） — [力扣原题](https://leetcode.cn/problems/partition-equal-subset-sum/) · [本站题解](/blog/posts/leetcode-416) 🕐
90. 最长有效括号（LeetCode 32，困难） — [力扣原题](https://leetcode.cn/problems/longest-valid-parentheses/) · [本站题解](/blog/posts/leetcode-32) 🕐

## 多维动态规划

91. 不同路径（LeetCode 62，中等） — [力扣原题](https://leetcode.cn/problems/unique-paths/) · [本站题解](/blog/posts/leetcode-62) 🕐
92. 最小路径和（LeetCode 64，中等） — [力扣原题](https://leetcode.cn/problems/minimum-path-sum/) · [本站题解](/blog/posts/leetcode-64) 🕐
93. 最长回文子串（LeetCode 5，中等） — [力扣原题](https://leetcode.cn/problems/longest-palindromic-substring/) · [本站题解](/blog/posts/leetcode-5) 🕐
94. 最长公共子序列（LeetCode 1143，中等） — [力扣原题](https://leetcode.cn/problems/longest-common-subsequence/) · [本站题解](/blog/posts/leetcode-1143) 🕐
95. 编辑距离（LeetCode 72，中等） — [力扣原题](https://leetcode.cn/problems/edit-distance/) · [本站题解](/blog/posts/leetcode-72) 🕐

## 技巧

96. 只出现一次的数字（LeetCode 136，简单） — [力扣原题](https://leetcode.cn/problems/single-number/) · [本站题解](/blog/posts/leetcode-136) 🕐
97. 多数元素（LeetCode 169，简单） — [力扣原题](https://leetcode.cn/problems/majority-element/) · [本站题解](/blog/posts/leetcode-169) 🕐
98. 颜色分类（LeetCode 75，中等） — [力扣原题](https://leetcode.cn/problems/sort-colors/) · [本站题解](/blog/posts/leetcode-75) 🕐
99. 下一个排列（LeetCode 31，中等） — [力扣原题](https://leetcode.cn/problems/next-permutation/) · [本站题解](/blog/posts/leetcode-31) 🕐
100. 寻找重复数（LeetCode 287，中等） — [力扣原题](https://leetcode.cn/problems/find-the-duplicate-number/) · [本站题解](/blog/posts/leetcode-287) 🕐
',
    pinned = 1,
    updated_at = NOW()
WHERE slug = 'leetcode-hot-100';
