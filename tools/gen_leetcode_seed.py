# -*- coding: utf-8 -*-
"""
gen_leetcode_seed.py
--------------------
生成 LeetCode Hot 100 种子数据 SQL（Flyway 迁移 V2_050）。

读取 算法/batch-*/ 下的 27 篇已完成博客正文与发布信息，
结合内置的 100 题清单与 72 篇占位题面，生成：
  - 100 篇题解文章（27 篇完整 + 72 篇占位 + 1 篇已存在的 LeetCode 20 归并）
  - 1 篇置顶索引文章（leetcode-hot-100）
  - sr_blog_topic_post 专题关系（力扣专栏 leetcode）
输出到 backend/star-rain-boot/src/main/resources/db/migration/V2_050__leetcode_hot100_seed.sql

用法：
  python tools/gen_leetcode_seed.py
"""
import os
import re

# 项目根目录（本脚本位于 tools/ 下）
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ALGO_DIR = os.path.join(ROOT, "算法")
OUT_PATH = os.path.join(
    ROOT,
    "backend", "star-rain-boot", "src", "main", "resources",
    "db", "migration", "V2_050__leetcode_hot100_seed.sql",
)

# 全部文章统一作者（逻辑关联 sr_account.id）：v2_admin 的账号 id
ACCOUNT_ID = 1
# 统一发布时间
PUBLISHED_AT = "2026-11-04 08:00:00"

# 力扣专栏 slug
TOPIC_SLUG = "leetcode"


def esc(s):
    """把字符串转成 MySQL 单引号字符串字面量（转义反斜杠与单引号）。"""
    if s is None:
        return "NULL"
    return "'" + s.replace("\\", "\\\\").replace("'", "''") + "'"


