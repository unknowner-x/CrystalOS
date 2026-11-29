# CrystalOS 

一个用于学习交流的简单系统

## 构建
 
首先，你可能需要一个Linux环境。你可以使用WSL(Windows),  
或者Docker（通用）：  
```bash
docker build -t crystal-dev .
docker run -it --rm -v "$PWD":/crystal -w /crystal crystal-dev
```
**注意**：docker中只包含用于构建的工具，格式化代码、运行请在宿主机环境中运行。 

然后就可以开始正式构建：
```bash
./script/build.sh
```

## 运行
```bash
make run
```
或者
```bash
qemu-system-i386 -cdrom CrystalOS.iso
```
