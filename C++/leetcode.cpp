//我正在学习c++的语法，我已经了解了基础性的语法，我现在打算练习leetcode的题目来学习，我给你题目你告诉我不同的实现并解释
#include <string>
#include <iostream>
#include <vector>
#include <windows.h>
#include <vector>
#include <algorithm>
using namespace std;
class Solution {
public:
    int singleNumber(vector<int>& nums) {
        sort(nums.begin(),nums.end());
        int curr=0,times=0;
        curr=nums[0];
        for(int num:nums){
            if(num==curr){
                times++;
            }else if(times!=3) return num;
            else {
                times=1;
                curr=num;
            }
        }
        return 0;
    }
};
int main(){
    Solution solution;
    vector<int> test{1,2,2,2};
    int res=solution.singleNumber(test);
    cout<<res;
    system("pause");
}