# ---------------------------------------------------------------------------
# 100 题清单
# 每个元素：dict(seq=博客序号, lc=力扣题号, name=中文题名, en=英文题名,
#              slug=力扣英文短名, level=难度, cat=专题, kind=类型)
# kind 取值：
#   batch    —— 已完成博客，正文与标题摘要从 算法/batch-*/ 读取
#   existing —— 数据库中已存在完整博客（LeetCode 20 有效的括号），不新建
#   template —— 占位模板，题面写在 TEMPLATE_STATEMENTS 里
# ---------------------------------------------------------------------------
PROBLEMS = [
    dict(seq=1, lc=1, name="两数之和", en="Two Sum", slug="two-sum", level="简单", cat="哈希", kind="batch"),
    dict(seq=2, lc=49, name="字母异位词分组", en="Group Anagrams", slug="group-anagrams", level="中等", cat="哈希", kind="batch"),
    dict(seq=3, lc=128, name="最长连续序列", en="Longest Consecutive Sequence", slug="longest-consecutive-sequence", level="中等", cat="哈希", kind="batch"),
    dict(seq=4, lc=283, name="移动零", en="Move Zeroes", slug="move-zeroes", level="简单", cat="双指针", kind="batch"),
    dict(seq=5, lc=11, name="盛最多水的容器", en="Container With Most Water", slug="container-with-most-water", level="中等", cat="双指针", kind="batch"),
    dict(seq=6, lc=15, name="三数之和", en="3Sum", slug="3sum", level="中等", cat="双指针", kind="batch"),
    dict(seq=7, lc=42, name="接雨水", en="Trapping Rain Water", slug="trapping-rain-water", level="困难", cat="双指针", kind="batch"),
    dict(seq=8, lc=3, name="无重复字符的最长子串", en="Longest Substring Without Repeating Characters", slug="longest-substring-without-repeating-characters", level="中等", cat="滑动窗口", kind="batch"),
    dict(seq=9, lc=438, name="找到字符串中所有字母异位词", en="Find All Anagrams in a String", slug="find-all-anagrams-in-a-string", level="中等", cat="滑动窗口", kind="batch"),
    dict(seq=10, lc=560, name="和为 K 的子数组", en="Subarray Sum Equals K", slug="subarray-sum-equals-k", level="中等", cat="子串", kind="batch"),
    dict(seq=11, lc=239, name="滑动窗口最大值", en="Sliding Window Maximum", slug="sliding-window-maximum", level="困难", cat="子串", kind="batch"),
    dict(seq=12, lc=76, name="最小覆盖子串", en="Minimum Window Substring", slug="minimum-window-substring", level="困难", cat="子串", kind="batch"),
    dict(seq=13, lc=53, name="最大子数组和", en="Maximum Subarray", slug="maximum-subarray", level="中等", cat="普通数组", kind="batch"),
    dict(seq=14, lc=56, name="合并区间", en="Merge Intervals", slug="merge-intervals", level="中等", cat="普通数组", kind="batch"),
    dict(seq=15, lc=189, name="轮转数组", en="Rotate Array", slug="rotate-array", level="中等", cat="普通数组", kind="batch"),
    dict(seq=16, lc=238, name="除自身以外数组的乘积", en="Product of Array Except Self", slug="product-of-array-except-self", level="中等", cat="普通数组", kind="batch"),
    dict(seq=17, lc=41, name="缺失的第一个正数", en="First Missing Positive", slug="first-missing-positive", level="困难", cat="普通数组", kind="batch"),
    dict(seq=18, lc=73, name="矩阵置零", en="Set Matrix Zeroes", slug="set-matrix-zeroes", level="中等", cat="矩阵", kind="batch"),
    dict(seq=19, lc=54, name="螺旋矩阵", en="Spiral Matrix", slug="spiral-matrix", level="中等", cat="矩阵", kind="batch"),
    dict(seq=20, lc=48, name="旋转图像", en="Rotate Image", slug="rotate-image", level="中等", cat="矩阵", kind="batch"),
    dict(seq=21, lc=240, name="搜索二维矩阵 II", en="Search a 2D Matrix II", slug="search-a-2d-matrix-ii", level="中等", cat="矩阵", kind="batch"),
    dict(seq=22, lc=160, name="相交链表", en="Intersection of Two Linked Lists", slug="intersection-of-two-linked-lists", level="简单", cat="链表", kind="batch"),
    dict(seq=23, lc=206, name="反转链表", en="Reverse Linked List", slug="reverse-linked-list", level="简单", cat="链表", kind="batch"),
    dict(seq=24, lc=234, name="回文链表", en="Palindrome Linked List", slug="palindrome-linked-list", level="简单", cat="链表", kind="batch"),
    dict(seq=25, lc=141, name="环形链表", en="Linked List Cycle", slug="linked-list-cycle", level="简单", cat="链表", kind="batch"),
    dict(seq=26, lc=142, name="环形链表 II", en="Linked List Cycle II", slug="linked-list-cycle-ii", level="中等", cat="链表", kind="batch"),
    dict(seq=27, lc=21, name="合并两个有序链表", en="Merge Two Sorted Lists", slug="merge-two-sorted-lists", level="简单", cat="链表", kind="batch"),
    dict(seq=28, lc=2, name="两数相加", en="Add Two Numbers", slug="add-two-numbers", level="中等", cat="链表", kind="batch"),
    dict(seq=29, lc=19, name="删除链表的倒数第 N 个结点", en="Remove Nth Node From End of List", slug="remove-nth-node-from-end-of-list", level="中等", cat="链表", kind="batch"),
    dict(seq=30, lc=24, name="两两交换链表中的节点", en="Swap Nodes in Pairs", slug="swap-nodes-in-pairs", level="中等", cat="链表", kind="batch"),
    dict(seq=31, lc=25, name="K 个一组翻转链表", en="Reverse Nodes in k-Group", slug="reverse-nodes-in-k-group", level="困难", cat="链表", kind="batch"),
    dict(seq=32, lc=138, name="随机链表的复制", en="Copy List with Random Pointer", slug="copy-list-with-random-pointer", level="中等", cat="链表", kind="batch"),
    dict(seq=33, lc=148, name="排序链表", en="Sort List", slug="sort-list", level="中等", cat="链表", kind="batch"),
    dict(seq=34, lc=23, name="合并 K 个升序链表", en="Merge k Sorted Lists", slug="merge-k-sorted-lists", level="困难", cat="链表", kind="template"),
    dict(seq=35, lc=146, name="LRU 缓存", en="LRU Cache", slug="lru-cache", level="中等", cat="链表", kind="template"),
    dict(seq=36, lc=94, name="二叉树的中序遍历", en="Binary Tree Inorder Traversal", slug="binary-tree-inorder-traversal", level="简单", cat="二叉树", kind="template"),
    dict(seq=37, lc=104, name="二叉树的最大深度", en="Maximum Depth of Binary Tree", slug="maximum-depth-of-binary-tree", level="简单", cat="二叉树", kind="template"),
    dict(seq=38, lc=226, name="翻转二叉树", en="Invert Binary Tree", slug="invert-binary-tree", level="简单", cat="二叉树", kind="template"),
    dict(seq=39, lc=101, name="对称二叉树", en="Symmetric Tree", slug="symmetric-tree", level="简单", cat="二叉树", kind="template"),
    dict(seq=40, lc=543, name="二叉树的直径", en="Diameter of Binary Tree", slug="diameter-of-binary-tree", level="简单", cat="二叉树", kind="template"),
    dict(seq=41, lc=102, name="二叉树的层序遍历", en="Binary Tree Level Order Traversal", slug="binary-tree-level-order-traversal", level="中等", cat="二叉树", kind="template"),
    dict(seq=42, lc=108, name="将有序数组转换为二叉搜索树", en="Convert Sorted Array to Binary Search Tree", slug="convert-sorted-array-to-binary-search-tree", level="简单", cat="二叉树", kind="template"),
    dict(seq=43, lc=98, name="验证二叉搜索树", en="Validate Binary Search Tree", slug="validate-binary-search-tree", level="中等", cat="二叉树", kind="template"),
    dict(seq=44, lc=230, name="二叉搜索树中第 K 小的元素", en="Kth Smallest Element in a BST", slug="kth-smallest-element-in-a-bst", level="中等", cat="二叉树", kind="template"),
    dict(seq=45, lc=199, name="二叉树的右视图", en="Binary Tree Right Side View", slug="binary-tree-right-side-view", level="中等", cat="二叉树", kind="template"),
    dict(seq=46, lc=114, name="二叉树展开为链表", en="Flatten Binary Tree to Linked List", slug="flatten-binary-tree-to-linked-list", level="中等", cat="二叉树", kind="template"),
    dict(seq=47, lc=105, name="从前序与中序遍历序列构造二叉树", en="Construct Binary Tree from Preorder and Inorder Traversal", slug="construct-binary-tree-from-preorder-and-inorder-traversal", level="中等", cat="二叉树", kind="template"),
    dict(seq=48, lc=437, name="路径总和 III", en="Path Sum III", slug="path-sum-iii", level="中等", cat="二叉树", kind="template"),
    dict(seq=49, lc=236, name="二叉树的最近公共祖先", en="Lowest Common Ancestor of a Binary Tree", slug="lowest-common-ancestor-of-a-binary-tree", level="中等", cat="二叉树", kind="template"),
    dict(seq=50, lc=124, name="二叉树中的最大路径和", en="Binary Tree Maximum Path Sum", slug="binary-tree-maximum-path-sum", level="困难", cat="二叉树", kind="template"),
    dict(seq=51, lc=200, name="岛屿数量", en="Number of Islands", slug="number-of-islands", level="中等", cat="图论", kind="template"),
    dict(seq=52, lc=994, name="腐烂的橘子", en="Rotting Oranges", slug="rotting-oranges", level="中等", cat="图论", kind="template"),
    dict(seq=53, lc=207, name="课程表", en="Course Schedule", slug="course-schedule", level="中等", cat="图论", kind="template"),
    dict(seq=54, lc=208, name="实现 Trie (前缀树)", en="Implement Trie (Prefix Tree)", slug="implement-trie-prefix-tree", level="中等", cat="图论", kind="template"),
    dict(seq=55, lc=46, name="全排列", en="Permutations", slug="permutations", level="中等", cat="回溯", kind="template"),
    dict(seq=56, lc=78, name="子集", en="Subsets", slug="subsets", level="中等", cat="回溯", kind="template"),
    dict(seq=57, lc=17, name="电话号码的字母组合", en="Letter Combinations of a Phone Number", slug="letter-combinations-of-a-phone-number", level="中等", cat="回溯", kind="template"),
    dict(seq=58, lc=39, name="组合总和", en="Combination Sum", slug="combination-sum", level="中等", cat="回溯", kind="template"),
    dict(seq=59, lc=22, name="括号生成", en="Generate Parentheses", slug="generate-parentheses", level="中等", cat="回溯", kind="template"),
    dict(seq=60, lc=79, name="单词搜索", en="Word Search", slug="word-search", level="中等", cat="回溯", kind="template"),
    dict(seq=61, lc=131, name="分割回文串", en="Palindrome Partitioning", slug="palindrome-partitioning", level="中等", cat="回溯", kind="template"),
    dict(seq=62, lc=51, name="N 皇后", en="N-Queens", slug="n-queens", level="困难", cat="回溯", kind="template"),
    dict(seq=63, lc=35, name="搜索插入位置", en="Search Insert Position", slug="search-insert-position", level="简单", cat="二分查找", kind="template"),
    dict(seq=64, lc=74, name="搜索二维矩阵", en="Search a 2D Matrix", slug="search-a-2d-matrix", level="中等", cat="二分查找", kind="template"),
    dict(seq=65, lc=34, name="在排序数组中查找元素的第一个和最后一个位置", en="Find First and Last Position of Element in Sorted Array", slug="find-first-and-last-position-of-element-in-sorted-array", level="中等", cat="二分查找", kind="template"),
    dict(seq=66, lc=33, name="搜索旋转排序数组", en="Search in Rotated Sorted Array", slug="search-in-rotated-sorted-array", level="中等", cat="二分查找", kind="template"),
    dict(seq=67, lc=153, name="寻找旋转排序数组中的最小值", en="Find Minimum in Rotated Sorted Array", slug="find-minimum-in-rotated-sorted-array", level="中等", cat="二分查找", kind="template"),
    dict(seq=68, lc=4, name="寻找两个正序数组的中位数", en="Median of Two Sorted Arrays", slug="median-of-two-sorted-arrays", level="困难", cat="二分查找", kind="template"),
    dict(seq=69, lc=20, name="有效的括号", en="Valid Parentheses", slug="valid-parentheses", level="简单", cat="栈", kind="existing"),
    dict(seq=70, lc=155, name="最小栈", en="Min Stack", slug="min-stack", level="中等", cat="栈", kind="template"),
    dict(seq=71, lc=394, name="字符串解码", en="Decode String", slug="decode-string", level="中等", cat="栈", kind="template"),
    dict(seq=72, lc=739, name="每日温度", en="Daily Temperatures", slug="daily-temperatures", level="中等", cat="栈", kind="template"),
    dict(seq=73, lc=84, name="柱状图中最大的矩形", en="Largest Rectangle in Histogram", slug="largest-rectangle-in-histogram", level="困难", cat="栈", kind="template"),
    dict(seq=74, lc=215, name="数组中的第 K 个最大元素", en="Kth Largest Element in an Array", slug="kth-largest-element-in-an-array", level="中等", cat="堆", kind="template"),
    dict(seq=75, lc=347, name="前 K 个高频元素", en="Top K Frequent Elements", slug="top-k-frequent-elements", level="中等", cat="堆", kind="template"),
    dict(seq=76, lc=295, name="数据流的中位数", en="Find Median from Data Stream", slug="find-median-from-data-stream", level="困难", cat="堆", kind="template"),
    dict(seq=77, lc=121, name="买卖股票的最佳时机", en="Best Time to Buy and Sell Stock", slug="best-time-to-buy-and-sell-stock", level="简单", cat="贪心算法", kind="template"),
    dict(seq=78, lc=55, name="跳跃游戏", en="Jump Game", slug="jump-game", level="中等", cat="贪心算法", kind="template"),
    dict(seq=79, lc=45, name="跳跃游戏 II", en="Jump Game II", slug="jump-game-ii", level="中等", cat="贪心算法", kind="template"),
    dict(seq=80, lc=763, name="划分字母区间", en="Partition Labels", slug="partition-labels", level="中等", cat="贪心算法", kind="template"),
    dict(seq=81, lc=70, name="爬楼梯", en="Climbing Stairs", slug="climbing-stairs", level="简单", cat="动态规划", kind="template"),
    dict(seq=82, lc=118, name="杨辉三角", en="Pascal's Triangle", slug="pascals-triangle", level="简单", cat="动态规划", kind="template"),
    dict(seq=83, lc=198, name="打家劫舍", en="House Robber", slug="house-robber", level="中等", cat="动态规划", kind="template"),
    dict(seq=84, lc=279, name="完全平方数", en="Perfect Squares", slug="perfect-squares", level="中等", cat="动态规划", kind="template"),
    dict(seq=85, lc=322, name="零钱兑换", en="Coin Change", slug="coin-change", level="中等", cat="动态规划", kind="template"),
    dict(seq=86, lc=139, name="单词拆分", en="Word Break", slug="word-break", level="中等", cat="动态规划", kind="template"),
    dict(seq=87, lc=300, name="最长递增子序列", en="Longest Increasing Subsequence", slug="longest-increasing-subsequence", level="中等", cat="动态规划", kind="template"),
    dict(seq=88, lc=152, name="乘积最大子数组", en="Maximum Product Subarray", slug="maximum-product-subarray", level="中等", cat="动态规划", kind="template"),
    dict(seq=89, lc=416, name="分割等和子集", en="Partition Equal Subset Sum", slug="partition-equal-subset-sum", level="中等", cat="动态规划", kind="template"),
    dict(seq=90, lc=32, name="最长有效括号", en="Longest Valid Parentheses", slug="longest-valid-parentheses", level="困难", cat="动态规划", kind="template"),
    dict(seq=91, lc=62, name="不同路径", en="Unique Paths", slug="unique-paths", level="中等", cat="多维动态规划", kind="template"),
    dict(seq=92, lc=64, name="最小路径和", en="Minimum Path Sum", slug="minimum-path-sum", level="中等", cat="多维动态规划", kind="template"),
    dict(seq=93, lc=5, name="最长回文子串", en="Longest Palindromic Substring", slug="longest-palindromic-substring", level="中等", cat="多维动态规划", kind="template"),
    dict(seq=94, lc=1143, name="最长公共子序列", en="Longest Common Subsequence", slug="longest-common-subsequence", level="中等", cat="多维动态规划", kind="template"),
    dict(seq=95, lc=72, name="编辑距离", en="Edit Distance", slug="edit-distance", level="中等", cat="多维动态规划", kind="template"),
    dict(seq=96, lc=136, name="只出现一次的数字", en="Single Number", slug="single-number", level="简单", cat="技巧", kind="template"),
    dict(seq=97, lc=169, name="多数元素", en="Majority Element", slug="majority-element", level="简单", cat="技巧", kind="template"),
    dict(seq=98, lc=75, name="颜色分类", en="Sort Colors", slug="sort-colors", level="中等", cat="技巧", kind="template"),
    dict(seq=99, lc=31, name="下一个排列", en="Next Permutation", slug="next-permutation", level="中等", cat="技巧", kind="template"),
    dict(seq=100, lc=287, name="寻找重复数", en="Find the Duplicate Number", slug="find-the-duplicate-number", level="中等", cat="技巧", kind="template"),
]

