# CrystalOS 

一个用于学习交流的简单系统


## 构建
 
首先，你可能需要一个Linux环境。你可以使用WSL(Windows),  
或者Docker（通用）：  
```
docker build -t crystal-dev .
docker run -it --rm -v "$PWD":/crystal -w /crystal crystal-dev
```
然后就可以开始正式构建：
```
mkdir -p ./build && cd ./build
cmake ..
make
```

之后也可以选择使用grub手动制作ISO

## 运行
```
qemu-system-i386 -cdrom kernel.elf
```