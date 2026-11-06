-- V2_053: 博客内容对齐（Java 集合框架文章与设计模式专题归属）。
--
-- 以下内容此前只在本地开发库中通过后台编辑器产生，没有进入迁移：
--   1. 「Java 集合框架完全指南」文章（slug=java，2026-10-27 发布，7 个标签）；
--   2. 「设计模式」专题与两篇设计模式文章的归属关系。
-- 静态站已包含该文章与专题归属，本迁移把同一内容补到主应用数据库。
-- 正文配图取自静态站公开资源 /images/content/java-collections-selection-flowchart.webp
-- （正式域名 https://yulanlin.cn），避免引用只在本地存在的媒体资产 ID。
--
-- 幂等：文章按 slug 判断后插入，标签与关系同样使用忽略重复的写法，可安全重跑。
-- 已有同名文章时保留已有内容，不覆盖正文。

-- 1) 插入 Java 集合框架文章
INSERT IGNORE INTO sr_blog_post (
    slug, title, summary, body_markdown, status, published_at, pinned,
    created_by_account_id, updated_by_account_id
) VALUES (
    'java', 'Java 集合框架完全指南：从场景选择到常用方法与决策流程图', 'Java 集合框架是 Java 开发中最常用的基础设施之一。无论是保存用户列表、实现去重、建立用户 ID 与用户对象的映射关系，还是构建任务队列、实现优先级调度，都离不开集合。

本文以 Java 21 为基线，从实际开发需求出发，系统梳理集合框架的接口体系、常见实现类、核心方法、时间复杂度、应用场景及易错点，并通过完整代码示例和集合选择流程图，建立一套可复用的集合选型方法。

**核心目标：看到一个业务需求，能够判断应该使用哪一种集合、为什么使用它、需要掌握哪些方法，以及选择错误可能带来什么问题。**

* 适用对象：Java 初学者、Java 后端开发学习者、准备软件开发面试的学生。
* 技术基线：Java 21。
* 核心内容：`List`、`Set`、`Map`、`Queue`、`Deque`、集合实现类、常用 API、性能分析、并发集合及选型流程图。', '## 二、先建立最重要的认知：集合是用来解决什么问题的？

假设我们正在开发一个用户管理系统。

系统需要完成以下任务：

1. 保存查询到的所有用户，并按照查询结果展示。
2. 对用户标签去重。
3. 根据用户 ID 快速查找用户。
4. 按照任务优先级处理待办事项。
5. 按照任务进入队列的顺序处理任务。
6. 在多个线程之间传递任务。
7. 按照用户年龄或订单金额进行排序。

这些需求虽然都涉及“存储多个数据”，但它们对数据结构的要求并不相同。


| 业务需求                 | 核心问题           | 优先考虑            |
| ------------------------ | ------------------ | ------------------- |
| 保存用户列表             | 保留顺序，允许重复 | `ArrayList`         |
| 标签去重                 | 不允许重复元素     | `HashSet`           |
| 用户 ID 查询用户         | 根据键查找值       | `HashMap`           |
| 按插入顺序保存键值映射   | 保留映射顺序       | `LinkedHashMap`     |
| 按用户 ID 排序           | 按键排序           | `TreeMap`           |
| 按任务进入顺序处理       | 先进先出           | `ArrayDeque`        |
| 模拟浏览器返回、算法回溯 | 后进先出           | `ArrayDeque`        |
| 优先处理高优先级任务     | 按优先级取出       | `PriorityQueue`     |
| 多线程共享用户缓存       | 并发键值访问       | `ConcurrentHashMap` |
| 生产者与消费者协作       | 线程间传递任务     | `BlockingQueue`     |

这张表就是整个知识体系的入口。

**不要先问“我应该使用 HashMap 还是 ArrayList”，而应该先问“我的业务到底需要什么样的数据行为”。**

## 三、Java 集合框架的整体结构

Java 集合框架（Java Collections Framework，JCF）是一套统一的数据结构接口、实现类和操作算法体系。它让程序能够通过接口操作集合，并根据业务需求更换具体实现。官方文档将其划分为集合接口、通用实现、特殊实现、并发实现、包装实现及相关算法等部分。

官方资料：

* [Collections Framework Overview — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/doc-files/coll-overview.html)
* [Outline of the Collections Framework — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/doc-files/coll-reference.html)

### 3.1 集合框架的接口层次

```
Java 集合框架
│
├── Collection<E>：一组元素
│   │
│   ├── List<E>：有序序列，通常允许重复
│   │   ├── ArrayList
│   │   ├── LinkedList
│   │   └── Vector（旧式实现）
│   │
│   ├── Set<E>：不允许重复元素
│   │   ├── HashSet
│   │   ├── LinkedHashSet
│   │   ├── TreeSet
│   │   └── EnumSet
│   │
│   └── Queue<E>：队列
│       ├── Deque<E>：双端队列
│       │   ├── ArrayDeque
│       │   └── LinkedList
│       │
│       ├── PriorityQueue
│       └── 并发队列实现
│
└── Map<K, V>：键值映射
    ├── HashMap
    ├── LinkedHashMap
    ├── TreeMap
    ├── EnumMap
    └── ConcurrentHashMap
```

注意：上面是帮助理解的简化结构，并不是完整的接口继承图。例如，`LinkedList` 同时实现 `List` 和 `Deque`；`PriorityQueue` 实现 `Queue`，但不实现 `Deque`。

Java 21 还引入了 `SequencedCollection`、`SequencedSet` 和 `SequencedMap` 等接口，用于统一具有明确遇见顺序的集合操作。它们属于进一步学习的内容，不影响我们先掌握 `List`、`Set`、`Map` 和 `Queue` 的核心选型方法。

### 3.2 Collection 与 Map 有什么区别？

这是必须掌握的基础。

`Collection` 主要表示一组独立的元素。

```
List<String> names = new ArrayList<>();
names.add("张三");
names.add("李四");
names.add("王五");
```

`Map` 则表示键与值之间的映射关系。

```
Map<Long, String> users = new HashMap<>();

users.put(1001L, "张三");
users.put(1002L, "李四");

System.out.println(users.get(1001L)); // 张三
```

两者的核心差异：


| 比较项               | Collection                        | Map                               |
| -------------------- | --------------------------------- | --------------------------------- |
| 存储模型             | 一组元素                          | 键值映射                          |
| 典型接口             | `List`、`Set`、`Queue`            | `Map`                             |
| 核心操作             | 添加、删除、遍历元素              | 添加、查询、更新、删除映射        |
| 典型方法             | `add()`、`remove()`、`contains()` | `put()`、`get()`、`containsKey()` |
| 能否直接通过键查找值 | 不提供统一的键值映射语义          | 可以                              |

`Map` 不继承 `Collection`，但它提供了 `keySet()`、`values()` 和 `entrySet()` 等集合视图。

## 四、集合选型的第一原则：先选择接口，再选择实现类

假设业务需求是保存一批用户。

不建议一开始就把整个程序绑定到某个具体实现类：

```
ArrayList<User> users = new ArrayList<>();
```

更推荐：

```
List<User> users = new ArrayList<>();
```

为什么？

因为业务真正需要的是一个 `List`，至于底层使用 `ArrayList` 还是其他实现，应该由具体需求决定。

如果未来发现需要更换实现类，就可以在不改变大量业务代码的情况下进行调整。

同样：

```
Set<String> tags = new HashSet<>();

Map<Long, User> userMap = new HashMap<>();

Queue<Task> tasks = new ArrayDeque<>();
```

这是一种重要的工程设计习惯：**面向接口编程，面向业务需求选择实现。**

当然，如果代码确实需要调用某个实现类特有的方法，也可以在合适的位置使用具体类型。

## 五、List：需要保存顺序、允许重复时使用

### 5.1 List 的核心特征

`List` 表示有序序列，允许重复元素，并提供基于索引的位置访问。

例如：

```
List<String> names = new ArrayList<>();

names.add("张三");
names.add("李四");
names.add("张三");

System.out.println(names);
```

输出：

```
[张三, 李四, 张三]
```

两个“张三”都被保留了。

适用场景：

* 用户查询结果列表。
* 商品列表。
* 订单明细。
* 文章目录。
* 按指定顺序展示的数据。
* 需要根据索引访问的序列。

### 5.2 ArrayList：绝大多数普通列表的默认选择

`ArrayList` 基于可动态扩容的数组实现。

它的主要优势是：

* 根据索引读取元素通常为 O(1)。
* 末尾添加元素的摊还时间复杂度为 O(1)。
* 遍历效率通常较好。
* 不需要为每个元素单独维护链表节点。

官方 API 对 `ArrayList` 的复杂度说明可参阅：[ArrayList — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/ArrayList.html)。

#### 常用方法


| 方法                | 作用               | 示例                       |
| ------------------- | ------------------ | -------------------------- |
| `add(e)`            | 末尾添加元素       | `list.add("Java")`         |
| `add(index, e)`     | 指定位置插入       | `list.add(0, "Java")`      |
| `get(index)`        | 获取元素           | `list.get(0)`              |
| `set(index, e)`     | 替换指定位置元素   | `list.set(0, "Python")`    |
| `remove(index)`     | 按索引删除         | `list.remove(0)`           |
| `remove(Object)`    | 按对象删除         | `list.remove("Java")`      |
| `contains(e)`       | 判断是否包含       | `list.contains("Java")`    |
| `indexOf(e)`        | 查找首次出现的位置 | `list.indexOf("Java")`     |
| `lastIndexOf(e)`    | 查找最后出现的位置 | `list.lastIndexOf("Java")` |
| `subList(from, to)` | 获取范围视图       | `list.subList(0, 2)`       |
| `sort(comparator)`  | 按指定规则排序     | `list.sort(comparator)`    |

注意：`subList()` 返回的是原列表的视图，不是独立的列表副本。对视图进行修改可能影响原列表，反过来也可能影响视图的有效性。

#### 实际案例：管理用户列表

```
import java.util.ArrayList;
import java.util.List;

public class UserListDemo {

    public static void main(String[] args) {
        List<String> users = new ArrayList<>();

        // 添加
        users.add("张三");
        users.add("李四");
        users.add("王五");

        // 查询
        System.out.println(users.get(0));

        // 更新
        users.set(0, "张三丰");

        // 删除
        users.remove("李四");

        // 遍历
        for (String user : users) {
            System.out.println(user);
        }
    }
}
```

这个案例涵盖了最基础的增删改查。

#### ArrayList 的性能边界


| 操作                | 典型复杂度 |
| ------------------- | ---------- |
| `get(index)`        | O(1)       |
| `set(index, value)` | O(1)       |
| 末尾`add(value)`    | 摊还 O(1)  |
| 在中间插入元素      | O(n)       |
| 删除中间元素        | O(n)       |
| `contains(value)`   | O(n)       |

为什么中间插入和删除是 O(n)？

因为数组中的后续元素通常需要移动，以保持索引连续。

### 5.3 LinkedList：不要误以为它一定比 ArrayList 快

`LinkedList` 基于双向链表实现，同时实现 `List`、`Deque` 和 `Queue` 等接口。

它适用于：

* 需要双端队列操作的场景。
* 已经定位到链表节点或迭代器位置，需要频繁插入、删除元素的特殊场景。

但它不适合作为所有列表的默认选择。


| 操作                   | ArrayList        | LinkedList           |
| ---------------------- | ---------------- | -------------------- |
| 按索引读取             | O(1)             | O(n)                 |
| 末尾添加               | 摊还 O(1)        | O(1)                 |
| 首部插入               | O(n)             | O(1)                 |
| 已定位位置的插入、删除 | 通常需要移动元素 | 调整节点链接即可     |
| 按索引查找后删除       | O(n)             | O(n)                 |
| 内存开销               | 通常较低         | 需要维护额外节点引用 |

最重要的细节：

**LinkedList 在已定位位置进行插入、删除的操作可以很快，但如果还需要先通过索引寻找该位置，寻找过程仍然是 O(n)。**

所以，不要只因为需求中出现“频繁插入和删除”，就直接选择 `LinkedList`。

### 5.4 List 的实际选择规则

* 普通列表：优先考虑 `ArrayList`。
* 频繁按索引读取：选择 `ArrayList`。
* 频繁在已定位的链表位置修改：可以评估 `LinkedList`。
* 需要队列或栈操作：优先考虑 `ArrayDeque`，不必为了这些操作专门使用 `LinkedList`。

## 六、Set：需要去重时使用

### 6.1 Set 的核心特征

`Set` 不允许重复元素。

```
Set<String> tags = new HashSet<>();

tags.add("Java");
tags.add("数据库");
tags.add("Java");

System.out.println(tags.size()); // 2
```

第二次添加 `"Java"` 不会增加一个重复元素。

常见场景：

* 用户标签去重。
* 已访问节点集合。
* 统计唯一用户。
* 判断某个元素是否已经处理过。
* 保存不能重复的业务标识。

### 6.2 HashSet：最常见的去重集合

`HashSet` 基于哈希表实现，底层使用 `HashMap` 管理元素。

它的基本操作 `add()`、`remove()`、`contains()` 在哈希分布良好的情况下通常具有 O(1) 的时间复杂度。

官方文档：[HashSet — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/HashSet.html)。

常用方法：


| 方法           | 作用                         |
| -------------- | ---------------------------- |
| `add(e)`       | 添加元素；重复元素不会新增   |
| `remove(e)`    | 删除元素                     |
| `contains(e)`  | 判断是否存在                 |
| `size()`       | 获取元素数量                 |
| `isEmpty()`    | 判断是否为空                 |
| `clear()`      | 清空集合                     |
| `addAll(c)`    | 添加另一个集合中的元素       |
| `removeAll(c)` | 删除与另一个集合共有的元素   |
| `retainAll(c)` | 只保留与另一个集合共有的元素 |

注意：`HashSet` 不保证遍历顺序。

### 6.3 LinkedHashSet：去重并保留插入顺序

如果既需要去重，又需要保留元素首次插入时的遍历顺序，可以使用：

```
Set<String> tags = new LinkedHashSet<>();

tags.add("Java");
tags.add("数据库");
tags.add("Java");
tags.add("操作系统");

System.out.println(tags);
```

输出：

```
[Java, 数据库, 操作系统]
```

适合：

* 去重后的标签列表。
* 需要保持用户输入顺序的唯一值集合。
* 去重后仍需按原始插入顺序展示的数据。

### 6.4 TreeSet：去重并自动排序

```
Set<Integer> scores = new TreeSet<>();

scores.add(80);
scores.add(60);
scores.add(90);
scores.add(80);

System.out.println(scores);
```

输出：

```
[60, 80, 90]
```

`TreeSet` 通过排序规则维护元素顺序，基本操作通常为 O(log n)。

适合：

* 唯一分数集合。
* 排序后的编号集合。
* 需要查询某个元素的前驱、后继或范围的场景。

它还提供 `first()`、`last()`、`lower()`、`floor()`、`ceiling()`、`higher()` 等导航方法。

注意：`TreeSet` 的元素排序规则应与 `equals()` 保持一致，否则集合的去重行为可能与你对对象相等性的预期不一致。

### 6.5 三种 Set 怎么选？


| 需求                           | 推荐实现                       |
| ------------------------------ | ------------------------------ |
| 只需要去重，不关心顺序         | `HashSet`                      |
| 去重，并保留插入顺序           | `LinkedHashSet`                |
| 去重，并自动排序               | `TreeSet`                      |
| 集合元素全部属于同一个枚举类型 | `EnumSet`                      |
| 多线程共享并发修改             | 根据需求选择并发集合或适当同步 |

## 七、Map：需要通过键查找值时使用

### 7.1 Map 的核心思想

假设系统需要根据用户 ID 查找用户。

如果只有一个 `List<User>`，查找指定用户通常需要遍历列表。

```
for (User user : users) {
    if (user.getId().equals(targetId)) {
        // 找到用户
    }
}
```

而如果建立一个 ID 与用户对象之间的映射：

```
Map<Long, User> userMap = new HashMap<>();
```

就可以直接通过键查询：

```
User user = userMap.get(1001L);
```

Map 的核心优势是建立键值映射，避免每次都通过遍历列表完成查找。

### 7.2 HashMap：普通键值映射的默认选择

`HashMap` 适用于：

* 用户 ID → 用户对象。
* 商品编号 → 商品信息。
* 配置项名称 → 配置值。
* 单词 → 出现次数。
* 部门名称 → 员工列表。

常用方法：


| 方法                            | 作用                         |
| ------------------------------- | ---------------------------- |
| `put(k, v)`                     | 新增或更新映射               |
| `get(k)`                        | 获取对应值                   |
| `getOrDefault(k, defaultValue)` | 获取值，不存在时返回默认值   |
| `containsKey(k)`                | 判断键是否存在               |
| `containsValue(v)`              | 判断是否存在对应值           |
| `putIfAbsent(k, v)`             | 键没有有效映射时尝试添加     |
| `remove(k)`                     | 删除映射                     |
| `replace(k, v)`                 | 替换已有映射                 |
| `computeIfAbsent(k, f)`         | 键没有对应的非空值时计算新值 |
| `computeIfPresent(k, f)`        | 键存在且对应值非空时重新计算 |
| `merge(k, v, f)`                | 合并已有值与新值             |
| `keySet()`                      | 获取键集合视图               |
| `values()`                      | 获取值集合视图               |
| `entrySet()`                    | 获取键值条目集合视图         |

官方文档：[HashMap — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/HashMap.html)。

在哈希分布良好的情况下，`get()`、`put()` 等基本操作通常为 O(1)。但这属于典型性能特征，不代表所有输入、所有情况下都严格为 O(1)。

### 7.3 HashMap 的遍历方式

如果同时需要键和值，优先使用 `entrySet()`：

```
Map<Long, String> users = new HashMap<>();

users.put(1001L, "张三");
users.put(1002L, "李四");

for (Map.Entry<Long, String> entry : users.entrySet()) {
    System.out.println(entry.getKey());
    System.out.println(entry.getValue());
}
```

如果只需要键：

```
for (Long id : users.keySet()) {
    System.out.println(id);
}
```

如果只需要值：

```
for (String name : users.values()) {
    System.out.println(name);
}
```

不要为了同时获得键和值而先遍历 `keySet()`，再对每个键重复调用 `get()`。使用 `entrySet()` 更直接。

### 7.4 computeIfAbsent：开发中非常实用的方法

假设需要按部门整理员工：

```
Map<String, List<String>> employees = new HashMap<>();

employees.computeIfAbsent("研发部", key -> new ArrayList<>())
         .add("张三");

employees.computeIfAbsent("研发部", key -> new ArrayList<>())
         .add("李四");

employees.computeIfAbsent("产品部", key -> new ArrayList<>())
         .add("王五");

System.out.println(employees);
```

逻辑可以理解为：

1. 检查 `"研发部"` 是否有对应的列表。
2. 如果没有，则创建一个新列表并关联到该键。
3. 获取列表并添加员工。
4. 下次访问同一个部门时，直接使用已有列表。

它非常适合分组、缓存初始化和集合聚合等场景。

### 7.5 LinkedHashMap：需要稳定遍历顺序

`LinkedHashMap` 同时维护哈希映射与顺序关系。

适合：

* 希望按插入顺序遍历的配置映射。
* 需要稳定展示顺序的键值数据。
* 实现特定的缓存策略。

它还可以配置为按访问顺序维护条目，并结合 `removeEldestEntry()` 等机制构建简单的 LRU 缓存。

注意：`LinkedHashMap` 的访问顺序模式需要显式配置，不能把所有 `LinkedHashMap` 都理解成访问顺序排列。

### 7.6 TreeMap：需要按键排序时使用

```
Map<Integer, String> ranking = new TreeMap<>();

ranking.put(3, "王五");
ranking.put(1, "张三");
ranking.put(2, "李四");

System.out.println(ranking);
```

输出：

```
{1=张三, 2=李四, 3=王五}
```

`TreeMap` 基于红黑树实现，`get()`、`put()`、`remove()` 等基本操作具有 O(log n) 的时间复杂度保证。

官方文档：[TreeMap — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/TreeMap.html)。

适合：

* 按时间戳排序的映射。
* 按编号排序的映射。
* 范围查询。
* 需要查找最近的前驱或后继键。

如果只是普通的键值查找，且不要求排序，一般不必为了排序功能选择 `TreeMap`。

## 八、Queue、Deque 与 PriorityQueue：处理任务和调度

这部分需要结合数据结构知识理解。

### 8.1 Queue：先进先出

Queue 是队列接口。

先进先出（FIFO，First In First Out）的含义是：

```
入队：A → B → C

出队：A → B → C
```

适合：

* 待处理任务。
* 消息缓冲。
* 广度优先搜索（BFS）。
* 订单处理流程。
* 按进入顺序执行的任务。

常用方法：


| 方法        | 作用                                   |
| ----------- | -------------------------------------- |
| `offer(e)`  | 尝试入队                               |
| `poll()`    | 取出并删除队首元素，空队列返回`null`   |
| `peek()`    | 查看队首元素，不删除；空队列返回`null` |
| `add(e)`    | 添加元素，无法添加时可能抛异常         |
| `remove()`  | 删除并返回队首元素，空队列时抛异常     |
| `element()` | 查看队首元素，空队列时抛异常           |

为什么同时提供 `offer()` 与 `add()`？

它们在容量受限时的失败处理方式不同。对于可能无法立即接收元素的队列，`offer()` 通常更适合用于判断是否成功入队。

### 8.2 ArrayDeque：普通队列与栈的优先选择

`ArrayDeque` 基于可扩展数组实现双端队列。

普通 FIFO 队列：

```
Deque<String> queue = new ArrayDeque<>();

queue.offerLast("任务 A");
queue.offerLast("任务 B");
queue.offerLast("任务 C");

System.out.println(queue.pollFirst()); // 任务 A
System.out.println(queue.pollFirst()); // 任务 B
```

作为栈使用：

```
Deque<String> stack = new ArrayDeque<>();

stack.push("页面 A");
stack.push("页面 B");
stack.push("页面 C");

System.out.println(stack.pop()); // 页面 C
System.out.println(stack.pop()); // 页面 B
```

作为栈时，后进先出（LIFO，Last In First Out）：

```
入栈：A → B → C

出栈：C → B → A
```

官方 `Deque` 文档明确建议：需要栈行为时，优先使用 `Deque` 的实现，而不是旧式 `Stack` 类。

参考：[Deque — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/Deque.html)。

### 8.3 PriorityQueue：按优先级取出元素

普通队列按照进入顺序处理任务，而优先级队列按照元素的排序规则确定取出顺序。

```
PriorityQueue<Integer> queue = new PriorityQueue<>();

queue.offer(30);
queue.offer(10);
queue.offer(20);

System.out.println(queue.poll()); // 10
System.out.println(queue.poll()); // 20
System.out.println(queue.poll()); // 30
```

默认情况下，`PriorityQueue` 的队首是排序意义上的最小元素。

如果需要优先取出最大值：

```
PriorityQueue<Integer> queue =
        new PriorityQueue<>(Comparator.reverseOrder());
```

常见场景：

* 最小值或最大值优先处理。
* Top K 问题。
* 任务优先级调度。
* Dijkstra 等算法中的待处理节点。
* 定时或事件处理中的优先级管理。

注意：`PriorityQueue` 的迭代器并不保证按照优先级顺序遍历全部元素。如果需要逐个按优先级取出，应使用 `poll()`。

### 8.4 并发任务队列怎么选？


| 场景                       | 推荐类型                                        |
| -------------------------- | ----------------------------------------------- |
| 单线程 FIFO 队列           | `ArrayDeque`                                    |
| 多线程非阻塞 FIFO 队列     | `ConcurrentLinkedQueue`                         |
| 生产者与消费者需要阻塞协作 | `BlockingQueue`实现                             |
| 有界任务缓冲区             | `ArrayBlockingQueue`或有界`LinkedBlockingQueue` |
| 多线程双端队列             | 根据需求考虑并发双端队列实现                    |

对于生产者—消费者模式，`BlockingQueue` 可以在队列为空或达到容量限制时提供阻塞式协作能力。

它与普通的 `Queue` 不同：普通队列并不会自动让生产者和消费者等待对方。

## 九、并发集合：多线程场景不能只考虑数据结构

常见的 `ArrayList`、`HashSet` 和 `HashMap` 都不提供普通意义上的并发修改安全保障。

如果多个线程同时访问同一个集合，并且至少一个线程进行结构性修改，就需要设计合适的并发控制机制。

### 9.1 常用并发集合


| 集合                    | 主要用途             |
| ----------------------- | -------------------- |
| `ConcurrentHashMap`     | 并发键值映射         |
| `ConcurrentLinkedQueue` | 并发非阻塞队列       |
| `CopyOnWriteArrayList`  | 读多写少的共享列表   |
| `CopyOnWriteArraySet`   | 读多写少的共享集合   |
| `BlockingQueue`的实现类 | 生产者—消费者协作   |
| `ConcurrentSkipListMap` | 并发、按键有序的映射 |
| `ConcurrentSkipListSet` | 并发有序集合         |

### 9.2 ConcurrentHashMap

```
Map<String, Integer> counts = new ConcurrentHashMap<>();

counts.put("Java", 1);
counts.merge("Java", 1, Integer::sum);

System.out.println(counts.get("Java")); // 2
```

它适合多个线程共同访问的键值映射。

但需要注意：

* 它不允许 `null` 键和值。
* 单个操作具有并发安全保障，不代表任意多步业务逻辑自动成为原子操作。
* `ConcurrentHashMap` 不等于所有共享状态都安全。

例如，复杂的“先查询、再判断、再更新”逻辑应优先考虑 `putIfAbsent()`、`compute()`、`merge()` 等适合该操作的方法，或者采用其他同步设计。

### 9.3 CopyOnWriteArrayList

这种集合通过复制底层数组来实现修改操作，适合遍历频繁、修改较少的场景，例如事件监听器列表。

它的缺点是修改成本较高，不适合高频写入或超大集合。

### 9.4 并发选型原则

不要因为一个集合可能被多个线程访问，就直接把所有集合替换为并发集合。

先判断：

1. 是否真的存在并发访问？
2. 是否有并发修改？
3. 读多写少还是读写都频繁？
4. 是否需要阻塞协作？
5. 是否需要排序？
6. 是否需要多个操作作为一个整体执行？

根据这些要求再选择 `ConcurrentHashMap`、`CopyOnWriteArrayList`、`BlockingQueue` 或显式同步方案。

## 十、所有常用方法应该怎样系统掌握？

不要孤立背诵每个实现类的方法。更有效的方法是按照接口的功能分类学习。

### 10.1 Collection 通用方法

这些方法适用于大多数 `Collection` 实现：


| 方法                  | 含义                           |
| --------------------- | ------------------------------ |
| `add(e)`              | 添加元素                       |
| `addAll(c)`           | 批量添加                       |
| `remove(e)`           | 删除指定元素                   |
| `removeAll(c)`        | 删除指定集合中的元素           |
| `retainAll(c)`        | 保留共有元素                   |
| `removeIf(predicate)` | 按条件删除                     |
| `contains(e)`         | 判断元素是否存在               |
| `containsAll(c)`      | 判断是否包含指定集合的全部元素 |
| `size()`              | 元素数量                       |
| `isEmpty()`           | 是否为空                       |
| `clear()`             | 清空                           |
| `iterator()`          | 获取迭代器                     |
| `toArray()`           | 转为数组                       |
| `stream()`            | 获取顺序流                     |
| `parallelStream()`    | 获取并行流                     |

### 10.2 List 专属方法

重点掌握：

* `get(index)`
* `set(index, element)`
* `add(index, element)`
* `remove(index)`
* `indexOf(element)`
* `lastIndexOf(element)`
* `listIterator()`
* `subList(from, to)`
* `sort(comparator)`

### 10.3 Map 专属方法

重点掌握：

* `put(key, value)`
* `get(key)`
* `getOrDefault(key, defaultValue)`
* `containsKey(key)`
* `containsValue(value)`
* `putIfAbsent(key, value)`
* `computeIfAbsent(key, function)`
* `computeIfPresent(key, function)`
* `compute(key, function)`
* `merge(key, value, function)`
* `replace(key, value)`
* `remove(key)`
* `keySet()`
* `values()`
* `entrySet()`
* `forEach(action)`

### 10.4 Queue 与 Deque 专属方法

重点掌握：

* `offer(e)`、`poll()`、`peek()`
* `offerFirst(e)`、`offerLast(e)`
* `pollFirst()`、`pollLast()`
* `peekFirst()`、`peekLast()`
* `push(e)`、`pop()`

### 10.5 Collections 工具类

`Collections` 是一个工具类，提供排序、反转、打乱、查找极值以及创建包装集合等操作。

```
List<Integer> numbers =
        new ArrayList<>(List.of(3, 1, 2));

Collections.sort(numbers);
Collections.reverse(numbers);
Collections.shuffle(numbers);

System.out.println(Collections.min(numbers));
System.out.println(Collections.max(numbers));
```

常见方法：


| 方法                           | 用途             |
| ------------------------------ | ---------------- |
| `sort(list)`                   | 排序             |
| `reverse(list)`                | 反转             |
| `shuffle(list)`                | 随机打乱         |
| `min(collection)`              | 查找最小值       |
| `max(collection)`              | 查找最大值       |
| `frequency(collection, value)` | 统计出现次数     |
| `unmodifiableList(list)`       | 创建不可修改视图 |
| `synchronizedList(list)`       | 创建同步包装视图 |

实际开发中，也可以直接使用 `List.sort()`，根据上下文选择最清晰的写法。

## 十一、时间复杂度对比：为什么同样的功能会有性能差异？

以下是常见实现类的典型复杂度。它们用于建立直觉，不应被理解为所有输入和所有运行环境下的绝对耗时保证。


| 实现类          | 查找或读取             | 添加                  | 删除                  | 主要特征             |
| --------------- | ---------------------- | --------------------- | --------------------- | -------------------- |
| `ArrayList`     | 按索引 O(1)，按值 O(n) | 末尾摊还 O(1)         | 中间删除 O(n)         | 连续数组，索引访问快 |
| `LinkedList`    | 按索引 O(n)            | 两端 O(1)             | 两端 O(1)             | 双向链表，索引访问慢 |
| `HashSet`       | 平均 O(1)              | 平均 O(1)             | 平均 O(1)             | 去重，不保证顺序     |
| `TreeSet`       | O(log n)               | O(log n)              | O(log n)              | 去重并排序           |
| `HashMap`       | 平均 O(1)              | 平均 O(1)             | 平均 O(1)             | 普通键值映射         |
| `TreeMap`       | O(log n)               | O(log n)              | O(log n)              | 按键排序             |
| `ArrayDeque`    | 两端操作通常摊还 O(1)  | 两端操作通常摊还 O(1) | 两端操作通常摊还 O(1) | 队列、栈、双端队列   |
| `PriorityQueue` | 队首查看 O(1)          | O(log n)              | 队首删除 O(log n)     | 优先级取出           |

### 11.1 时间复杂度到底应该怎么用？

假设需要保存 100 万条用户记录，并频繁根据用户 ID 查找用户。

如果选择 `ArrayList`，每次查询可能需要遍历列表，典型复杂度是 O(n)。

如果选择 `HashMap`，在哈希分布良好的情况下，基本查找操作通常具有 O(1) 的平均表现。

两者的区别并不只是写法不同，而是数据组织方式不同。

不过，时间复杂度只是选型的一部分。内存占用、访问模式、数据规模、缓存局部性、并发要求等因素也会影响真实性能。对性能敏感的系统，应使用实际数据和基准测试验证。

## 十二、开发中最容易犯的集合错误

### 12.1 误以为 HashMap 有固定遍历顺序

```
Map<String, Integer> map = new HashMap<>();
```

`HashMap` 不保证键值映射的遍历顺序。

如果业务需要稳定的插入顺序，考虑 `LinkedHashMap`；如果需要按键排序，考虑 `TreeMap`。

### 12.2 误以为 Arrays.asList() 返回的列表可以随意增删

```
List<String> names =
        Arrays.asList("张三", "李四");

names.set(0, "王五"); // 可以
names.add("赵六");    // 不支持，会抛异常
```

`Arrays.asList()` 返回的是与数组关联的固定大小列表视图，不能像普通 `ArrayList` 一样增删元素。

如果需要可变大小的列表：

```
List<String> names =
        new ArrayList<>(Arrays.asList("张三", "李四"));
```

### 12.3 误以为 List.of() 返回的集合可以修改

```
List<String> names = List.of("张三", "李四");

names.add("王五"); // UnsupportedOperationException
```

`List.of()` 返回不可修改的列表，并且不允许 `null` 元素。

如果需要可变列表，使用 `new ArrayList<>(...)`。

### 12.4 在遍历集合时直接删除元素

下面这种写法容易引发 `ConcurrentModificationException`：

```
for (String name : names) {
    if (name.isBlank()) {
        names.remove(name);
    }
}
```

如果需要按条件删除，可以使用：

```
names.removeIf(String::isBlank);
```

或者使用 `Iterator`，通过迭代器自己的 `remove()` 方法删除元素。

需要注意：`ConcurrentModificationException` 主要是迭代器的快速失败检测机制，并不能用来判断一个集合是否线程安全。

### 12.5 HashMap 的键对象被修改

哈希集合依赖 `hashCode()` 与 `equals()` 等规则查找元素。

如果把一个可变对象作为键，在放入 `HashMap` 后又修改了参与 `equals()` 或 `hashCode()` 的字段，就可能导致后续查询、删除出现异常行为。

因此，**作为 Map 的键或 Set 的元素时，应尽量使用不可变对象，或者保证相关相等性字段在集合存储期间保持稳定。**

### 12.6 混淆 Map.get() 返回 null 的含义

```
String value = map.get("name");
```

返回 `null` 可能意味着键不存在，也可能意味着键存在但对应的值为 `null`。

如果业务必须区分这两种情况，可以结合：

```
map.containsKey("name");
```

不过，在业务数据中，如果不需要 `null` 值，明确禁止或避免使用 `null` 往往更容易维护。

## 十三、完整的集合选择流程图

真正进行集合选型时，可以按照下面的顺序判断：

1. 是否需要键值映射？
2. 是否需要去重？
3. 是否需要排序或保留顺序？
4. 是否需要 FIFO、LIFO 或优先级处理？
5. 是否存在多线程共享与并发修改？
6. 是否需要按索引访问？

下面的流程图可以作为开发时的快速决策工具。

![java_collections_selection_flowchart.png](https://yulanlin.cn/images/content/java-collections-selection-flowchart.webp)

### 如何使用这个流程图？

例如，需求是“保存用户 ID 与用户对象的映射”。

* 第一步：需要 Key → Value 映射，进入 `Map` 分支。
* 第二步：如果是普通单线程或非并发使用场景，继续判断。
* 第三步：不要求排序，也不要求插入顺序。
* 结论：优先选择 `HashMap<Long, User>`。

再例如，需求是“保存用户标签，去重并保留首次出现的顺序”。

* 第一步：不需要键值映射。
* 第二步：需要去重。
* 第三步：不要求排序，但要求插入顺序。
* 结论：选择 `LinkedHashSet<String>`。

最后一个例子：“多个线程提交任务，消费者在队列为空时等待任务到达”。

* 第一步：不是键值映射，也不是普通去重。
* 第二步：需要队列行为。
* 第三步：涉及多线程生产者—消费者协作。
* 第四步：需要阻塞等待。
* 结论：选择合适的 `BlockingQueue` 实现，并根据是否需要容量限制进行进一步判断。

## 十四、真实开发中的组合使用：用户管理场景

集合框架通常不是只使用一种集合，而是根据不同操作组合使用。

```
import java.util.*;

class User {
    private final Long id;
    private final String name;

    public User(Long id, String name) {
        this.id = id;
        this.name = name;
    }

    public Long getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    @Override
    public String toString() {
        return "User{id=" + id + ", name=''" + name + "''}";
    }
}

public class CollectionDemo {

    public static void main(String[] args) {

        // 1. 保存用户列表，允许重复，保留插入顺序
        List<User> users = new ArrayList<>();

        users.add(new User(1001L, "张三"));
        users.add(new User(1002L, "李四"));
        users.add(new User(1003L, "王五"));

        // 2. 根据用户 ID 快速查找用户
        Map<Long, User> userMap = new HashMap<>();

        for (User user : users) {
            userMap.put(user.getId(), user);
        }

        System.out.println(userMap.get(1002L));

        // 3. 保存唯一标签，并保留插入顺序
        Set<String> tags = new LinkedHashSet<>();

        tags.add("Java");
        tags.add("数据库");
        tags.add("Java");

        System.out.println(tags);

        // 4. 保存待处理任务，按 FIFO 顺序处理
        Queue<String> tasks = new ArrayDeque<>();

        tasks.offer("任务 A");
        tasks.offer("任务 B");
        tasks.offer("任务 C");

        while (!tasks.isEmpty()) {
            System.out.println("处理：" + tasks.poll());
        }

        // 5. 根据分数优先处理最小值
        PriorityQueue<Integer> scores = new PriorityQueue<>();

        scores.offer(80);
        scores.offer(60);
        scores.offer(90);

        while (!scores.isEmpty()) {
            System.out.println("分数：" + scores.poll());
        }
    }
}
```

这段程序展示了集合的实际组合方式：

* `List` 保存有序用户列表。
* `Map` 建立 ID 到用户的映射。
* `Set` 维护唯一标签。
* `Queue` 按进入顺序处理任务。
* `PriorityQueue` 按优先级取出元素。

这比单独记忆集合类更有意义，因为真实项目通常需要根据业务需求组合多种数据结构。

## 十五、学习检查清单

学习完本文后，应能够独立回答以下问题：

* 为什么 `Map` 不继承 `Collection`？
* `List`、`Set`、`Map` 的核心区别是什么？
* 为什么 `ArrayList` 是普通列表的默认选择？
* `LinkedList` 在什么条件下才值得考虑？
* `HashSet`、`LinkedHashSet`、`TreeSet` 有什么区别？
* `HashMap`、`LinkedHashMap`、`TreeMap` 应该如何选择？
* `Queue`、`Deque`、`PriorityQueue` 分别解决什么问题？
* 为什么栈操作推荐使用 `ArrayDeque`？
* `computeIfAbsent()` 适合解决什么问题？
* 为什么遍历时直接修改集合可能引发异常？
* `HashMap` 的键对象为什么应尽量保持不可变？
* 多线程共享集合时，应该如何选择并发实现？
* 如何根据业务需求使用集合选择流程图？

## 十六、总结

Java 集合框架不是一组需要死记硬背的类名，而是一套围绕数据组织方式建立起来的体系。

最终应形成以下判断逻辑：

* **需要序列与索引：** 优先考虑 `List`，普通场景选择 `ArrayList`。
* **需要去重：** 选择 `Set`，再判断是否保留插入顺序或自动排序。
* **需要键值映射：** 选择 `Map`，再判断是否需要顺序、排序或并发能力。
* **需要队列、栈或双端操作：** 选择 `Deque`，普通场景优先考虑 `ArrayDeque`。
* **需要按优先级取出：** 选择 `PriorityQueue`。
* **需要线程间阻塞协作：** 选择合适的 `BlockingQueue`。
* **需要并发访问：** 根据访问模式选择并发集合或明确的同步机制。

掌握这些判断规则后，再通过代码练习熟悉每个接口的方法，就能从“知道有哪些集合类”逐步提升到“能够根据业务需求选择合适的数据结构”。

## 官方参考资料

1. [Collections Framework Overview — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/doc-files/coll-overview.html)
2. [Outline of the Collections Framework — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/doc-files/coll-reference.html)
3. [ArrayList API — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/ArrayList.html)
4. [List API — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/List.html)
5. [HashSet API — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/HashSet.html)
6. [TreeMap API — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/TreeMap.html)
7. [Deque API — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/Deque.html)
8. [ConcurrentMap API — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/concurrent/ConcurrentMap.html)
9. [ConcurrentHashMap API — Java SE 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/concurrent/ConcurrentHashMap.html)
', 'PUBLISHED', '2026-10-27 03:14:42.730', 0, 1, 1
);

-- 2) 补齐该文章的标签与关系
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'arraylist', 'ArrayList', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'ArrayList')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'arraylist');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'arraylist-2', 'ArrayList', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'ArrayList')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'arraylist-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'arraylist-3', 'ArrayList', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'ArrayList')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'arraylist-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hashmap', 'HashMap', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'HashMap')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hashmap');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hashmap-2', 'HashMap', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'HashMap')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hashmap-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hashmap-3', 'HashMap', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'HashMap')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hashmap-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'java', 'Java', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Java')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'java');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'java-5', 'Java', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Java')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'java-5');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'java-6', 'Java', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Java')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'java-6');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'java-4', 'Java 后端开发', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Java 后端开发')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'java-4');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'java-7', 'Java 后端开发', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Java 后端开发')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'java-7');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'java-8', 'Java 后端开发', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Java 后端开发')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'java-8');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'java-3', 'Java 集合框架', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Java 集合框架')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'java-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'java-9', 'Java 集合框架', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Java 集合框架')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'java-9');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'java-10', 'Java 集合框架', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Java 集合框架')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'java-10');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-wbprbg', '数据结构', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数据结构')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-wbprbg');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3c48d8ed4137', '数据结构', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数据结构')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3c48d8ed4137');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3c48d8ed4137-2', '数据结构', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数据结构')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3c48d8ed4137-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1avyh0c', '编程基础', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '编程基础')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1avyh0c');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-93ab31a9de41', '编程基础', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '编程基础')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-93ab31a9de41');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-93ab31a9de41-2', '编程基础', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '编程基础')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-93ab31a9de41-2');

-- 3) 建立文章与标签的关系
-- java: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'ArrayList'
WHERE p.slug = 'java';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'HashMap'
WHERE p.slug = 'java';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Java'
WHERE p.slug = 'java';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Java 后端开发'
WHERE p.slug = 'java';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Java 集合框架'
WHERE p.slug = 'java';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构'
WHERE p.slug = 'java';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '编程基础'
WHERE p.slug = 'java';

-- 4) 恢复设计模式专题与两篇文章的归属关系
INSERT IGNORE INTO sr_blog_topic_post (topic_id, post_id, sort_order)
SELECT t.id, p.id, 1 FROM sr_blog_topic t JOIN sr_blog_post p
WHERE t.slug = 'design-pattern' AND p.slug = '362382304709';
INSERT IGNORE INTO sr_blog_topic_post (topic_id, post_id, sort_order)
SELECT t.id, p.id, 2 FROM sr_blog_topic t JOIN sr_blog_post p
WHERE t.slug = 'design-pattern' AND p.slug = '977489733375';