# 已完成博客：seq -> (批次目录, 文件名前缀)
BATCH_FILES = {
    1: ("batch-01", "01-两数之和"),
    2: ("batch-01", "02-字母异位词分组"),
    3: ("batch-01", "03-最长连续序列"),
    4: ("batch-02", "04-移动零"),
    5: ("batch-02", "05-盛最多水的容器"),
    6: ("batch-02", "06-三数之和"),
    7: ("batch-03", "07-接雨水"),
    8: ("batch-03", "08-无重复字符的最长子串"),
    9: ("batch-03", "09-找到字符串中所有字母异位词"),
    10: ("batch-04", "10-和为K的子数组"),
    11: ("batch-04", "11-滑动窗口最大值"),
    12: ("batch-04", "12-最小覆盖子串"),
    13: ("batch-05", "13-最大子数组和"),
    14: ("batch-05", "14-合并区间"),
    15: ("batch-05", "15-轮转数组"),
    16: ("batch-06", "16-除了自身以外数组的乘积"),
    17: ("batch-06", "17-缺失的第一个正数"),
    18: ("batch-06", "18-矩阵置零"),
    19: ("batch-07", "19-螺旋矩阵"),
    20: ("batch-07", "20-旋转图像"),
    21: ("batch-07", "21-搜索二维矩阵II"),
    22: ("batch-08", "22-相交链表"),
    23: ("batch-08", "23-反转链表"),
    24: ("batch-08", "24-回文链表"),
    28: ("batch-10", "28-两数相加"),
    29: ("batch-10", "29-删除链表的倒数第N个结点"),
    30: ("batch-10", "30-两两交换链表中的节点"),
    25: ("batch-09", "25-环形链表"),
    26: ("batch-09", "26-环形链表II"),
    27: ("batch-09", "27-合并两个有序链表"),
    31: ("batch-11", "31-K个一组翻转链表"),
    32: ("batch-11", "32-随机链表的复制"),
    33: ("batch-11", "33-排序链表"),
    34: ("batch-12", "34-合并K个升序链表"),
    35: ("batch-12", "35-LRU缓存"),
    36: ("batch-12", "36-二叉树的中序遍历"),
    37: ("batch-13", "37-二叉树的最大深度"),
    38: ("batch-13", "38-翻转二叉树"),
    39: ("batch-13", "39-对称二叉树"),
    40: ("batch-14", "40-二叉树的直径"),
    41: ("batch-14", "41-二叉树的层序遍历"),
    42: ("batch-14", "42-将有序数组转换为二叉搜索树"),
    43: ("batch-15", "43-验证二叉搜索树"),
    44: ("batch-15", "44-二叉搜索树中第K小的元素"),
    45: ("batch-15", "45-二叉树的右视图"),
    46: ("batch-16", "46-二叉树展开为链表"),
    47: ("batch-16", "47-从前序与中序遍历序列构造二叉树"),
    48: ("batch-16", "48-路径总和III"),
    49: ("batch-17", "49-二叉树的最近公共祖先"),
    50: ("batch-17", "50-二叉树中的最大路径和"),
    51: ("batch-17", "51-岛屿数量"),
    52: ("batch-18", "52-腐烂的橘子"),
    53: ("batch-18", "53-课程表"),
    54: ("batch-18", "54-实现Trie前缀树"),
    55: ("batch-19", "55-全排列"),
    56: ("batch-19", "56-子集"),
    57: ("batch-19", "57-电话号码的字母组合"),
    58: ("batch-20", "58-组合总和"),
    59: ("batch-20", "59-括号生成"),
    60: ("batch-20", "60-单词搜索"),
    61: ("batch-21", "61-分割回文串"),
    62: ("batch-21", "62-N皇后"),
    63: ("batch-21", "63-搜索插入位置"),
    64: ("batch-22", "64-搜索二维矩阵"),
    65: ("batch-22", "65-在排序数组中查找元素的第一个和最后一个位置"),
    66: ("batch-22", "66-搜索旋转排序数组"),
    67: ("batch-23", "67-寻找旋转排序数组中的最小值"),
    68: ("batch-23", "68-寻找两个正序数组的中位数"),
    70: ("batch-24", "70-最小栈"),
    71: ("batch-24", "71-字符串解码"),
    72: ("batch-24", "72-每日温度"),
    73: ("batch-25", "73-柱状图中最大的矩形"),
    74: ("batch-25", "74-数组中的第K个最大元素"),
    75: ("batch-25", "75-前K个高频元素"),
    76: ("batch-26", "76-数据流的中位数"),
    77: ("batch-26", "77-买卖股票的最佳时机"),
    78: ("batch-26", "78-跳跃游戏"),
    79: ("batch-27", "79-跳跃游戏II"),
    80: ("batch-27", "80-划分字母区间"),
    81: ("batch-27", "81-爬楼梯"),
    82: ("batch-28", "82-杨辉三角"),
    83: ("batch-28", "83-打家劫舍"),
    84: ("batch-28", "84-完全平方数"),
    85: ("batch-29", "85-零钱兑换"),
    86: ("batch-29", "86-单词拆分"),
    87: ("batch-29", "87-最长递增子序列"),
    88: ("batch-30", "88-乘积最大子数组"),
    89: ("batch-30", "89-分割等和子集"),
    90: ("batch-30", "90-最长有效括号"),
    91: ("batch-31", "91-不同路径"),
    92: ("batch-31", "92-最小路径和"),
    93: ("batch-31", "93-最长回文子串"),
    94: ("batch-32", "94-最长公共子序列"),
    95: ("batch-32", "95-编辑距离"),
    96: ("batch-32", "96-只出现一次的数字"),
    97: ("batch-33", "97-多数元素"),
    98: ("batch-33", "98-颜色分类"),
    99: ("batch-33", "99-下一个排列"),
    100: ("batch-34", "100-寻找重复数"),
}

