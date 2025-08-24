# Eureka Server 快速启动指南

## 🚀 一键启动（推荐）

```bash
# 运行智能启动脚本
smart-start.bat
```

这个脚本会自动：
- 检查端口8761是否被占用
- 如果被占用，自动停止占用进程
- 启动Eureka Server
- 显示访问地址

## 📋 手动启动步骤

### 1. 检查环境
```bash
# 检查Java版本（需要Java 17+）
java --version

# 检查Maven版本
mvn --version
```

### 2. 清理并编译
```bash
mvn clean compile
```

### 3. 启动服务
```bash
mvn spring-boot:run
```

### 4. 访问控制台
打开浏览器访问：http://localhost:8761

## 🔧 故障排除

### 端口被占用
```bash
# 方法1：使用智能启动脚本
smart-start.bat

# 方法2：手动停止进程
taskkill /f /im java.exe
```

### 编译错误
```bash
# 清理并重新编译
mvn clean compile
```

### 启动失败
- 检查Java版本是否为17或更高
- 确保Maven正确安装
- 查看错误日志

## 📁 项目文件说明

- `smart-start.bat` - 智能启动脚本（推荐）
- `start.bat` - 普通启动脚本
- `check-eureka.bat` - 检查服务状态
- `test-eureka.bat` - 完整测试脚本
- `client-example.yml` - 客户端配置示例

## ✅ 成功标志

当看到以下日志时，说明Eureka Server启动成功：
```
Started EurekaServerApplication in X.XXX seconds
```

然后可以访问：http://localhost:8761
