题目
你们三人分别决定在一片牧场养牛的数量，如果牛的总数在3头及以下，每头牛可价值3分，以上则每超过一头牛的价值减1（可以减至负数）

```java

    @Override
    protected Map<String, Integer> calculateBaseScores(Map<String, String> submissions){
        int value = Math.min(3,6-submissions.value().stream()
                .mapToInt(Integer::parseInt)
                .sum());
        return submissions.entrySet().stream()
                .collect(Collectors.toMap(
                    Map.Entry::getKey,
                    e->Integer.parseInt(e.getValue())*value;
                ));
    }

```


你们二人拍两件拍品：第一件价值10分，第二件价值13分。每人只有 10 分预算，第二件的出价为 10-第一件出价。
```java
    @Override
    protected Map<String, Integer> calculateBaseScores(Map<String, String> submissions){
        List<Map.Entry<String, String>> sorted = submissions.entrySet().stream()
                .sorted(Map.Entry.comparingByValue())
                .toList;
        return Map.of(
            sorted.get(0).getKey(), Integer.parseInt(sorted.get(0).getValue)+3,
            sorted.get(1).getKey(), 10-Integer.parseInt(sorted.get(1).getvalue())
        );
    } 

```