# 72 篇占位题面：seq -> 题面 markdown（简洁的题意描述，含输入输出与示例）
TEMPLATE_STATEMENTS = {
    25: "给定一个链表，判断链表中是否存在环。如果链表中某个节点的 `next` 指针指向了链表中更靠前的节点，就形成了环。\n\n**输入：** 链表头节点 `head`。\n**输出：** 若存在环返回 `true`，否则返回 `false`。\n\n**示例：** 链表 `3 -> 2 -> 0 -> -4`，且 `-4` 的 `next` 指向 `2`，则存在环，返回 `true`。",
    26: "给定一个链表，返回链表开始入环的第一个节点；如果链表无环，返回 `null`。不允许修改链表结构。\n\n**输入：** 链表头节点 `head`。\n**输出：** 入环的节点引用，或无环时返回 `null`。\n\n**示例：** 链表 `3 -> 2 -> 0 -> -4`，`-4` 指向 `2`，则入环节点为值为 `2` 的节点。",
    27: "将两个升序链表合并为一个新的升序链表并返回。新链表由两个链表的节点拼接而成。\n\n**输入：** 两个有序链表 `list1`、`list2`。\n**输出：** 合并后的有序链表头节点。\n\n**示例：** `list1 = [1,2,4]`，`list2 = [1,3,4]`，合并结果为 `[1,1,2,3,4,4]`。",
    31: "给你一个链表，每 `k` 个节点一组进行翻转，返回翻转后的链表。若剩余节点不足 `k` 个，则保持原有顺序。\n\n**输入：** 链表头节点 `head` 与正整数 `k`。\n**输出：** 翻转后的链表头节点。\n\n**示例：** `head = [1,2,3,4,5]`，`k = 2`，结果为 `[2,1,4,3,5]`。",
    32: "给定一个链表，每个节点除 `next` 外还有一个 `random` 指针指向链表中任意节点或 `null`。请深拷贝该链表并返回新链表的头节点。\n\n**输入：** 原链表头节点 `head`。\n**输出：** 深拷贝后的新链表头节点，`next` 与 `random` 结构一致。",
    33: "给定一个链表，将其按升序排序并返回排序后的链表。要求时间复杂度不超过 `O(n log n)`。\n\n**输入：** 链表头节点 `head`。\n**输出：** 升序排序后的链表头节点。\n\n**示例：** `[4,2,1,3]` 排序为 `[1,2,3,4]`。",
    34: "合并 `k` 个升序链表为一个升序链表并返回。\n\n**输入：** 链表数组 `lists`。\n**输出：** 合并后的升序链表头节点。\n\n**示例：** `lists = [[1,4,5],[1,3,4],[2,6]]`，合并为 `[1,1,2,3,4,4,5,6]`。",
    35: "设计并实现一个满足 LRU（最近最少使用）缓存约束的数据结构，支持 `get` 与 `put` 操作，要求 `get` 与 `put` 均为 `O(1)`。\n\n**输入：** 容量 `capacity` 及一系列 `get(key)`、`put(key, value)` 操作。\n**输出：** `get` 返回对应值，不存在返回 `-1`；`put` 时若超出容量则逐出最久未使用的键。",
    36: "给定二叉树的根节点，返回其节点值的中序遍历序列（左子树 → 根 → 右子树）。\n\n**输入：** 二叉树根节点 `root`。\n**输出：** 中序遍历得到的节点值列表。\n\n**示例：** 树 `[1,null,2,3]` 的中序遍历为 `[1,3,2]`。",
    37: "给定二叉树根节点，返回其最大深度（从根节点到最远叶子节点的最长路径上的节点数）。\n\n**输入：** 根节点 `root`。\n**输出：** 最大深度。\n\n**示例：** `[3,9,20,null,null,15,7]` 的最大深度为 `3`。",
    38: "给定二叉树根节点，翻转这棵二叉树（交换每个节点的左右子树），返回翻转后的根节点。\n\n**输入：** 根节点 `root`。\n**输出：** 翻转后的根节点。\n\n**示例：** `[4,2,7,1,3,6,9]` 翻转为 `[4,7,2,9,6,3,1]`。",
    39: "判断一棵二叉树是否轴对称（以根节点为中心左右镜像对称）。\n\n**输入：** 根节点 `root`。\n**输出：** 对称返回 `true`，否则 `false`。\n\n**示例：** `[1,2,2,3,4,4,3]` 对称；`[1,2,2,null,3,null,3]` 不对称。",
    40: "给定二叉树根节点，返回树的直径（任意两个节点之间最长路径的边数）。\n\n**输入：** 根节点 `root`。\n**输出：** 直径（最长路径的边数）。\n\n**示例：** `[1,2,3,4,5]` 的直径为 `3`（路径 `4-2-1-3` 或 `5-2-1-3`）。",
    41: "给定二叉树根节点，返回其层序遍历结果（逐层从左到右，每层为一个子数组）。\n\n**输入：** 根节点 `root`。\n**输出：** 层序遍历的二维列表。\n\n**示例：** `[3,9,20,null,null,15,7]` 的结果为 `[[3],[9,20],[15,7]]`。",
    42: "给定一个升序整数数组，将其转换为一棵高度平衡的二叉搜索树（每个节点的左右子树高度差不超过 1）。\n\n**输入：** 升序数组 `nums`。\n**输出：** 高度平衡的二叉搜索树根节点。\n\n**示例：** `[-10,-3,0,5,9]` 可构造为以 `0` 为根的平衡 BST。",
    43: "给定二叉树根节点，判断其是否为有效的二叉搜索树（左子树所有值小于根、右子树所有值大于根，且左右子树也满足）。\n\n**输入：** 根节点 `root`。\n**输出：** 有效返回 `true`，否则 `false`。\n\n**示例：** `[2,1,3]` 有效；`[5,1,4,null,null,3,6]` 无效。",
    44: "给定二叉搜索树根节点和一个整数 `k`，返回其中序遍历序列的第 `k` 个元素（即第 `k` 小的值）。\n\n**输入：** 根节点 `root` 与整数 `k`。\n**输出：** 第 `k` 小的元素值。\n\n**示例：** `[3,1,4,null,2]`，`k=1` 返回 `1`。",
    45: "给定二叉树根节点，返回从右侧看这棵树时能看到的节点值（每层最右侧的节点）。\n\n**输入：** 根节点 `root`。\n**输出：** 右视图节点值列表（自上而下）。\n\n**示例：** `[1,2,3,null,5,null,4]` 的右视图为 `[1,3,4]`。",
    46: "给定二叉树根节点，将其展开为一个单链表（按先序遍历顺序，每个节点左子指针为空、右子指针指向下一个节点），要求原地修改。\n\n**输入：** 根节点 `root`。\n**输出：** 原地展开后的根节点（链表形态）。\n\n**示例：** `[1,2,5,3,4,null,6]` 展开为 `1 -> 2 -> 3 -> 4 -> 5 -> 6`。",
    47: "给定二叉树的前序遍历与中序遍历序列（不含重复值），构造并返回该二叉树。\n\n**输入：** 前序数组 `preorder` 与中序数组 `inorder`。\n**输出：** 构造出的二叉树根节点。\n\n**示例：** `preorder = [3,9,20,15,7]`，`inorder = [9,3,15,20,7]`。",
    48: "给定二叉树根节点与整数 `targetSum`，求路径和等于 `targetSum` 的路径条数。路径方向只能向下（从祖先到后代），不要求起点是根或终点是叶子。\n\n**输入：** 根节点 `root` 与 `targetSum`。\n**输出：** 满足条件的路径数量。",
    49: "给定二叉树与其中两个节点，返回这两个节点的最近公共祖先（深度最深的、同时是两个节点祖先的节点）。\n\n**输入：** 根节点 `root` 与两个节点 `p`、`q`。\n**输出：** 最近公共祖先节点。\n\n**示例：** `p=5, q=1`（树 `[3,5,1,6,2,0,8,null,null,7,4]`），LCA 为 `3`。",
    50: "给定二叉树，求其最大路径和。路径从任意节点出发、到任意节点结束，沿途节点值之和最大。\n\n**输入：** 根节点 `root`。\n**输出：** 最大路径和。\n\n**示例：** `[1,2,3]` 最大路径和为 `6`（路径 `2-1-3`）。",
    51: "给定由 `'1'`（陆地）和 `'0'`（水）组成的二维网格，求岛屿数量。岛屿由相邻（上下左右）的陆地组成，网格边界视为水。\n\n**输入：** 字符二维数组 `grid`。\n**输出：** 岛屿数量。",
    52: "给定一个二维网格，`0` 为空单元格、`1` 为新鲜橘子、`2` 为腐烂橘子。每分钟腐烂橘子会感染上下左右相邻的新鲜橘子，求所有新鲜橘子腐烂所需的最少分钟数，无法全部腐烂返回 `-1`。\n\n**输入：** 整数二维数组 `grid`。\n**输出：** 最少分钟数或 `-1`。",
    53: "给定课程总数 `numCourses` 与先修关系 `prerequisites`（`[a, b]` 表示学 `a` 前须先学 `b`），判断能否完成所有课程（是否存在拓扑排序）。\n\n**输入：** `numCourses` 与先修关系数组。\n**输出：** 能完成返回 `true`，否则 `false`。\n\n**示例：** `numCourses=2, prerequisites=[[1,0]]` 可完成。",
    54: "实现前缀树（Trie）数据结构，支持插入字符串、查询字符串是否存在、查询是否存在以某前缀开头的字符串。\n\n**输入：** 一系列 `insert`、`search`、`startsWith` 操作。\n**输出：** `search` 与 `startsWith` 返回布尔值。",
    55: "给定一个不含重复数字的数组，返回其所有可能的全排列。\n\n**输入：** 整数数组 `nums`。\n**输出：** 所有全排列组成的列表。\n\n**示例：** `[1,2,3]` 的全排列为 6 种。",
    56: "给定一个整数数组（元素互不相同），返回其所有子集（幂集），不能包含重复子集。\n\n**输入：** 整数数组 `nums`。\n**输出：** 所有子集组成的列表。\n\n**示例：** `[1,2,3]` 有 8 个子集。",
    57: "给定一个仅包含数字 `2-9` 的字符串，返回它能表示的所有字母组合（按九宫格键盘字母映射）。\n\n**输入：** 数字字符串 `digits`。\n**输出：** 所有字母组合列表。\n\n**示例：** `\"23\"` 的组合为 `[\"ad\",\"ae\",\"af\",\"bd\",\"be\",\"bf\",\"cd\",\"ce\",\"cf\"]`。",
    58: "给定无重复元素的候选数组 `candidates` 与目标值 `target`，找出所有和为 `target` 的组合。同一数字可无限次选取。\n\n**输入：** `candidates` 与 `target`。\n**输出：** 所有不重复的组合列表。\n\n**示例：** `candidates=[2,3,6,7], target=7`，结果为 `[[2,2,3],[7]]`。",
    59: "给定数字 `n`，生成所有由 `n` 对括号组成的、且括号匹配有效的字符串组合。\n\n**输入：** 整数 `n`。\n**输出：** 所有有效括号组合。\n\n**示例：** `n=3` 共有 5 种组合，如 `\"((()))\"`、`\"(()())\"` 等。",
    60: "给定 `m x n` 字符网格与字符串 `word`，判断 `word` 是否存在于网格中（字母相邻且同一单元格不可重复使用）。\n\n**输入：** 字符网格 `board` 与 `word`。\n**输出：** 存在返回 `true`，否则 `false`。",
    61: "给定字符串 `s`，将其分割成若干子串，使每个子串都是回文串，返回所有可能的分割方案。\n\n**输入：** 字符串 `s`。\n**输出：** 所有分割方案列表。\n\n**示例：** `\"aab\"` 可分割为 `[[\"a\",\"a\",\"b\"],[\"aa\",\"b\"]]`。",
    62: "在 `n x n` 棋盘上放置 `n` 个皇后，使任意两个皇后不同行、不同列、不在同一斜线上，返回所有合法摆放方案。\n\n**输入：** 整数 `n`。\n**输出：** 所有方案（每行一个字符串，`Q` 表示皇后、`.` 表示空位）。",
    63: "给定排序数组与目标值，返回目标值的插入位置索引（若存在则返回其下标，否则返回应插入的下标）。\n\n**输入：** 有序数组 `nums` 与 `target`。\n**输出：** 插入位置索引。\n\n**示例：** `[1,3,5,6], target=5` 返回 `2`；`target=2` 返回 `1`。",
    64: "给定 `m x n` 矩阵，每行升序、且每行首元素大于上一行末元素，判断目标值是否在矩阵中。\n\n**输入：** 矩阵 `matrix` 与 `target`。\n**输出：** 存在返回 `true`，否则 `false`。",
    65: "给定非递减数组与目标值，返回目标值在数组中的起始位置与结束位置；不存在返回 `[-1,-1]`。要求 `O(log n)`。\n\n**输入：** 有序数组 `nums` 与 `target`。\n**输出：** 起始与结束下标。\n\n**示例：** `[5,7,7,8,8,10], target=8` 返回 `[3,4]`。",
    66: "给定一个在某个下标旋转过的升序数组（元素互不相同），在 `O(log n)` 内搜索目标值，返回其下标，不存在返回 `-1`。\n\n**输入：** 旋转数组 `nums` 与 `target`。\n**输出：** 目标下标或 `-1`。\n\n**示例：** `[4,5,6,7,0,1,2], target=0` 返回 `4`。",
    67: "给定一个在某个下标旋转过的升序数组（元素互不相同），返回其中的最小元素。\n\n**输入：** 旋转数组 `nums`。\n**输出：** 最小元素。\n\n**示例：** `[3,4,5,1,2]` 的最小值为 `1`。",
    68: "给定两个正序（升序）数组，返回它们的中位数。要求时间复杂度 `O(log(m+n))`。\n\n**输入：** 有序数组 `nums1` 与 `nums2`。\n**输出：** 合并后序列的中位数。\n\n**示例：** `[1,3]` 与 `[2]` 的中位数为 `2.0`。",
    70: "设计一个支持 `push`、`pop`、`top` 与在常数时间内获取最小元素的栈。\n\n**输入：** 一系列栈操作。\n**输出：** `getMin()` 返回栈内最小元素。",
    71: "给定一个编码字符串（如 `\"3[a2[c]]\"`），按规则解码：数字表示后面中括号内字符串重复的次数，中括号可嵌套。\n\n**输入：** 字符串 `s`。\n**输出：** 解码后的字符串。\n\n**示例：** `\"3[a2[c]]\"` 解码为 `\"accaccacc\"`。",
    72: "给定一个气温数组，返回一个数组，其中每个位置表示要等待多少天才能遇到更高气温；若之后没有更高气温则为 `0`。\n\n**输入：** 整数数组 `temperatures`。\n**输出：** 等待天数数组。\n\n**示例：** `[73,74,75,71,69,72,76,73]` 对应 `[1,1,4,2,1,1,0,0]`。",
    73: "给定柱状图各柱子的高度数组，求其中能勾勒出的最大矩形面积。\n\n**输入：** 高度数组 `heights`。\n**输出：** 最大矩形面积。\n\n**示例：** `[2,1,5,6,2,3]` 的最大矩形面积为 `10`。",
    74: "给定数组与整数 `k`，返回数组中第 `k` 个最大的元素（第 `k` 大的值，而非第 `k` 个不同值）。\n\n**输入：** 数组 `nums` 与 `k`。\n**输出：** 第 `k` 大的元素。\n\n**示例：** `[3,2,1,5,6,4], k=2` 返回 `5`。",
    75: "给定数组与整数 `k`，返回出现频率最高的前 `k` 个元素。\n\n**输入：** 数组 `nums` 与 `k`。\n**输出：** 前 `k` 个高频元素。\n\n**示例：** `[1,1,1,2,2,3], k=2` 返回 `[1,2]`。",
    76: "实现一个数据结构，支持动态添加整数并返回当前所有数的中位数。\n\n**输入：** 一系列 `addNum` 与 `findMedian` 操作。\n**输出：** `findMedian` 返回当前中位数。",
    77: "给定股票每日价格数组，求只进行一次买卖（先买后卖）能获得的最大利润；无法获利返回 `0`。\n\n**输入：** 价格数组 `prices`。\n**输出：** 最大利润。\n\n**示例：** `[7,1,5,3,6,4]` 最大利润为 `5`。",
    78: "给定非负整数数组，每个元素表示从当前位置最多可跳的步数，判断能否到达最后一个下标。\n\n**输入：** 数组 `nums`。\n**输出：** 能否到达返回 `true`/`false`。\n\n**示例：** `[2,3,1,1,4]` 可到达；`[3,2,1,0,4]` 不可到达。",
    79: "给定非负整数数组（保证一定能到达末尾），求到达最后一个下标所需的最少跳跃次数。\n\n**输入：** 数组 `nums`。\n**输出：** 最少跳跃次数。\n\n**示例：** `[2,3,1,1,4]` 最少为 `2` 次。",
    80: "给定字符串，将其划分为尽可能多的片段，使每个字母最多出现在一个片段中，返回每个片段的长度。\n\n**输入：** 字符串 `s`。\n**输出：** 各片段长度列表。\n\n**示例：** `\"ababcbacadefegdehijhklij\"` 划分为 `[9,7,8]`。",
    81: "假设你正在爬楼梯，每次可以爬 1 或 2 级台阶，求爬到第 `n` 级有多少种不同方法。\n\n**输入：** 整数 `n`。\n**输出：** 方法总数。\n\n**示例：** `n=3` 有 3 种方法（`1+1+1`、`1+2`、`2+1`）。",
    82: "给定整数 `numRows`，生成杨辉三角的前 `numRows` 行。\n\n**输入：** `numRows`。\n**输出：** 杨辉三角的二维列表。\n\n**示例：** `numRows=5` 输出前 5 行。",
    83: "给定非负整数数组表示每户金额，你不能连续偷相邻两户，求能偷到的最大金额。\n\n**输入：** 金额数组 `nums`。\n**输出：** 最大金额。\n\n**示例：** `[1,2,3,1]` 最大为 `4`；`[2,7,9,3,1]` 最大为 `12`。",
    84: "给定整数 `n`，求组成和为 `n` 的完全平方数（如 `1,4,9,16...`）的最少个数。\n\n**输入：** 整数 `n`。\n**输出：** 最少完全平方数个数。\n\n**示例：** `n=12` 为 `4+4+4`，返回 `3`。",
    85: "给定不同面额硬币数组与金额 `amount`，求凑出该金额所需的最少硬币数；无法凑出返回 `-1`。\n\n**输入：** `coins` 与 `amount`。\n**输出：** 最少硬币数或 `-1`。\n\n**示例：** `coins=[1,2,5], amount=11` 返回 `3`。",
    86: "给定字符串 `s` 与单词字典 `wordDict`，判断 `s` 能否由字典中的单词拼接而成（单词可重复使用）。\n\n**输入：** `s` 与 `wordDict`。\n**输出：** 能拼接返回 `true`，否则 `false`。\n\n**示例：** `s=\"leetcode\", wordDict=[\"leet\",\"code\"]` 返回 `true`。",
    87: "给定整数数组，返回其中最长严格递增子序列的长度（子序列不要求连续）。\n\n**输入：** 数组 `nums`。\n**输出：** 最长递增子序列长度。\n\n**示例：** `[10,9,2,5,3,7,101,18]` 返回 `4`。",
    88: "给定整数数组（含负数），返回乘积最大的连续子数组的乘积。\n\n**输入：** 数组 `nums`。\n**输出：** 最大乘积。\n\n**示例：** `[2,3,-2,4]` 返回 `6`；`[-2,0,-1]` 返回 `0`。",
    89: "给定只含正整数的数组，判断能否将其分割成两个和相等的子集。\n\n**输入：** 数组 `nums`。\n**输出：** 能分割返回 `true`，否则 `false`。\n\n**示例：** `[1,5,11,5]` 可分割为 `[1,5,5]` 与 `[11]`，返回 `true`。",
    90: "给定只含 `(` 和 `)` 的字符串，返回最长的有效（正确匹配）括号子串的长度。\n\n**输入：** 字符串 `s`。\n**输出：** 最长有效括号子串长度。\n\n**示例：** `\"(()\"` 返回 `2`；`\")()())\"` 返回 `4`。",
    91: "机器人从 `m x n` 网格左上角出发，每次只能向右或向下移动一步，求到达右下角的不同路径数。\n\n**输入：** `m` 与 `n`。\n**输出：** 不同路径总数。\n\n**示例：** `m=3, n=7` 返回 `28`。",
    92: "给定 `m x n` 非负整数网格，求从左上角到右下角路径上数字之和的最小值（只能向右或向下移动）。\n\n**输入：** 网格 `grid`。\n**输出：** 最小路径和。\n\n**示例：** `[[1,3,1],[1,5,1],[4,2,1]]` 返回 `7`。",
    93: "给定字符串 `s`，返回其中最长的回文子串。\n\n**输入：** 字符串 `s`。\n**输出：** 最长回文子串。\n\n**示例：** `\"babad\"` 返回 `\"bab\"` 或 `\"aba\"`；`\"cbbd\"` 返回 `\"bb\"`。",
    94: "给定两个字符串，返回它们的最长公共子序列的长度（子序列不要求连续）。\n\n**输入：** 字符串 `text1` 与 `text2`。\n**输出：** 最长公共子序列长度。\n\n**示例：** `\"abcde\"` 与 `\"ace\"` 返回 `3`。",
    95: "给定两个单词，返回将 `word1` 转换为 `word2` 所需的最少操作数（操作包括插入、删除、替换一个字符）。\n\n**输入：** `word1` 与 `word2`。\n**输出：** 最少操作数。\n\n**示例：** `\"horse\"` 转 `\"ros\"` 为 `3` 步。",
    96: "给定非空整数数组，除一个元素外其余元素均出现两次，找出那个只出现一次的元素，要求线性时间与常数空间。\n\n**输入：** 数组 `nums`。\n**输出：** 只出现一次的元素。\n\n**示例：** `[2,2,1]` 返回 `1`。",
    97: "给定大小为 `n` 的数组，返回其中出现次数超过 `n/2` 的多数元素（题目保证一定存在）。\n\n**输入：** 数组 `nums`。\n**输出：** 多数元素。\n\n**示例：** `[2,2,1,1,1,2,2]` 返回 `2`。",
    98: "给定只含 `0`、`1`、`2` 的数组，将其原地排序（相同的数相邻），要求一趟扫描与常数空间。\n\n**输入：** 数组 `nums`。\n**输出：** 原地排序后的数组。\n\n**示例：** `[2,0,2,1,1,0]` 排序为 `[0,0,1,1,2,2]`。",
    99: "给定一个整数数组，将其原地重排为字典序的下一个更大的排列；若不存在（已为最大排列），则重排为最小的升序排列。\n\n**输入：** 数组 `nums`。\n**输出：** 原地修改后的数组。\n\n**示例：** `[1,2,3]` 下一个排列为 `[1,3,2]`；`[3,2,1]` 重排为 `[1,2,3]`。",
    100: "给定含 `n+1` 个整数的数组，数字都在 `[1,n]` 范围内且只有一个数重复（可重复多次），找出这个重复数，要求不修改数组且只用常数空间。\n\n**输入：** 数组 `nums`。\n**输出：** 重复的那个数。\n\n**示例：** `[1,3,4,2,2]` 返回 `2`。",
}


