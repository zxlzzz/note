输入cin>>
cin.ignore(); // 清空缓冲区
cin.clear();  // 清除错误状态
getline(cin,str); //可以读取空格，碰见换行符结束
cin.good()	流正常（无错误）
cin.fail()	输入失败（类型不匹配等）
cin.eof()	到达文件末尾（EOF）
cin.bad()	流损坏（不可恢复错误

输出cout<<
endl	换行并刷新缓冲区	cout << "Hi" << endl;


#include<iomanip>
setw(n)	设置字段宽度	cout << setw(5) << 10;
    setfill(char),设置setw填充的字符（默认不设置为空格，一次设置后不修改会一直生效）

setprecision(n)	设置浮点数精度	cout << setprecision(3) << 3.14159; → 3.14 
    fixed 如果有fixed，会只设置小数位数，否则设置所有位数
        cout << fixed << setprecision(2) << pi;
    double num = 123456789.0;
        cout << scientific << num;  // 输出: 1.234568e+08
    left / right	左对齐/右对齐	cout << left << setw(10) << "Hi";
    internal	符号左对齐，数值右对齐	cout << internal << setw(10) << -42; → - 42

hex, oct, dec	十六进制/八进制/十进制	cout << hex << 255; → ff
    默认影响所有（不修改）

显示正号 showpos
    int x = 42;
    cout << showpos << x;  // 输出: +42
    cout << noshowpos;     // 恢复默认


显示小数点 showpoint
    double d = 42.0;
    cout << showpoint << d;  // 输出: 42.0000（默认不显示小数点后的0）

大写字母 uppercase
    cout << hex << uppercase << 255;  // 输出: FF（默认小写ff）


布尔值显示 boolalpha
    默认：true 输出 1，false 输出 0。
    使用 boolalpha：输出 true/false。


stoi()方法，将字符串转化为整数
stof()转化为浮点数