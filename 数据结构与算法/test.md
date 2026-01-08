```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct Node{
    int weight;
    int parent;  // 父节点索引
    int lchild;  // 左孩子索引
    int rchild;  // 右孩子索引
}Node;

// 找到最小和次小的两个节点（从前向后查找，parent为-1表示未使用）
void findTwo(Node tree[], int curr, int *m1, int *m2){
    *m1 = *m2 = -1;
    int min1 = -1, min2 = -1;
    
    for(int a = 0; a < curr; a++){
        if(tree[a].parent != -1) continue;  // 已经有父节点了
        
        if(*m1 == -1 || tree[a].weight < min1){
            min2 = min1;
            *m2 = *m1;
            min1 = tree[a].weight;
            *m1 = a;
        } else if(*m2 == -1 || tree[a].weight < min2){
            min2 = tree[a].weight;
            *m2 = a;
        }
    }
}

// 从叶子节点向上回溯生成编码
void generateCode(Node tree[], int leafIndex, int N, char *code){
    int curr = leafIndex;
    int depth = 0;
    char temp[100];
    
    // 从叶子向根回溯
    while(tree[curr].parent != -1){
        int p = tree[curr].parent;
        if(tree[p].lchild == curr){
            temp[depth++] = '0';
        } else {
            temp[depth++] = '1';
        }
        curr = p;
    }
    
    // 反转字符串
    for(int i = 0; i < depth; i++){
        code[i] = temp[depth - 1 - i];
    }
    code[depth] = '\0';
}

char** huffmanCode(int w[], int N){
    if (N == 1) {
        char **codes = (char**)malloc(sizeof(char*));
        codes[0] = (char*)malloc(2);
        strcpy(codes[0], "0");
        return codes;
    }
    
    int m1, m2;
    Node tree[2*N];  // 最多2N-1个节点
    
    // 初始化叶子节点（前N个）
    for(int a = 0; a < N; a++){
        tree[a].weight = w[a];
        tree[a].parent = -1;
        tree[a].lchild = -1;
        tree[a].rchild = -1;
    }
    
    // 构建哈夫曼树
    int curr = N;
    for(int i = 0; i < N - 1; i++){
        findTwo(tree, curr, &m1, &m2);
        
        // 创建新节点
        tree[curr].weight = tree[m1].weight + tree[m2].weight;
        tree[curr].parent = -1;
        
        // 较小的在左边
        if(tree[m1].weight <= tree[m2].weight){
            tree[curr].lchild = m1;
            tree[curr].rchild = m2;
        } else {
            tree[curr].lchild = m2;
            tree[curr].rchild = m1;
        }
        
        // 设置父节点
        tree[m1].parent = curr;
        tree[m2].parent = curr;
        
        curr++;
    }
    
    // 生成编码
    char **codes = (char**)malloc(sizeof(char*) * N);
    for(int i = 0; i < N; i++){
        char code[100];
        generateCode(tree, i, N, code);
        codes[i] = (char*)malloc(strlen(code) + 1);
        strcpy(codes[i], code);
    }
    
    return codes;
}

```