def read_batch_article(seq):
    """读取已完成博客的正文与发布信息，返回 (title, summary, body)。"""
    batch_dir, stem = BATCH_FILES[seq]
    article_path = os.path.join(ALGO_DIR, batch_dir, stem + ".md")
    meta_path = os.path.join(ALGO_DIR, batch_dir, stem + "-发布信息.md")
    with open(article_path, "r", encoding="utf-8") as f:
        body = f.read().strip()
    title, summary = "", ""
    if os.path.exists(meta_path):
        with open(meta_path, "r", encoding="utf-8") as f:
            meta = f.read()
        m_title = re.search(r"\*\*标题[：:]\*\*\s*(.+)", meta)
        m_summary = re.search(r"\*\*摘要[：:]\*\*\s*(.+)", meta)
        title = m_title.group(1).strip() if m_title else ""
        summary = m_summary.group(1).strip() if m_summary else ""
    if not title:
        title = f"LeetCode {PROBLEMS[seq-1]['lc']}｜{PROBLEMS[seq-1]['name']}"
    return title, summary, body


def template_body(p):
    """生成占位模板正文。"""
    return (
        "## 一、题目描述\n\n"
        f"**题目：** {p['name']}（{p['en']}）\n\n"
        f"**题目来源：** [LeetCode {p['lc']}. {p['name']}](https://leetcode.cn/problems/{p['slug']}/)\n"
        f"**题目难度：** {p['level']}\n"
        f"**所属专题：** {p['cat']}\n\n"
        f"{TEMPLATE_STATEMENTS[p['seq']]}\n\n"
        "## 二、题解\n\n"
        "> 本文为占位模板，完整题解（解题思路、多语言实现与复杂度分析）将随后续批次逐步补充。\n"
    )


