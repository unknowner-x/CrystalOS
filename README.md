# CrystalOS 

一个用于学习交流的简单系统

## 构建
 
首先，你可能需要一个Linux环境。你可以使用WSL(Windows),  
或者Docker（通用）：  
```bash
docker build -t crystal-dev .
docker run -it --rm -v "$PWD":/crystal -w /crystal crystal-dev
```
然后就可以开始正式构建：
```bash
./build.sh
```

## 运行
```bash
make run
```
或者
```bash
qemu-system-i386 -cdrom CrystalOS.iso
```
**注意**：不推荐在docker中运行qemu，会导致gtk initialization failed，需要额外的配置。