def template_summary(p):
    """生成占位模板摘要。"""
    return f"{p['name']}（{p['en']}，{p['level']}）。本文为占位模板，完整题解待补充。"


def index_body(problems):
    """生成置顶索引正文：按专题分组列出全部 100 题，每题同时给出力扣原题与本站题解两个链接。"""
    order = []
    for p in problems:
        if p["cat"] not in order:
            order.append(p["cat"])
    lines = [
        "本索引收录力扣（LeetCode）热题 100 的全部题目，按官方专题分组。",
        "每题给出两个入口：**力扣原题**（LeetCode 官方题目页）与**本站题解**（算法解析博客）。",
        "全部 100 题题解均已完成，点击即可阅读完整解析。\n",
    ]
    for cat in order:
        items = [p for p in problems if p["cat"] == cat]
        lines.append(f"## {cat}\n")
        for p in items:
            seq = p["seq"]
            mark = "✅" if (seq in BATCH_FILES or p["kind"] == "existing") else "🕐"
            lines.append(
                f"{p['seq']}. {p['name']}（LeetCode {p['lc']}，{p['level']}） — "
                f"[力扣原题](https://leetcode.cn/problems/{p['slug']}/) · "
                f"[本站题解](/blog/posts/leetcode-{p['lc']}) {mark}"
            )
        lines.append("")
    return "\n".join(lines).rstrip() + "\n"


def main():
    index_title = "LeetCode 热题 100｜题解索引（附全部 100 题跳转）"
    index_summary = (
        "力扣热题 100 完整题解索引：按哈希、双指针、滑动窗口、子串、普通数组、矩阵、"
        "链表、二叉树、图论、回溯、二分查找、栈、堆、贪心、动态规划等专题收录全部 100 题，"
        "点击直达本站对应题解。"
    )

    # 校验 100 题清单的 lc 是否唯一
    lc_ids = [p["lc"] for p in PROBLEMS]
    assert len(lc_ids) == len(set(lc_ids)), "LeetCode 题号存在重复！"
    assert len(PROBLEMS) == 100, f"题目数量应为 100，实际 {len(PROBLEMS)}"

    index_md = index_body(PROBLEMS)

    post_values = []
    topic_inserts = []   # 新文章的关系（索引 + 已完成 + 占位）
    topic_existing = []  # 已存在文章的关系（有效的括号 leetcode-20），用 JOIN 方式归位

    # 1) 索引文章（置顶）
    post_values.append(
        "    ('leetcode-hot-100', %s, %s, %s, 'PUBLISHED', %s, 1, %d, %d)"
        % (esc(index_title), esc(index_summary), esc(index_md),
           esc(PUBLISHED_AT), ACCOUNT_ID, ACCOUNT_ID)
    )
    topic_inserts.append("    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='leetcode-hot-100'), 1)")

    # 2) 100 道题
    for p in PROBLEMS:
        seq = p["seq"]
        slug = f"leetcode-{p['lc']}"
        if p["kind"] == "existing":
            # 数据库中已存在完整博客（有效的括号 leetcode-20），不新建，
            # 仅把它在力扣专题里的顺序归位到 seq+1。
            # 用 JOIN 方式：若该文章不存在则自然跳过，不会产生 NULL 脏关系。
            topic_existing.append(
                "INSERT INTO sr_blog_topic_post (topic_id, post_id, sort_order)\n"
                "SELECT t.id, p.id, %d\n"
                "FROM sr_blog_topic t\n"
                "JOIN sr_blog_post p ON p.slug = '%s'\n"
                "WHERE t.slug = 'leetcode'\n"
                "ON DUPLICATE KEY UPDATE sort_order = %d;" % (seq + 1, slug, seq + 1)
            )
            continue
        if seq in BATCH_FILES:
            title, summary, body = read_batch_article(seq)
        else:
            title = f"LeetCode {p['lc']}｜{p['name']}"
            summary = template_summary(p)
            body = template_body(p)
        post_values.append(
            "    ('%s', %s, %s, %s, 'PUBLISHED', %s, 0, %d, %d)"
            % (slug, esc(title), esc(summary), esc(body),
               esc(PUBLISHED_AT), ACCOUNT_ID, ACCOUNT_ID)
        )
        topic_inserts.append(
            "    ((SELECT id FROM sr_blog_topic WHERE slug='leetcode'), (SELECT id FROM sr_blog_post WHERE slug='%s'), %d)"
            % (slug, seq + 1)
        )

    sql = []
    sql.append("-- V2_050: LeetCode Hot 100 种子数据。")
    sql.append("-- 100 篇题解（27 篇完整 + 72 篇占位 + 1 篇已存在的 LeetCode 20 归并）+ 1 篇置顶索引。")
    sql.append("-- 文章统一归入「力扣」专题（slug=leetcode），索引置顶，题目按博客序号 2..101 排序。")
    sql.append("-- 幂等：slug 唯一键 + INSERT IGNORE，重复执行不会产生重复文章。")
    sql.append("")
    sql.append("-- 先把旧的 LeetCode 11（早期版本，slug=133785879948）从力扣专题移出，")
    sql.append("-- 由本批次的 leetcode-11 作为第 5 题正式版本。")
    sql.append("DELETE FROM sr_blog_topic_post")
    sql.append("WHERE topic_id = (SELECT id FROM sr_blog_topic WHERE slug = 'leetcode')")
    sql.append("  AND post_id = (SELECT id FROM sr_blog_post WHERE slug = '133785879948');")
    sql.append("")
    sql.append("-- 插入全部新文章（slug 唯一，重复执行自动跳过）")
    sql.append("INSERT IGNORE INTO sr_blog_post")
    sql.append("    (slug, title, summary, body_markdown, status, published_at, pinned, created_by_account_id, updated_by_account_id)")
    sql.append("VALUES")
    sql.append(",\n".join(post_values) + ";")
    sql.append("")
    sql.append("-- 建立专题关系并设置顺序（索引=1，题目=seq+1）")
    sql.append("INSERT IGNORE INTO sr_blog_topic_post (topic_id, post_id, sort_order)")
    sql.append("VALUES")
    sql.append(",\n".join(topic_inserts) + ";")
    sql.append("")
    # 已存在文章单独归位（有效的括号 leetcode-20）
    for stmt in topic_existing:
        sql.append(stmt)
        sql.append("")

    # 刷新置顶索引文章（幂等：无论索引是否已存在，都更新为最新版标题、摘要与正文，
    # 保证双链接索引在重复执行或历史已入库时仍被修正）
    sql.append("-- 刷新置顶索引文章（幂等，保证双链接索引始终为最新版）")
    sql.append("UPDATE sr_blog_post")
    sql.append("SET title = %s," % esc(index_title))
    sql.append("    summary = %s," % esc(index_summary))
    sql.append("    body_markdown = %s," % esc(index_md))
    sql.append("    pinned = 1,")
    sql.append("    updated_at = NOW()")
    sql.append("WHERE slug = 'leetcode-hot-100';")
    sql.append("")


    content = "\n".join(sql)
    with open(OUT_PATH, "w", encoding="utf-8") as f:
        f.write(content)

    print(f"生成完成：{OUT_PATH}")
    print(f"文章数（含索引）：{len(post_values)} 篇 INSERT")
    print(f"新文章专题关系：{len(topic_inserts)} 条，已存在文章归位：{len(topic_existing)} 条")


if __name__ == "__main__":
    main()
